<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\JournalResource;
use App\Http\Resources\PayrollRunEmployeeResource;
use App\Http\Resources\PayrollRunResource;
use App\Jobs\CalculatePayrollRun;
use App\Models\Employee;
use App\Models\LeaveApplication;
use App\Models\PaymentBatch;
use App\Models\PaymentBatchItem;
use App\Models\PayrollAdjustment;
use App\Models\PayrollGroup;
use App\Models\PayrollInput;
use App\Models\PayrollPeriod;
use App\Models\PayrollRun;
use App\Models\PayrollRunEmployee;
use App\Models\StatutoryRuleSet;
use App\Models\Timesheet;
use App\Services\Accounting\PayrollJournalBuilder;
use App\Services\Payroll\PayrollLifecycleService;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;
use Throwable;

class PayrollController extends ApiController
{
    public function __construct(
        private readonly PayrollLifecycleService $lifecycle,
        private readonly PayrollJournalBuilder $journalBuilder,
    ) {}

    public function index(Request $request): JsonResponse
    {
        $query = PayrollRun::query()->with(['period', 'payrollGroup', 'statutoryRuleSet']);

        foreach (['payroll_group_id', 'status', 'type'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        if ($request->filled('payroll_period_id')) {
            $query->where('payroll_period_id', $request->integer('payroll_period_id'));
        }

        return PayrollRunResource::collection($query->orderByDesc('id')->paginate(25))->additional([
            'success' => true,
            'message' => 'Payroll runs retrieved.',
        ])->response();
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'payroll_group_id' => ['required', 'integer', 'exists:payroll_groups,id'],
            'payroll_period_id' => ['required', 'integer', 'exists:payroll_periods,id'],
            'statutory_rule_set_id' => ['nullable', 'integer', 'exists:statutory_rule_sets,id'],
            'run_number' => ['nullable', 'string', 'max:48'],
            'type' => ['sometimes', Rule::in(['regular', 'off_cycle', 'bonus', 'final_settlement', 'weekly', 'biweekly', 'correction'])],
            'notes' => ['nullable', 'string'],
            'force' => ['sometimes', 'boolean'],
        ]);

        $group = PayrollGroup::query()->findOrFail($data['payroll_group_id']);
        $period = PayrollPeriod::query()->findOrFail($data['payroll_period_id']);

        if ($period->payroll_group_id !== $group->id) {
            return $this->fail('The payroll period does not belong to the selected payroll group.', 422);
        }
        if ($period->status === 'closed') {
            return $this->fail('The payroll period is closed.', 422);
        }

        $type = $data['type'] ?? 'regular';

        $existing = PayrollRun::query()
            ->where('payroll_group_id', $group->id)
            ->where('payroll_period_id', $period->id)
            ->where('type', $type)
            ->whereNotIn('status', ['reversed'])
            ->first();

        if ($existing && empty($data['force'])) {
            return $this->fail("A {$type} payroll run already exists for this group and period ({$existing->run_number}, status {$existing->status}). Use an explicit off-cycle or correction run instead.", 422);
        }

        $runNumber = $data['run_number'] ?? $period->code.'-'.str_pad((string) (PayrollRun::query()->where('payroll_period_id', $period->id)->count() + 1), 2, '0', STR_PAD_LEFT);

        $run = DB::transaction(function () use ($data, $group, $period, $type, $runNumber, $request) {
            $ruleSet = ! empty($data['statutory_rule_set_id'])
                ? StatutoryRuleSet::query()->findOrFail($data['statutory_rule_set_id'])
                : null;

            return PayrollRun::query()->create([
                'organization_id' => $period->organization_id,
                'payroll_group_id' => $group->id,
                'payroll_period_id' => $period->id,
                'statutory_rule_set_id' => $ruleSet?->id,
                'run_number' => $runNumber,
                'type' => $type,
                'status' => 'draft',
                'notes' => $data['notes'] ?? null,
                'created_by' => $request->user()->id,
            ]);
        });

        return $this->created(new PayrollRunResource($run->load(['period', 'payrollGroup'])), 'Payroll run created.');
    }

    public function show(PayrollRun $run): JsonResponse
    {
        $run->load(['period', 'payrollGroup', 'statutoryRuleSet', 'journal']);

        return $this->ok(new PayrollRunResource($run));
    }

