<?php

namespace App\Services\Payroll;

use App\Models\EmployeeLoan;
use App\Models\Journal;
use App\Models\LoanRepayment;
use App\Models\PayrollDeduction;
use App\Models\PayrollRun;
use App\Models\PayrollRunEmployee;
use App\Models\Payslip;
use App\Notifications\PayslipPublished;
use App\Services\Accounting\JournalService;
use App\Services\Accounting\PayrollJournalBuilder;
use App\Support\Money;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class PayrollLifecycleService
{
    public function __construct(
        private readonly PayrollCalculationService $calculator,
        private readonly PayrollJournalBuilder $journalBuilder,
        private readonly JournalService $journals,
    ) {}

    public function calculate(PayrollRun $run): PayrollRun
    {
        return $this->calculator->calculate($run);
    }

    /**
     * @return array{valid: bool, issues: array<int, string>, preview: array<string, mixed>}
     */
    public function validate(PayrollRun $run): array
    {
        $run->loadMissing('employeeResults');

        $issues = [];

        if ($run->employeeResults->isEmpty()) {
            $issues[] = 'The payroll run has no employee results.';
        }

        if ($run->exception_count > 0) {
            $issues[] = "The run has {$run->exception_count} employee calculation exception(s). Resolve them before approval.";
        }

        foreach ($run->employeeResults as $result) {
            $gross = Money::from($result->gross_earnings);
            $deductions = Money::from($result->total_deductions);
            $net = Money::from($result->net_pay);

            if ($net->isNegative()) {
                $issues[] = "Employee {$result->employee_id} has negative net pay.";
            }
            if (! $gross->subtract($deductions)->equals($net) && ! $net->isZero()) {
                $issues[] = "Employee {$result->employee_id} gross-to-net reconciliation failed.";
            }
            if (Money::from($result->employee_pension)->greaterThan($gross)) {
                $issues[] = "Employee {$result->employee_id} pension exceeds gross pay.";
            }
        }

        $preview = $this->journalBuilder->preview($run);
        if (! $preview['balanced']) {
            $issues[] = 'The payroll journal preview does not balance.';
        }

        if ($issues === []) {
            $run->forceFill(['status' => 'validated'])->save();
        }

        return ['valid' => $issues === [], 'issues' => $issues, 'preview' => $preview];
    }

    public function submitForReview(PayrollRun $run): PayrollRun
    {
        if (! in_array($run->status, ['calculated', 'validated'], true)) {
            throw new RuntimeException("Run in status [{$run->status}] cannot be submitted for review.");
        }

        $validation = $this->validate($run);
        if (! $validation['valid']) {
            throw new RuntimeException('Payroll validation failed: '.implode(' ', $validation['issues']));
        }

        $run->forceFill(['status' => 'review'])->save();

        return $run;
    }

    public function approve(PayrollRun $run): PayrollRun
    {
        if (! in_array($run->status, ['review', 'validated'], true)) {
            throw new RuntimeException("Run in status [{$run->status}] cannot be approved.");
        }

        $run->loadMissing('employeeResults.employee');

        DB::transaction(function () use ($run) {
            foreach ($run->employeeResults as $result) {
                $this->createPayslip($run, $result);
            }

            $run->forceFill([
                'status' => 'approved',
                'approved_by' => auth()->id(),
                'approved_at' => now(),
            ])->save();
        });

        return $run;
    }

    public function post(PayrollRun $run): PayrollRun
    {
        if ($run->status !== 'approved') {
            throw new RuntimeException("Only approved payroll runs can be posted. Current status: [{$run->status}].");
        }

        return DB::transaction(function () use ($run) {
            $run = PayrollRun::query()->lockForUpdate()->findOrFail($run->id);

            if (in_array($run->status, ['posted', 'reversed'], true)) {
                throw new RuntimeException('This payroll run has already been posted or reversed.');
            }

            if (Journal::query()
                ->where('organization_id', $run->organization_id)
                ->where('source_type', $run->getMorphClass())
                ->where('source_id', $run->id)
                ->where('status', 'posted')
                ->exists()) {
                throw new RuntimeException('A posted journal already exists for this payroll run. Duplicate posting is prevented.');
            }

            $journal = $this->journalBuilder->build($run);
            $this->journals->post($journal);

            $this->applyLoanRepayments($run);
            $this->publishPayslips($run);

            $run->forceFill([
                'status' => 'posted',
                'posted_by' => auth()->id(),
                'posted_at' => now(),
                'locked_at' => now(),
            ])->save();

            return $run->fresh(['journal']);
        });
    }

    public function reverse(PayrollRun $run, string $reason): PayrollRun
    {
        if ($run->status !== 'posted') {
            throw new RuntimeException('Only posted payroll runs can be reversed.');
        }

        return DB::transaction(function () use ($run, $reason) {
            $journal = Journal::query()
                ->where('organization_id', $run->organization_id)
                ->where('source_type', $run->getMorphClass())
                ->where('source_id', $run->id)
                ->where('status', 'posted')
                ->first();

            if ($journal) {
                $this->journals->reverse($journal, $reason);
            }

            $this->reverseLoanRepayments($run);

            $run->forceFill([
                'status' => 'reversed',
                'notes' => trim(($run->notes ?? '')."\nReversed: ".$reason),
            ])->save();

            return $run->fresh();
        });
    }

    public function reopen(PayrollRun $run, string $reason): PayrollRun
    {
        if (! in_array($run->status, ['calculated', 'validated', 'review', 'approved'], true)) {
            throw new RuntimeException('This payroll run cannot be reopened. Posted runs must be reversed first.');
        }

        $run->forceFill([
            'status' => 'calculated',
            'approved_by' => null,
            'approved_at' => null,
            'reviewed_by' => null,
            'reviewed_at' => null,
            'notes' => trim(($run->notes ?? '')."\nReopened: ".$reason),
        ])->save();

        return $run;
    }

    private function createPayslip(PayrollRun $run, PayrollRunEmployee $result): Payslip
    {
        $run->loadMissing('period');
        $result->loadMissing('employee.organization', 'earnings', 'deductions', 'taxDetails', 'pensionDetails');

        $snapshot = $result->breakdown ?? [];
        $snapshot['employer'] = $result->employee->legalEntity?->name ?? $result->employee->organization?->name;
        $snapshot['earnings'] = $result->earnings->map(fn ($earning) => [
            'code' => $earning->code,
            'name' => $earning->name,
            'amount' => $earning->amount,
        ])->all();
        $snapshot['deductions'] = $result->deductions->map(fn ($deduction) => [
            'code' => $deduction->code,
            'name' => $deduction->name,
            'amount' => $deduction->amount,
            'statutory' => $deduction->is_statutory,
        ])->all();
        $snapshot['tax_bands'] = $result->taxDetails->toArray();
        $snapshot['pension'] = $result->pensionDetails->toArray();

        return Payslip::query()->updateOrCreate(
            ['payroll_run_employee_id' => $result->id],
            [
                'organization_id' => $run->organization_id,
                'employee_id' => $result->employee_id,
                'payslip_number' => 'PS-'.$run->period->code.'-'.$result->employee->employee_number,
                'period_code' => $run->period->code,
                'gross_pay' => $result->gross_earnings,
                'total_deductions' => $result->total_deductions,
                'net_pay' => $result->net_pay,
                'snapshot' => $snapshot,
            ]
        );
    }

    public function publishPayslips(PayrollRun $run): int
    {
        $published = 0;

        Payslip::query()
            ->whereIn('payroll_run_employee_id', $run->employeeResults()->pluck('id'))
            ->whereNull('published_at')
            ->with('employee.user')
            ->chunkById(100, function ($payslips) use (&$published) {
                foreach ($payslips as $payslip) {
                    $payslip->forceFill(['published_at' => now()])->save();
                    $published++;

                    if ($payslip->employee?->user) {
                        $payslip->employee->user->notify(new PayslipPublished($payslip));
                    }
                }
            });

        return $published;
    }

    private function applyLoanRepayments(PayrollRun $run): void
    {
        $deductions = PayrollDeduction::query()
            ->whereIn('payroll_run_employee_id', $run->employeeResults()->pluck('id'))
            ->where('is_loan_repayment', true)
            ->whereNotNull('loan_id')
            ->get();

        foreach ($deductions as $deduction) {
            $loan = EmployeeLoan::query()->lockForUpdate()->find($deduction->loan_id);
            if (! $loan) {
                continue;
            }

            $balance = Money::from($loan->balance);
            $amount = Money::from($deduction->amount)->min($balance);
            $interest = $balance->percentage($loan->interest_rate)->divide(12);
            if ($interest->greaterThan($amount)) {
                $interest = $amount;
            }
            $principal = $amount->subtract($interest);
            $newBalance = $balance->subtract($principal)->max(Money::zero());

            $installment = (int) LoanRepayment::query()->where('employee_loan_id', $loan->id)->max('installment_number') + 1;

            LoanRepayment::query()->create([
                'employee_loan_id' => $loan->id,
                'payroll_run_employee_id' => $deduction->payroll_run_employee_id,
                'installment_number' => $installment,
                'due_date' => $run->period->payment_date,
                'amount' => $amount->toDecimal(),
                'principal_portion' => $principal->toDecimal(),
                'interest_portion' => $interest->toDecimal(),
                'balance_after' => $newBalance->toDecimal(),
                'status' => 'paid',
                'paid_at' => now(),
            ]);

            $loan->forceFill([
                'balance' => $newBalance->toDecimal(),
                'status' => $newBalance->isZero() ? 'completed' : 'active',
            ])->save();
        }
    }

    private function reverseLoanRepayments(PayrollRun $run): void
    {
        $repayments = LoanRepayment::query()
            ->whereIn('payroll_run_employee_id', $run->employeeResults()->pluck('id'))
            ->where('status', 'paid')
            ->get();

        foreach ($repayments as $repayment) {
            $loan = EmployeeLoan::query()->lockForUpdate()->find($repayment->employee_loan_id);
            if (! $loan) {
                continue;
            }
            $loan->forceFill([
                'balance' => Money::from($loan->balance)->add($repayment->principal_portion)->toDecimal(),
                'status' => 'active',
            ])->save();
            $repayment->forceFill(['status' => 'reversed'])->save();
        }
    }
}
