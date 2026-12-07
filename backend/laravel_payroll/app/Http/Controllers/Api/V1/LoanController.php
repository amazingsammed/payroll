<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\EmployeeLoanResource;
use App\Models\Employee;
use App\Models\EmployeeLoan;
use App\Models\LoanRepayment;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class LoanController extends ApiController
{
    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = EmployeeLoan::query()->with(['employee', 'repayments']);

        if (! $user->hasPermission('loan.manage')) {
            $query->where('employee_id', $user->employee?->id ?? 0);
        }

        foreach (['status', 'employee_id', 'type'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        return EmployeeLoanResource::collection($query->orderByDesc('id')->paginate(25))->additional([
            'success' => true,
            'message' => 'Loans retrieved.',
        ])->response();
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'type' => ['required', Rule::in(['salary_advance', 'staff_loan', 'emergency_loan', 'housing_loan', 'vehicle_loan', 'other'])],
            'principal' => ['required', 'numeric', 'min:1'],
            'interest_rate' => ['sometimes', 'numeric', 'min:0', 'max:100'],
            'term_months' => ['required', 'integer', 'min:1', 'max:120'],
            'start_date' => ['required', 'date'],
            'purpose' => ['nullable', 'string', 'max:500'],
        ]);

        $user = $request->user();
        $employeeId = $data['employee_id'] ?? $user->employee?->id;

        if (! $employeeId) {
            return $this->fail('No employee record is linked to this account.', 422);
        }
        if ($employeeId !== $user->employee?->id && ! $user->hasPermission('loan.manage')) {
            return $this->fail('You may only apply for your own loan.', 403);
        }

        $employee = Employee::query()->findOrFail($employeeId);
        $principal = Money::from($data['principal']);
        $rate = (float) ($data['interest_rate'] ?? 0);
        $term = (int) $data['term_months'];
        $installment = $this->amortizedInstallment($principal, $rate, $term);
        $total = $installment->multiply($term);

        $loan = EmployeeLoan::query()->create([
            'organization_id' => $employee->organization_id,
            'employee_id' => $employee->id,
            'loan_number' => 'LN-'.now()->format('Y').'-'.str_pad((string) (EmployeeLoan::query()->where('organization_id', $employee->organization_id)->count() + 1), 4, '0', STR_PAD_LEFT),
            'type' => $data['type'],
            'principal' => $principal->toDecimal(),
            'interest_rate' => $rate,
            'interest_method' => 'reducing_balance',
            'term_months' => $term,
            'installment_amount' => $installment->toDecimal(),
            'total_repayable' => $total->toDecimal(),
            'balance' => $principal->toDecimal(),
            'start_date' => $data['start_date'],
            'first_due_date' => \Carbon\Carbon::parse($data['start_date'])->addMonth()->endOfMonth()->toDateString(),
            'purpose' => $data['purpose'] ?? null,
            'status' => $user->hasPermission('loan.manage') ? 'pending' : 'pending',
            'created_by' => $user->id,
        ]);

        return $this->created(new EmployeeLoanResource($loan->load('employee')), 'Loan application submitted.');
    }

    public function approve(Request $request, EmployeeLoan $loan): JsonResponse
    {
        if ($loan->status !== 'pending') {
            return $this->fail('Only pending loans can be approved.', 422);
        }

        $loan->forceFill(['status' => 'approved', 'approved_by' => $request->user()->id, 'approved_at' => now()])->save();

        return $this->ok(new EmployeeLoanResource($loan->load('employee')), 'Loan approved.');
    }

    public function disburse(Request $request, EmployeeLoan $loan): JsonResponse
    {
        if (! in_array($loan->status, ['approved', 'pending'], true)) {
            return $this->fail('This loan cannot be disbursed in its current status.', 422);
        }

        DB::transaction(function () use ($loan) {
            $loan->forceFill(['status' => 'active', 'disbursed_at' => now(), 'balance' => $loan->principal])->save();
            $loan->repayments()->delete();

            $balance = Money::from($loan->principal);
            $monthlyRate = (float) $loan->interest_rate / 100 / 12;
            $due = \Carbon\Carbon::parse($loan->first_due_date ?? $loan->start_date);
            $installment = Money::from($loan->installment_amount);

            for ($i = 1; $i <= $loan->term_months; $i++) {
                $interest = $balance->percentage($monthlyRate * 100);
                if ($interest->greaterThan($installment) || $i === $loan->term_months) {
                    $interest = $i === $loan->term_months ? $balance->percentage($monthlyRate * 100) : $interest;
                }
                $principalPortion = $i === $loan->term_months ? $balance : $installment->subtract($interest);
                $principalPortion = $principalPortion->min($balance)->max(Money::zero());
                $amount = $i === $loan->term_months ? $balance->add($interest) : $installment;
                $balance = $balance->subtract($principalPortion)->max(Money::zero());

                LoanRepayment::query()->create([
                    'employee_loan_id' => $loan->id,
                    'installment_number' => $i,
                    'due_date' => $due->copy()->addMonths($i - 1)->toDateString(),
                    'amount' => $amount->toDecimal(),
                    'principal_portion' => $principalPortion->toDecimal(),
                    'interest_portion' => $interest->toDecimal(),
                    'balance_after' => $balance->toDecimal(),
                    'status' => 'scheduled',
                ]);
            }
        });

        return $this->ok(new EmployeeLoanResource($loan->fresh(['employee', 'repayments'])), 'Loan disbursed and repayment schedule generated.');
    }

    public function schedule(EmployeeLoan $loan): JsonResponse
    {
        return $this->ok($loan->repayments()->orderBy('installment_number')->get());
    }

    public function earlySettlement(Request $request, EmployeeLoan $loan): JsonResponse
    {
        $data = $request->validate([
            'amount' => ['required', 'numeric', 'min:0.01'],
            'settlement_date' => ['required', 'date'],
        ]);

        if (! in_array($loan->status, ['active'], true)) {
            return $this->fail('Only active loans can be settled early.', 422);
        }

        $amount = Money::from($data['amount']);
        $balance = Money::from($loan->balance);
        $newBalance = $balance->subtract($amount)->max(Money::zero());

        DB::transaction(function () use ($loan, $amount, $newBalance, $data) {
            LoanRepayment::query()->create([
                'employee_loan_id' => $loan->id,
                'installment_number' => (int) $loan->repayments()->max('installment_number') + 1,
                'due_date' => $data['settlement_date'],
                'amount' => $amount->toDecimal(),
                'principal_portion' => $amount->min(Money::from($loan->balance))->toDecimal(),
                'interest_portion' => '0.00',
                'balance_after' => $newBalance->toDecimal(),
                'status' => 'paid',
                'paid_at' => now(),
            ]);

            $loan->forceFill([
                'balance' => $newBalance->toDecimal(),
                'status' => $newBalance->isZero() ? 'completed' : 'active',
            ])->save();
        });

        return $this->ok(new EmployeeLoanResource($loan->fresh(['repayments'])), 'Early settlement recorded.');
    }

    public function writeOff(Request $request, EmployeeLoan $loan): JsonResponse
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:500']]);

        $loan->forceFill(['status' => 'written_off', 'balance' => '0.00'])->save();
        \App\Models\AuditLog::query()->create([
            'organization_id' => $loan->organization_id,
            'user_id' => $request->user()->id,
            'employee_id' => $loan->employee_id,
            'module' => 'loan',
            'action' => 'write_off',
            'auditable_type' => $loan::class,
            'auditable_id' => $loan->id,
            'old_values' => ['balance' => $loan->getOriginal('balance')],
            'new_values' => ['reason' => $data['reason'], 'status' => 'written_off'],
            'ip_address' => $request->ip(),
        ]);

        return $this->ok(new EmployeeLoanResource($loan->fresh()), 'Loan written off and audited.');
    }

    private function amortizedInstallment(Money $principal, float $annualRate, int $months): Money
    {
        if ($annualRate <= 0) {
            return $principal->divide($months);
        }

        $rate = $annualRate / 100 / 12;
        $factor = $rate * pow(1 + $rate, $months) / (pow(1 + $rate, $months) - 1);

        return Money::from(number_format($principal->toFloat() * $factor, 2, '.', ''));
    }
}