    public function calculate(Request $request, PayrollRun $run): JsonResponse
    {
        if ($request->boolean('queue')) {
            CalculatePayrollRun::dispatch($run->id, $request->user()->id);

            return $this->ok(['queued' => true, 'run_id' => $run->id], 'Payroll calculation queued.', 202);
        }

        try {
            $calculated = $this->lifecycle->calculate($run);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($calculated->load(['period', 'payrollGroup', 'statutoryRuleSet'])), 'Payroll calculated.');
    }

    public function validateRun(PayrollRun $run): JsonResponse
    {
        $result = $this->lifecycle->validate($run);

        return $this->ok($result, $result['valid'] ? 'Payroll validated.' : 'Payroll validation found issues.');
    }

    public function submit(PayrollRun $run): JsonResponse
    {
        try {
            $run = $this->lifecycle->submitForReview($run);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($run), 'Payroll submitted for review.');
    }

    public function approve(PayrollRun $run): JsonResponse
    {
        try {
            $run = $this->lifecycle->approve($run);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($run->load(['period', 'payrollGroup'])), 'Payroll approved and payslips generated.');
    }

    public function post(PayrollRun $run): JsonResponse
    {
        try {
            $run = $this->lifecycle->post($run);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($run->load(['period', 'payrollGroup', 'journal'])), 'Payroll posted to the general ledger. The run is now immutable.');
    }

    public function reverse(Request $request, PayrollRun $run): JsonResponse
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:500']]);

