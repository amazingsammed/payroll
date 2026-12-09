<?php

namespace App\Services\Accounting;

use App\Models\Employee;
use App\Models\Journal;
use App\Models\JournalLine;
use App\Models\PayrollRun;
use App\Support\Money;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class PayrollJournalBuilder
{
    private array $assignmentCache = [];

    public function __construct(
        private readonly AccountResolver $accounts,
        private readonly AnalysisResolver $analysis,
    ) {}

    /**
     * Build (and persist as a draft) the double-entry journal for a payroll run.
     */
    public function build(PayrollRun $run): Journal
    {
        $run->loadMissing([
            'period',
            'employeeResults.employee.organization',
            'employeeResults.employee.legalEntity',
            'employeeResults.employee.branch',
            'employeeResults.employee.department',
            'employeeResults.employee.costCentre',
            'employeeResults.employee.position',
            'employeeResults.employee.payrollGroup',
            'employeeResults.employee.businessUnit',
            'employeeResults.earnings',
            'employeeResults.deductions',
        ]);

        if ($run->employeeResults->isEmpty()) {
            throw new RuntimeException('The payroll run has no calculated employee results. Calculate the run before generating journals.');
        }

        $organisationId = $run->organization_id;

        $existing = Journal::query()
            ->where('organization_id', $organisationId)
            ->where('source_type', $run->getMorphClass())
            ->where('source_id', $run->id)
            ->first();

        if ($existing && in_array($existing->status, ['posted', 'reversed'], true)) {
            throw new RuntimeException('A posted payroll journal already exists for this run and is immutable. Use the reversal process.');
        }

        if ($existing) {
            DB::transaction(function () use ($existing) {
                $existing->lines()->delete();
                $existing->delete();
            });
        }

        $lines = $this->buildLines($run);

        if (count($lines) === 0) {
            throw new RuntimeException('No journal lines could be generated for this payroll run.');
        }

        return DB::transaction(function () use ($run, $organisationId, $lines) {
            $journal = Journal::query()->create([
                'organization_id' => $organisationId,
                'legal_entity_id' => $run->period?->payrollGroup?->legal_entity_id,
                'accounting_period_id' => $run->period?->accounting_period_id,
                'journal_number' => $this->journalNumber($run),
                'type' => 'payroll',
                'source_type' => $run->getMorphClass(),
                'source_id' => $run->id,
                'journal_date' => ($run->period?->payment_date ?? now())->toDateString(),
                'description' => 'Payroll journal for '.$run->period?->code,
                'reference' => $run->run_number,
                'currency' => $run->payrollGroup?->currency ?? 'GHS',
                'total_debit' => $this->total($lines, 'debit'),
                'total_credit' => $this->total($lines, 'credit'),
                'status' => 'draft',
                'created_by' => auth()->id(),
                'metadata' => ['payroll_run_id' => $run->id, 'employee_count' => $run->employee_count],
            ]);

            $number = 1;
            foreach ($lines as $line) {
                $journalLine = JournalLine::query()->create([
                    'journal_id' => $journal->id,
                    'line_number' => $number++,
                    'account_id' => $line['account_id'],
                    'debit' => $line['debit']->toDecimal(),
                    'credit' => $line['credit']->toDecimal(),
                    'description' => $line['description'],
                    'employee_id' => $line['employee_id'],
                    'payroll_run_employee_id' => $line['payroll_run_employee_id'],
                    'payroll_earning_id' => $line['payroll_earning_id'] ?? null,
                    'payroll_deduction_id' => $line['payroll_deduction_id'] ?? null,
                    'allocation_percentage' => $line['percentage'],
                    'allocation_group' => $line['allocation_group'],
                    'metadata' => $line['metadata'] ?? null,
                ]);

                foreach ($line['assignments'] as $dimensionId => $valueId) {
                    $journalLine->analysisAssignments()->create([
                        'analysis_dimension_id' => $dimensionId,
                        'analysis_dimension_value_id' => $valueId,
                    ]);
                }
            }

            return $journal->fresh(['lines.account', 'lines.analysisAssignments.dimension', 'lines.analysisAssignments.value']);
        });
    }

    /**
     * Preview journal lines without persistence.
     *
     * @return array{lines: array<int, array<string, mixed>>, total_debit: string, total_credit: string, balanced: bool}
     */
    public function preview(PayrollRun $run): array
    {
        $run->loadMissing([
            'period',
            'employeeResults.employee.organization',
            'employeeResults.employee.legalEntity',
            'employeeResults.employee.branch',
            'employeeResults.employee.department',
            'employeeResults.employee.costCentre',
            'employeeResults.employee.position',
            'employeeResults.employee.payrollGroup',
            'employeeResults.employee.businessUnit',
            'employeeResults.earnings',
            'employeeResults.deductions',
        ]);

        $lines = $this->buildLines($run);

        return [
            'lines' => array_map(function ($line) {
                $line['debit'] = $line['debit']->toDecimal();
                $line['credit'] = $line['credit']->toDecimal();
                $line['account_code'] = $line['account_code'];
                $line['account_name'] = $line['account_name'];

                return $line;
            }, $lines),
            'total_debit' => $this->total($lines, 'debit'),
            'total_credit' => $this->total($lines, 'credit'),
            'balanced' => $this->total($lines, 'debit') === $this->total($lines, 'credit'),
        ];
    }

    /**
     * @return array<int, array<string, mixed>>
     */
    private function buildLines(PayrollRun $run): array
    {
        $lines = [];

        foreach ($run->employeeResults as $result) {
            $employee = $result->employee;

            foreach ($result->earnings as $earning) {
                $account = $this->accounts->resolve($run, $employee, 'earning', $earning->earning_type_id, 'debit');
                $this->addLine(
                    $lines,
                    $employee,
                    $result->id,
                    $account,
                    Money::from($earning->amount),
                    null,
                    $earning->name.' - '.$employee->employee_number.' - '.$run->period?->code,
                    $earning->earning_type_id,
                    $earning->id,
                    null,
                    'earning'
                );
            }

            $employerPensionAccount = $this->accounts->resolve($run, $employee, 'employer_pension', null, 'debit');
            if (Money::from($result->employer_pension)->isPositive()) {
                $this->addLine($lines, $employee, $result->id, $employerPensionAccount, Money::from($result->employer_pension), null, 'Employer pension - '.$employee->employee_number, null, null, null, 'employer_pension');
            }

            $payeAccount = $this->accounts->resolve($run, $employee, 'paye', null, 'credit');
            if (Money::from($result->paye)->isPositive()) {
                $this->addLine($lines, $employee, $result->id, $payeAccount, null, Money::from($result->paye), 'PAYE payable - '.$employee->employee_number, null, null, null, 'paye');
            }

            $this->addTierLine($lines, $run, $result, $employee, 'pension_tier1_employee', $result->tier1_employee, 'Employee SSNIT tier 1');
            $this->addTierLine($lines, $run, $result, $employee, 'pension_tier2', $result->tier2_employee, 'Employee tier 2 pension');
            $this->addTierLine($lines, $run, $result, $employee, 'pension_tier3', $result->tier3_employee, 'Voluntary tier 3 pension');
            $this->addTierLine($lines, $run, $result, $employee, 'pension_tier1_employer', $result->tier1_employer, 'Employer SSNIT tier 1');
            $this->addTierLine($lines, $run, $result, $employee, 'pension_tier2', $result->tier2_employer, 'Employer tier 2 pension');

            foreach ($result->deductions as $deduction) {
                if (in_array($deduction->code, ['PAYE', 'PENSION_EE'], true)) {
                    continue;
                }

                if ($deduction->is_loan_repayment) {
                    $account = $this->accounts->resolve($run, $employee, 'loan', null, 'credit');
                    $componentType = 'loan';
                    $componentId = null;
                } elseif ($deduction->source === 'contribution') {
                    $account = $this->accounts->resolve($run, $employee, 'contribution', $deduction->contribution_type_id, 'credit');
                    $componentType = 'contribution';
                    $componentId = $deduction->contribution_type_id;
                } else {
                    $account = $this->accounts->resolve($run, $employee, 'deduction', $deduction->deduction_type_id, 'credit');
                    $componentType = 'deduction';
                    $componentId = $deduction->deduction_type_id;
                }

                $this->addLine($lines, $employee, $result->id, $account, null, Money::from($deduction->amount), $deduction->name.' - '.$employee->employee_number, $componentId, null, $deduction->id, $componentType);
            }

            $netAccount = $this->accounts->resolve($run, $employee, 'net_pay', null, 'credit');
            if (Money::from($result->net_pay)->isPositive()) {
                $this->addLine($lines, $employee, $result->id, $netAccount, null, Money::from($result->net_pay), 'Net pay payable - '.$employee->employee_number, null, null, null, 'net_pay');
            }
        }

        // Enforce double entry. Any residual (e.g. statutory shortfall floored at zero net pay)
        // is posted to the configured payroll rounding account and flagged in metadata.
        $debit = Money::zero();
        $credit = Money::zero();
        foreach ($lines as $line) {
            $debit = $debit->add($line['debit']);
            $credit = $credit->add($line['credit']);
        }

        if (! $debit->equals($credit)) {
            $difference = $debit->subtract($credit);
            $account = $this->accounts->byCode($run->organization_id, '5999');
            $isDebit = $difference->isPositive();
            $lines[] = [
                'account_id' => $account->id,
                'account_code' => $account->code,
                'account_name' => $account->name,
                'debit' => $isDebit ? $difference : Money::zero(),
                'credit' => $isDebit ? Money::zero() : $difference->multiply(-1),
                'description' => 'Payroll control rounding / shortfall adjustment',
                'employee_id' => null,
                'payroll_run_employee_id' => null,
                'payroll_earning_id' => null,
                'payroll_deduction_id' => null,
                'percentage' => 100,
                'allocation_group' => null,
                'assignments' => [],
                'metadata' => ['balancing_line' => true, 'difference' => $difference->toDecimal()],
            ];
        }

        return $lines;
    }

    private function addTierLine(array &$lines, PayrollRun $run, $result, Employee $employee, string $type, mixed $amount, string $description): void
    {
        $value = Money::from($amount ?? 0);
        if (! $value->isPositive()) {
            return;
        }

        $account = $this->accounts->resolve($run, $employee, $type, null, 'credit');
        $this->addLine($lines, $employee, $result->id, $account, null, $value, $description.' - '.$employee->employee_number, null, null, null, $type);
    }

    private function addLine(
        array &$lines,
        Employee $employee,
        int $runEmployeeId,
        $account,
        ?Money $debit,
        ?Money $credit,
        string $description,
        ?int $componentId,
        ?int $earningId,
        ?int $deductionId,
        string $componentType,
    ): void {
        $amount = $debit ?? $credit ?? Money::zero();
        if ($amount->isZero()) {
            return;
        }

        $split = $this->analysis->splitAllocations($employee, $componentType, $componentId);

        if ($split) {
            $percentages = [];
            foreach ($split as $index => $allocation) {
                $percentages[$index] = $allocation['percentage'];
            }
            $allocated = $amount->allocateByPercentages($percentages);
            $groupId = $employee->id.'-'.$componentType.'-'.($componentId ?? 'x').'-'.($earningId ?? $deductionId ?? 'x');

            foreach ($split as $index => $allocation) {
                $assignments = $this->assignmentCache[$employee->id.'|'.$componentType.'|'.$componentId]
                    ??= $this->analysis->assignments($employee, $componentType, $componentId);
                $assignments[$allocation['dimension_id']] = $allocation['value_id'];

                $lines[] = [
                    'account_id' => $account->id,
                    'account_code' => $account->code,
                    'account_name' => $account->name,
                    'debit' => $debit ? $allocated[$index] : Money::zero(),
                    'credit' => $credit ? $allocated[$index] : Money::zero(),
                    'description' => $description,
                    'employee_id' => $employee->id,
                    'payroll_run_employee_id' => $runEmployeeId,
                    'payroll_earning_id' => $earningId,
                    'payroll_deduction_id' => $deductionId,
                    'percentage' => $allocation['percentage'],
                    'allocation_group' => $groupId,
                    'assignments' => $assignments,
                    'metadata' => ['split' => true],
                ];
            }

            return;
        }

        $assignments = $this->assignmentCache[$employee->id.'|'.$componentType.'|'.$componentId]
            ??= $this->analysis->assignments($employee, $componentType, $componentId);

        $lines[] = [
            'account_id' => $account->id,
            'account_code' => $account->code,
            'account_name' => $account->name,
            'debit' => $debit ?? Money::zero(),
            'credit' => $credit ?? Money::zero(),
            'description' => $description,
            'employee_id' => $employee->id,
            'payroll_run_employee_id' => $runEmployeeId,
            'payroll_earning_id' => $earningId,
            'payroll_deduction_id' => $deductionId,
            'percentage' => 100,
            'allocation_group' => null,
            'assignments' => $assignments,
            'metadata' => null,
        ];
    }

    private function total(array $lines, string $side): string
    {
        $total = Money::zero();
        foreach ($lines as $line) {
            $total = $total->add($line[$side]);
        }

        return $total->toDecimal();
    }

    private function journalNumber(PayrollRun $run): string
    {
        return 'PAY-'.($run->period?->code ?? $run->payroll_period_id).'-'.$run->id;
    }
}