        try {
            $run = $this->lifecycle->reverse($run, $data['reason']);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($run), 'Payroll reversed with a balanced reversing journal.');
    }

    public function reopen(Request $request, PayrollRun $run): JsonResponse
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:500']]);

        try {
            $run = $this->lifecycle->reopen($run, $data['reason']);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new PayrollRunResource($run), 'Payroll run reopened.');
    }

    public function results(Request $request, PayrollRun $run): JsonResponse
    {
        $query = $run->employeeResults()->with(['employee.department', 'employee.branch', 'employee.salaryGrade', 'employee.jobGrade', 'earnings', 'deductions']);

        if ($search = $request->string('search')->toString()) {
            $query->whereHas('employee', fn ($q) => $q->where('employee_number', 'like', "%{$search}%")->orWhere('first_name', 'like', "%{$search}%")->orWhere('last_name', 'like', "%{$search}%"));
        }

        return PayrollRunEmployeeResource::collection($query->paginate(50))->additional([
            'success' => true,
            'message' => 'Payroll results retrieved.',
        ])->response();
    }

    public function result(PayrollRun $run, PayrollRunEmployee $result): JsonResponse
    {
        if ($result->payroll_run_id !== $run->id) {
            abort(404);
        }

        return $this->ok(new PayrollRunEmployeeResource($result->load([
            'employee.department', 'employee.branch', 'employee.salaryGrade', 'employee.jobGrade', 'earnings', 'deductions', 'taxDetails', 'pensionDetails',
        ])));
    }

    public function previewJournal(PayrollRun $run): JsonResponse
    {
        try {
            return $this->ok($this->journalBuilder->preview($run));
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }
    }

    public function buildJournal(PayrollRun $run): JsonResponse
    {
        if ($run->status === 'posted') {
            return $this->fail('The payroll run is posted. Its journal is immutable.', 422);
        }

        try {
            $journal = $this->journalBuilder->build($run);
        } catch (Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->created(new JournalResource($journal), 'Draft payroll journal generated.');
    }

    public function adjustments(Request $request): JsonResponse
    {
        $query = PayrollAdjustment::query()->with(['employee', 'period']);

        foreach (['payroll_period_id', 'employee_id', 'status', 'type'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        return $this->ok($query->orderByDesc('id')->paginate(50));
    }

    public function storeAdjustment(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['required', 'integer', 'exists:employees,id'],
            'payroll_period_id' => ['required', 'integer', 'exists:payroll_periods,id'],
            'type' => ['required', Rule::in(['earning', 'deduction', 'arrears', 'bonus', 'correction'])],
            'amount' => ['required', 'numeric', 'min:0.01'],
            'reason' => ['required', 'string', 'max:255'],
        ]);

        $period = PayrollPeriod::query()->findOrFail($data['payroll_period_id']);
        if ($period->status === 'closed') {
            return $this->fail('Payroll adjustments cannot be added to a closed period.', 422);
        }

        $adjustment = PayrollAdjustment::query()->create([
            'organization_id' => $period->organization_id,
            'employee_id' => $data['employee_id'],
            'payroll_period_id' => $period->id,
            'type' => $data['type'],
            'amount' => $data['amount'],
            'reason' => $data['reason'],
            'status' => 'pending',
        ]);

        return $this->created($adjustment->load(['employee', 'period']), 'Payroll adjustment submitted for approval.');
    }

    public function approveAdjustment(Request $request, PayrollAdjustment $adjustment): JsonResponse
    {
        $adjustment->forceFill([
            'status' => 'approved',
            'approved_by' => $request->user()->id,
        ])->save();

        return $this->ok($adjustment->fresh(['employee', 'period']), 'Payroll adjustment approved; it will be included in the next calculation.');
    }

    public function dashboard(Request $request): JsonResponse
    {
        $runs = PayrollRun::query()->with(['period', 'payrollGroup'])->orderByDesc('id')->limit(12)->get();
        $latest = $runs->first();
        $previous = $latest ? $runs->first(fn ($r) => $r->payroll_group_id === $latest->payroll_group_id && $r->id < $latest->id) : null;

        $headcount = Employee::query()->whereIn('employment_status', ['active', 'confirmed', 'probation', 'on_leave'])->count();

        $departmentCost = [];
        if ($latest) {
            $departmentCost = DB::table('payroll_run_employees')
                ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
                ->leftJoin('departments', 'departments.id', '=', 'employees.department_id')
                ->where('payroll_run_employees.payroll_run_id', $latest->id)
                ->groupBy('departments.id', 'departments.name')
                ->selectRaw('departments.id, COALESCE(departments.name, \'Unassigned\') as name, SUM(payroll_run_employees.gross_earnings) as gross, SUM(payroll_run_employees.net_pay) as net')
                ->get();
        }

        return $this->ok([
            'headcount' => $headcount,
            'latest_run' => $latest ? new PayrollRunResource($latest) : null,
            'previous_run' => $previous ? new PayrollRunResource($previous) : null,
            'variance' => $latest && $previous ? [
                'gross' => Money::from($latest->total_gross)->subtract($previous->total_gross)->toDecimal(),
                'net' => Money::from($latest->total_net_pay)->subtract($previous->total_net_pay)->toDecimal(),
                'paye' => Money::from($latest->total_paye)->subtract($previous->total_paye)->toDecimal(),
                'cost' => Money::from($latest->total_employer_cost)->subtract($previous->total_employer_cost)->toDecimal(),
            ] : null,
            'department_cost' => $departmentCost,
            'pending' => [
                'leave_applications' => LeaveApplication::query()->where('status', 'pending')->count(),
                'timesheets' => Timesheet::query()->whereIn('status', ['submitted', 'review'])->count(),
                'payroll_inputs' => PayrollInput::query()->where('status', 'pending')->count(),
                'payroll_runs' => PayrollRun::query()->whereIn('status', ['calculated', 'validated', 'review', 'approved'])->count(),
            ],
            'recent_runs' => PayrollRunResource::collection($runs),
            'statutory_coverage' => $latest?->statutoryRuleSet ? [
                'code' => $latest->statutoryRuleSet->code,
                'effective_to' => $latest->statutoryRuleSet->effective_to?->toDateString(),
            ] : null,
        ]);
    }

    public function createPaymentBatch(Request $request, PayrollRun $run): JsonResponse
    {
        if (! in_array($run->status, ['approved', 'posted', 'paid'], true)) {
            return $this->fail('A payment batch can only be created for an approved or posted payroll run.', 422);
        }

        $data = $request->validate([
            'method' => ['sometimes', Rule::in(['bank_transfer', 'mobile_money', 'cash', 'cheque'])],
            'bank_format' => ['sometimes', 'string', 'max:32'],
            'reference' => ['nullable', 'string', 'max:64'],
        ]);

        $batch = DB::transaction(function () use ($run, $data, $request) {
            $batch = PaymentBatch::query()->create([
                'organization_id' => $run->organization_id,
                'payroll_run_id' => $run->id,
                'reference' => $data['reference'] ?? 'PAY-BATCH-'.$run->run_number.'-'.now()->format('YmdHis'),
                'method' => $data['method'] ?? 'bank_transfer',
                'status' => 'draft',
                'bank_format' => $data['bank_format'] ?? 'ghipss_csv',
                'created_by' => $request->user()->id,
            ]);

            $run->employeeResults()->with('employee')->chunk(500, function ($results) use ($batch) {
                foreach ($results as $result) {
                    $employee = $result->employee;
                    $valid = $employee->bank_account_number && $employee->bank_name;
                    PaymentBatchItem::query()->create([
                        'payment_batch_id' => $batch->id,
                        'employee_id' => $employee->id,
                        'amount' => $result->net_pay,
                        'bank_name' => $employee->bank_name,
                        'bank_account_name' => $employee->bank_account_name,
                        'bank_account_number' => $employee->bank_account_number,
                        'status' => $valid ? 'pending' : 'invalid',
                        'failure_reason' => $valid ? null : 'Missing bank account details',
                    ]);
                }
            });

            $batch->forceFill([
                'total_amount' => $batch->items()->where('status', 'pending')->sum('amount'),
                'item_count' => $batch->items()->count(),
            ])->save();

            return $batch;
        });

        return $this->created($batch->load('items.employee'), 'Payment batch created. Exporting a file does not mark payroll as paid.');
    }

    public function exportPaymentBatch(Request $request, PaymentBatch $batch)
    {
        if ($batch->status === 'confirmed') {
            return $this->fail('This payment batch has already been confirmed.', 422);
        }

        $items = $batch->items()->with('employee')->where('status', 'pending')->get();
        if ($items->isEmpty()) {
            return $this->fail('There are no payable items in this batch.', 422);
        }

        $lines = ['Employee Number,Employee Name,Bank,Branch,Account Number,Amount,Reference'];
        foreach ($items as $item) {
            $lines[] = implode(',', [
                $item->employee->employee_number,
                '"'.$item->employee->full_name.'"',
                '"'.($item->bank_name ?? '').'"',
                '"'.($item->employee->bank_branch ?? '').'"',
                $item->bank_account_number,
                $item->amount,
                $batch->reference,
            ]);
        }

        $path = 'payment-batches/'.$batch->id.'-'.now()->format('YmdHis').'.csv';
        Storage::disk('local')->put($path, implode("\n", $lines));

        $batch->forceFill(['file_path' => $path, 'status' => 'exported', 'exported_at' => now()])->save();

        return $this->ok(['batch' => $batch->fresh(), 'download_url' => route('api.payment-batches.download', $batch->id)], 'Bank file generated. Payroll is not marked paid until confirmation.');
    }

    public function downloadPaymentBatch(PaymentBatch $batch)
    {
        if (! $batch->file_path || ! Storage::disk('local')->exists($batch->file_path)) {
            abort(404, 'Payment file not found.');
        }

        return Storage::disk('local')->download($batch->file_path);
    }

    public function confirmPaymentBatch(Request $request, PaymentBatch $batch): JsonResponse
    {
        if ($batch->status === 'confirmed') {
            return $this->fail('This batch is already confirmed.', 422);
        }

        $data = $request->validate([
            'items' => ['required', 'array', 'min:1'],
            'items.*.id' => ['required', 'integer'],
            'items.*.status' => ['required', Rule::in(['paid', 'failed'])],
            'items.*.failure_reason' => ['nullable', 'string'],
        ]);

        DB::transaction(function () use ($batch, $data) {
            foreach ($data['items'] as $itemData) {
                $item = $batch->items()->findOrFail($itemData['id']);
                $item->forceFill([
                    'status' => $itemData['status'],
                    'failure_reason' => $itemData['failure_reason'] ?? null,
                    'paid_at' => $itemData['status'] === 'paid' ? now() : null,
                ])->save();
            }

            $allPaid = ! $batch->items()->whereIn('status', ['pending', 'invalid'])->exists();

            $batch->forceFill([
                'status' => $allPaid ? 'confirmed' : 'partially_paid',
                'confirmed_at' => $allPaid ? now() : null,
            ])->save();

            if ($allPaid) {
                $batch->payrollRun?->forceFill(['status' => 'paid'])->save();
            }
        });

        return $this->ok($batch->fresh('items'), 'Payment confirmation recorded separately from bank export.');
    }
}
