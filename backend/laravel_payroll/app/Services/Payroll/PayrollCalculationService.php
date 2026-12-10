<?php

namespace App\Services\Payroll;

use App\Models\AttendanceRecord;
use App\Models\ContributionType;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeContribution;
use App\Models\LeaveApplication;
use App\Models\OvertimeRecord;
use App\Models\PayrollAdjustment;
use App\Models\PayrollDeduction;
use App\Models\PayrollEarning;
use App\Models\PayrollInput;
use App\Models\PayrollPensionDetail;
use App\Models\PayrollRun;
use App\Models\PayrollRunEmployee;
use App\Models\PayrollTaxDetail;
use App\Models\StatutoryRuleSet;
use App\Models\Timesheet;
use App\Models\User;
use App\Services\Statutory\GhanaStatutoryService;
use App\Support\Money;
use Carbon\Carbon;
use Carbon\CarbonInterface;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Throwable;

class PayrollCalculationService
{
    public function __construct(
        private readonly GhanaStatutoryService $statutory,
        private readonly FormulaEvaluator $formula,
    ) {}

    public function calculate(PayrollRun $run, ?User $actor = null): PayrollRun
    {
        $run->loadMissing('period.payrollGroup', 'payrollGroup');

        if ($run->isLocked()) {
            throw new \RuntimeException('This payroll run is locked and cannot be recalculated. Reverse or reopen it through the controlled process.');
        }

        if (! in_array($run->status, ['draft', 'calculated', 'validated', 'review'], true)) {
            throw new \RuntimeException("Payroll run in status [{$run->status}] cannot be calculated.");
        }

        $period = $run->period;
        $ruleSet = $run->statutory_rule_set_id
            ? StatutoryRuleSet::find($run->statutory_rule_set_id)
            : $this->statutory->resolveRuleSet($period->end_date->toDateString());

        if (! $ruleSet) {
            throw new \RuntimeException('No statutory rule set could be resolved for this payroll period.');
        }

        if (! $ruleSet->isEffectiveOn($period->end_date->toDateString())) {
            throw new \RuntimeException("The selected statutory rule set [{$ruleSet->code}] is not effective for the payroll period. Select an effective version.");
        }

        $employees = $this->eligibleEmployees($run);
        $workingDays = $this->workingDays($period->start_date, $period->end_date);

        $results = [];
        $exceptions = [];

        DB::transaction(function () use ($run, $employees, $period, $workingDays, $ruleSet, &$results, &$exceptions) {
            PayrollRunEmployee::query()->where('payroll_run_id', $run->id)->delete();

            foreach ($employees as $employee) {
                try {
                    $results[] = $this->calculateEmployee($run, $employee, $period, $workingDays, $ruleSet);
                } catch (Throwable $exception) {
                    $exceptions[] = [
                        'employee_id' => $employee->id,
                        'employee_number' => $employee->employee_number,
                        'employee_name' => $employee->full_name,
                        'message' => $exception->getMessage(),
                    ];
                }
            }

            $run->forceFill([
                'statutory_rule_set_id' => $ruleSet->id,
                'status' => 'calculated',
                'employee_count' => count($results),
                'total_gross' => $this->sum($results, 'gross_earnings'),
                'total_earnings' => $this->sum($results, 'gross_earnings'),
                'total_deductions' => $this->sum($results, 'total_deductions'),
                'total_paye' => $this->sum($results, 'paye'),
                'total_employee_pension' => $this->sum($results, 'employee_pension'),
                'total_employer_pension' => $this->sum($results, 'employer_pension'),
                'total_net_pay' => $this->sum($results, 'net_pay'),
                'total_employer_cost' => $this->sum($results, 'employer_cost'),
                'exception_count' => count($exceptions),
                'exceptions' => $exceptions,
                'calculated_by' => auth()->id(),
                'calculated_at' => now(),
            ])->save();
        });

        return $run->fresh(['employeeResults.employee', 'employeeResults.earnings', 'employeeResults.deductions']);
    }

    /**
     * @return Collection<int, Employee>
     */
    private function eligibleEmployees(PayrollRun $run): Collection
    {
        $period = $run->period;
        $group = $run->payrollGroup;

        $query = Employee::query()
            ->with([
                'salaryHistory',
                'earnings.earningType',
                'deductions.deductionType',
                'contributions.contributionType',
                'loans',
                'salaryGrade',
                'jobGrade',
                'salaryStep',
                'department',
                'branch',
                'businessUnit',
                'costCentre',
                'position',
                'category',
            ])
            ->where('payroll_group_id', $group?->id)
            ->whereIn('employment_status', ['active', 'probation', 'confirmed', 'suspended', 'on_leave'])
            ->where('employment_date', '<=', $period->end_date)
            ->where(fn ($q) => $q->whereNull('exit_date')->orWhere('exit_date', '>=', $period->start_date));

        if ($group && $group->employee_selection_rule === 'filters' && is_array($group->selection_filters)) {
            $filters = $group->selection_filters;
            foreach (['department_id', 'branch_id', 'employee_category', 'employment_type'] as $field) {
                if (! empty($filters[$field])) {
                    $query->where($field, $filters[$field]);
                }
            }
            if (! empty($filters['employee_ids'])) {
                $query->whereIn('id', (array) $filters['employee_ids']);
            }
        }

        return $query->orderBy('employee_number')->get();
    }

    private function calculateEmployee(PayrollRun $run, Employee $employee, $period, int $workingDays, $ruleSet): PayrollRunEmployee
    {
        $warnings = [];
        $today = $period->end_date->toDateString();

        $salary = $employee->salaryHistory
            ->first(fn ($row) => $row->effective_from->toDateString() <= $today
                && ($row->effective_to === null || $row->effective_to->toDateString() >= $today));

        $monthlyBasic = $salary ? Money::from($salary->basic_salary) : Money::zero();
        if (! $salary) {
            $gradeBasic = $employee->salaryGrade && $employee->salary_step
                ? $employee->salaryGrade->basicForStep((int) $employee->salary_step)
                : null;

            if ($gradeBasic !== null) {
                $monthlyBasic = Money::from($gradeBasic);
                $warnings[] = 'No effective salary history row found; employee salary grade step was used as fallback.';
            } elseif ($employee->salaryStep) {
                $monthlyBasic = Money::from($employee->salaryStep->basic_salary);
                $warnings[] = 'No effective salary history row found; employee salary step was used as fallback.';
            } else {
                $warnings[] = 'No effective salary record found. Employee included with zero basic salary.';
            }
        }

        $employmentStart = $employee->employment_date->max($period->start_date)->toDateString();
        $employmentEnd = $employee->exit_date
            ? $employee->exit_date->min($period->end_date)->toDateString()
            : $period->end_date->toDateString();
        $eligibleDays = $this->workingDays(Carbon::parse($employmentStart), Carbon::parse($employmentEnd));
        $periodDays = max(1, $workingDays);

        $unpaidLeaveDays = $this->unpaidLeaveDays($employee, $period);
        $absenceDays = $this->absenceDays($employee, $period);
        $payableDays = max(0, min($eligibleDays, $periodDays - $unpaidLeaveDays - $absenceDays));

        $prorationFactor = min(1, $payableDays / $periodDays);
        $proratedBasic = $monthlyBasic->multiply($prorationFactor);

        $timedEmployee = $employee->category
            ? (bool) $employee->category->is_timesheet_based
            : (in_array($employee->employment_type, ['casual', 'hourly', 'daily'], true)
                || in_array($employee->employee_category, ['casual', 'daily', 'hourly'], true));

        if ($timedEmployee) {
            $hours = $this->approvedTimesheetHours($employee, $period, 'normal');
            $hourlyRate = $monthlyBasic->divide(max(1, $periodDays * 8));
            $proratedBasic = $hourlyRate->multiply($hours);
            $payableDays = $hours / 8;

            if ($hours <= 0) {
                $warnings[] = 'Basic salary is timesheet-based but no approved timesheet hours were found for this period.';
            }
        }

        /** @var array<int, array<string, mixed>> $earnings */
        $earnings = [];
        $addEarning = function (string $code, string $name, Money $amount, array $options = []) use (&$earnings) {
            if ($amount->isZero()) {
                return;
            }
            $earnings[] = array_merge([
                'earning_type_id' => null,
                'code' => $code,
                'name' => $name,
                'amount' => $amount,
                'quantity' => null,
                'rate' => null,
                'percentage' => null,
                'is_taxable' => true,
                'is_pensionable' => false,
                'include_in_gross' => true,
                'is_bonus' => false,
                'is_overtime' => false,
                'is_commission' => false,
                'source' => 'calculated',
            ], $options);
        };

        $addEarning('BASIC', 'Basic Salary', $proratedBasic, [
            'is_pensionable' => true,
            'is_taxable' => true,
            'source' => 'salary',
        ]);

        $variables = [
            'basic' => $proratedBasic->toFloat(),
            'prorated_basic' => $proratedBasic->toFloat(),
            'monthly_basic' => $monthlyBasic->toFloat(),
            'payable_days' => $payableDays,
            'period_days' => $periodDays,
            'gross' => $proratedBasic->toFloat(),
        ];

        // Recurring employee earnings.
        foreach ($employee->earnings as $assignment) {
            $type = $assignment->earningType;
            if (! $type || ! $type->is_active) {
                continue;
            }
            if (! $assignment->is_active) {
                continue;
            }
            if (! $this->appliesToEmployee($type, $employee)) {
                continue;
            }
            if ($assignment->effective_from->greaterThan($period->end_date)) {
                continue;
            }
            if ($assignment->effective_to && $assignment->effective_to->lessThan($period->start_date)) {
                continue;
            }
            if (in_array($type->calculation_method, ['manual', 'performance'], true)) {
                continue;
            }

            $amount = $this->computeEarning($type, $assignment, $employee, $period, $proratedBasic, $monthlyBasic, $payableDays, $periodDays, $earnings, $variables);
            if ($amount->isZero()) {
                continue;
            }

            $addEarning($type->code, $type->name, $amount, [
                'earning_type_id' => $type->id,
                'percentage' => $assignment->percentage ?? $type->percentage,
                'is_taxable' => $type->is_taxable,
                'is_pensionable' => $type->is_pensionable,
                'include_in_gross' => $type->include_in_gross,
                'is_bonus' => $type->is_bonus,
                'is_overtime' => $type->is_overtime,
                'is_commission' => $type->is_commission,
                'source' => 'setup',
            ]);
        }

        // One-time approved payroll inputs (allowances, bonuses, commissions, arrears).
        $inputs = PayrollInput::query()
            ->where('payroll_period_id', $period->id)
            ->where('employee_id', $employee->id)
            ->where('component_type', 'earning')
            ->where('status', 'approved')
            ->get();

        foreach ($inputs as $input) {
            $type = EarningType::find($input->component_id);
            if (! $type) {
                continue;
            }
            $addEarning($type->code, $type->name, Money::from($input->amount), [
                'earning_type_id' => $type->id,
                'quantity' => $input->quantity,
                'rate' => $input->rate,
                'is_taxable' => $type->is_taxable,
                'is_pensionable' => $type->is_pensionable,
                'include_in_gross' => $type->include_in_gross,
                'is_bonus' => $type->is_bonus,
                'is_overtime' => $type->is_overtime,
                'is_commission' => $type->is_commission,
                'source' => 'input',
            ]);
        }

        // Approved one-time payroll adjustments (arrears, corrections, recovery).
        $adjustments = PayrollAdjustment::query()
            ->where('payroll_period_id', $period->id)
            ->where('employee_id', $employee->id)
            ->where('status', 'approved')
            ->get();

        foreach ($adjustments as $adjustment) {
            if ($adjustment->type === 'deduction') {
                continue;
            }
            $addEarning('ADJ-'.$adjustment->id, 'Payroll adjustment: '.$adjustment->reason, Money::from($adjustment->amount), [
                'is_taxable' => true,
                'is_pensionable' => false,
                'source' => 'adjustment',
            ]);
        }

        // Approved overtime records.
        $overtimeRecords = OvertimeRecord::query()
            ->where('employee_id', $employee->id)
            ->whereBetween('overtime_date', [$period->start_date, $period->end_date])
            ->where('status', 'approved')
            ->get();

        $overtimeEarningType = EarningType::query()
            ->where('bus_id', $run->bus_id)
            ->where('is_overtime', true)
            ->where('is_active', true)
            ->first();

        $overtimeTotal = Money::zero();
        foreach ($overtimeRecords as $record) {
            $rule = $this->statutory->overtimeRule($ruleSet, $employee->employee_category, $record->type);
            $multiplier = (float) $record->multiplier > 0 ? (float) $record->multiplier : $rule['multiplier'];
            $hourly = $record->hourly_rate
                ? Money::from($record->hourly_rate)
                : $monthlyBasic->divide(max(1, $periodDays * 8));
            $amount = $record->amount && Money::from($record->amount)->isPositive()
                ? Money::from($record->amount)
                : $hourly->multiply($multiplier)->multiply($record->hours);

            $addEarning(
                $overtimeEarningType?->code ?? 'OVERTIME',
                $overtimeEarningType?->name ?? 'Overtime',
                $amount,
                [
                    'earning_type_id' => $overtimeEarningType?->id,
                    'quantity' => $record->hours,
                    'rate' => $hourly->toDecimal(),
                    'is_taxable' => true,
                    'is_pensionable' => false,
                    'is_overtime' => true,
                    'source' => 'overtime',
                ]
            );
            $overtimeTotal = $overtimeTotal->add($amount);
        }

        // If no overtime records exist, fall back to approved timesheet overtime hours.
        if ($overtimeRecords->isEmpty() && $overtimeEarningType) {
            $hours = $this->approvedTimesheetHours($employee, $period, 'overtime');
            if ($hours > 0) {
                $rule = $this->statutory->overtimeRule($ruleSet, $employee->employee_category);
                $hourly = $monthlyBasic->divide(max(1, $periodDays * 8));
                $amount = $hourly->multiply($rule['multiplier'])->multiply($hours);
                $addEarning($overtimeEarningType->code, $overtimeEarningType->name, $amount, [
                    'earning_type_id' => $overtimeEarningType->id,
                    'quantity' => $hours,
                    'rate' => $hourly->toDecimal(),
                    'is_overtime' => true,
                    'is_pensionable' => false,
                    'source' => 'timesheet',
                ]);
                $overtimeTotal = $overtimeTotal->add($amount);
            }
        }

        $gross = Money::zero();
        $taxable = Money::zero();
        $pensionable = Money::zero();
        $bonus = Money::zero();

        foreach ($earnings as $line) {
            if ($line['include_in_gross']) {
                $gross = $gross->add($line['amount']);
            }
            if ($line['is_taxable']) {
                $taxable = $taxable->add($line['amount']);
            }
            if ($line['is_pensionable']) {
                $pensionable = $pensionable->add($line['amount']);
            }
            if ($line['is_bonus']) {
                $bonus = $bonus->add($line['amount']);
            }
        }

        $isCasual = $employee->employment_type === 'casual' || $employee->employee_category === 'casual';

        // Pension (SSNIT three-tier). Casual workers are not enrolled by default.
        $pension = $isCasual
            ? [
                'base' => Money::zero(),
                'employee_tier1' => Money::zero(),
                'employee_tier2' => Money::zero(),
                'employee_total' => Money::zero(),
                'employer_tier1' => Money::zero(),
                'employer_tier2' => Money::zero(),
                'employer_total' => Money::zero(),
            ]
            : $this->statutory->pension($pensionable, $ruleSet);

        $tier3 = $employee->tier3_monthly ? Money::from($employee->tier3_monthly)->min($gross) : Money::zero();
        $employeePension = $pension['employee_total']->add($tier3);
        $employerPension = $pension['employer_total'];

        $ytd = $this->yearToDate($employee, $period);
        $annualBasic = $monthlyBasic->multiply(12);
        $bonusSplit = $this->statutory->bonusSplit($bonus, $annualBasic, $ytd['bonus'], $ruleSet);

        // Remove qualifying bonus from the marginal PAYE base; excess remains taxable at marginal rates.
        $taxableForPaye = $taxable->subtract($pension['employee_total'])->max(Money::zero());
        $payeBase = $taxableForPaye->subtract($bonusSplit['qualifying']);

        // Special overtime treatment.
        $overtimeRule = $this->statutory->overtimeRule($ruleSet, $employee->employee_category);
        $specialOvertime = Money::zero();
        $overtimeTax = Money::zero();
        $overtimeTreatment = $overtimeRule['tax_treatment'];

        if ($overtimeTreatment === 'special' && $overtimeRule['special_tax_rate'] !== null && $overtimeTotal->isPositive()) {
            $threshold = $overtimeRule['income_threshold'];
            $aboveThreshold = $threshold !== null && $taxableForPaye->greaterThan($threshold);
            if (! $aboveThreshold) {
                $specialOvertime = $overtimeTotal;
                $overtimeTax = $overtimeTotal->percentage($overtimeRule['special_tax_rate']);
                $payeBase = $payeBase->subtract($specialOvertime)->max(Money::zero());
            }
        } elseif ($overtimeTreatment === 'exempt') {
            $payeBase = $payeBase->subtract($overtimeTotal)->max(Money::zero());
        }

        $taxDetails = [];
        $paye = Money::zero();

        if ($isCasual) {
            $casualRate = $this->statutory->casualWorkerRate($ruleSet);
            $casualTax = $gross->percentage($casualRate);
            $paye = $casualTax;
            $taxDetails[] = [
                'sequence' => 900,
                'bracket_from' => '0.00',
                'bracket_to' => null,
                'rate' => (string) $casualRate,
                'taxable_amount' => $gross->toDecimal(),
                'tax_amount' => $casualTax->toDecimal(),
                'kind' => 'casual_withholding',
            ];
        } else {
            $residency = $employee->tax_residency === 'non_resident' ? 'non_resident' : 'all';
            $primary = $this->statutory->paye($payeBase, $ruleSet, $residency);
            $paye = $primary['total'];
            foreach ($primary['lines'] as $line) {
                $taxDetails[] = $line;
            }

            if ($bonusSplit['excess']->isPositive()) {
                // payeBase already includes the excess bonus, so the primary PAYE
                // includes tax on it at the marginal rate. Capture the attributable
                // amount for reporting without adding it a second time.
                $withoutExcess = $this->statutory->paye($payeBase->subtract($bonusSplit['excess']), $ruleSet, $residency);
                $excessTax = $primary['total']->subtract($withoutExcess['total']);
                $taxDetails[] = [
                    'sequence' => 901,
                    'bracket_from' => $payeBase->subtract($bonusSplit['excess'])->toDecimal(),
                    'bracket_to' => $payeBase->toDecimal(),
                    'rate' => '35.0000',
                    'taxable_amount' => $bonusSplit['excess']->toDecimal(),
                    'tax_amount' => $excessTax->toDecimal(),
                    'kind' => 'bonus_excess_marginal',
                ];
            }

            if ($bonusSplit['qualifying_tax']->isPositive()) {
                $paye = $paye->add($bonusSplit['qualifying_tax']);
                $taxDetails[] = [
                    'sequence' => 902,
                    'bracket_from' => '0.00',
                    'bracket_to' => $bonusSplit['qualifying']->toDecimal(),
                    'rate' => (string) $bonusSplit['qualifying_rate'],
                    'taxable_amount' => $bonusSplit['qualifying']->toDecimal(),
                    'tax_amount' => $bonusSplit['qualifying_tax']->toDecimal(),
                    'kind' => 'qualifying_bonus',
                ];
            }

            if ($overtimeTax->isPositive()) {
                $paye = $paye->add($overtimeTax);
                $taxDetails[] = [
                    'sequence' => 903,
                    'bracket_from' => '0.00',
                    'bracket_to' => $specialOvertime->toDecimal(),
                    'rate' => (string) $overtimeRule['special_tax_rate'],
                    'taxable_amount' => $specialOvertime->toDecimal(),
                    'tax_amount' => $overtimeTax->toDecimal(),
                    'kind' => 'overtime_special',
                ];
            }
        }

        // Other deductions (non-statutory), including loans and one-time inputs.
        $deductions = [];
        $addDeduction = function (string $code, string $name, Money $amount, array $options = []) use (&$deductions) {
            if (! $amount->isPositive()) {
                return;
            }
            $deductions[] = array_merge([
                'deduction_type_id' => null,
                'contribution_type_id' => null,
                'loan_id' => null,
                'code' => $code,
                'name' => $name,
                'amount' => $amount,
                'is_statutory' => false,
                'is_loan_repayment' => false,
                'priority' => 100,
                'source' => 'setup',
            ], $options);
        };

        foreach ($employee->deductions as $assignment) {
            $type = $assignment->deductionType;
            if (! $type || ! $type->is_active) {
                continue;
            }
            if (! $assignment->is_active) {
                continue;
            }
            if ($assignment->start_date->greaterThan($period->end_date)) {
                continue;
            }
            if ($assignment->end_date && $assignment->end_date->lessThan($period->start_date)) {
                continue;
            }
            if (! $this->appliesToEmployee($type, $employee)) {
                continue;
            }

            $amount = $this->computeDeduction($type, $assignment, $proratedBasic, $gross, $variables);
            if ($amount->isPositive()) {
                $addDeduction($type->code, $type->name, $amount, [
                    'deduction_type_id' => $type->id,
                    'priority' => (int) $type->priority,
                    'source' => 'setup',
                ]);
            }
        }

        foreach ($employee->contributions as $assignment) {
            $type = $assignment->contributionType;
            if (! $type || ! $type->is_active || ! $assignment->is_active) {
                continue;
            }
            if ($assignment->effective_from->greaterThan($period->end_date)) {
                continue;
            }
            if ($assignment->effective_to && $assignment->effective_to->lessThan($period->start_date)) {
                continue;
            }

            $amount = $this->computeContribution($type, $assignment, $proratedBasic, $gross);
            if ($amount->isPositive()) {
                $addDeduction($type->code, $type->name, $amount, [
                    'contribution_type_id' => $type->id,
                    'priority' => (int) $type->priority,
                    'source' => 'contribution',
                ]);
            }
        }

        $deductionInputs = PayrollInput::query()
            ->where('payroll_period_id', $period->id)
            ->where('employee_id', $employee->id)
            ->where('component_type', 'deduction')
            ->where('status', 'approved')
            ->get();

        foreach ($deductionInputs as $input) {
            $type = DeductionType::find($input->component_id);
            if (! $type) {
                continue;
            }
            $addDeduction($type->code, $type->name, Money::from($input->amount), [
                'deduction_type_id' => $type->id,
                'priority' => (int) $type->priority,
                'source' => 'input',
            ]);
        }

        foreach ($adjustments as $adjustment) {
            if ($adjustment->type !== 'deduction') {
                continue;
            }
            $addDeduction('ADJ-'.$adjustment->id, 'Payroll recovery: '.$adjustment->reason, Money::from($adjustment->amount), [
                'priority' => 90,
                'source' => 'adjustment',
            ]);
        }

        foreach ($employee->loans as $loan) {
            if (! in_array($loan->status, ['active', 'disbursed'], true) || ! Money::from($loan->balance)->isPositive()) {
                continue;
            }
            $balance = Money::from($loan->balance);
            $installment = Money::from($loan->installment_amount);
            if (! $installment->isPositive()) {
                $remaining = max(1, $loan->term_months);
                $installment = $balance->divide($remaining);
            }
            $addDeduction('LOAN_'.$loan->loan_number, 'Loan Repayment - '.$loan->loan_number, $installment->min($balance), [
                'loan_id' => $loan->id,
                'is_loan_repayment' => true,
                'priority' => 40,
                'source' => 'loan',
            ]);
        }

        // Statutory deductions are mandatory and are applied before net pay protection.
        $statutoryDeductions = [];
        if ($employeePension->isPositive()) {
            $statutoryDeductions[] = [
                'deduction_type_id' => null,
                'loan_id' => null,
                'code' => 'PENSION_EE',
                'name' => 'Employee Pension Contribution',
                'amount' => $employeePension,
                'is_statutory' => true,
                'is_loan_repayment' => false,
                'priority' => 10,
                'source' => 'statutory',
            ];
        }
        if ($paye->isPositive()) {
            $statutoryDeductions[] = [
                'deduction_type_id' => null,
                'loan_id' => null,
                'code' => 'PAYE',
                'name' => 'PAYE Income Tax',
                'amount' => $paye,
                'is_statutory' => true,
                'is_loan_repayment' => false,
                'priority' => 20,
                'source' => 'statutory',
            ];
        }

        $statutoryTotal = Money::zero();
        foreach ($statutoryDeductions as $row) {
            $statutoryTotal = $statutoryTotal->add($row['amount']);
        }

        // Apply non-statutory deductions in priority order without allowing negative net pay.
        usort($deductions, fn ($a, $b) => $a['priority'] <=> $b['priority']);
        $available = $gross->subtract($statutoryTotal);
        $unapplied = Money::zero();
        $applied = [];

        foreach ($deductions as $row) {
            $desired = $row['amount'];
            if (! $available->isPositive()) {
                $unapplied = $unapplied->add($desired);

                continue;
            }
            $amount = $desired->min($available);
            if ($amount->isPositive()) {
                $row['amount'] = $amount;
                $applied[] = $row;
                $available = $available->subtract($amount);
            }
            $shortfall = $desired->subtract($amount);
            if ($shortfall->isPositive()) {
                $unapplied = $unapplied->add($shortfall);
            }
        }

        $allDeductions = array_merge($statutoryDeductions, $applied);
        $totalDeductions = Money::zero();
        foreach ($allDeductions as $row) {
            $totalDeductions = $totalDeductions->add($row['amount']);
        }

        $net = $gross->subtract($totalDeductions);
        if ($net->isNegative()) {
            $warnings[] = 'Statutory deductions exceed gross pay. Net pay has been floored at zero and the shortfall must be recovered under an approved arrangement.';
            $net = Money::zero();
        }
        if ($unapplied->isPositive()) {
            $warnings[] = 'Some deductions could not be applied without producing negative net pay: '.$unapplied->toDecimal().'.';
        }

        $employerCost = $gross->add($employerPension);

        $breakdown = [
            'employee' => [
                'id' => $employee->id,
                'number' => $employee->employee_number,
                'name' => $employee->full_name,
                'category' => $employee->employee_category,
                'employment_type' => $employee->employment_type,
            ],
            'period' => [
                'code' => $period->code,
                'start' => $period->start_date->toDateString(),
                'end' => $period->end_date->toDateString(),
                'working_days' => $periodDays,
                'payable_days' => $payableDays,
                'unpaid_leave_days' => $unpaidLeaveDays,
                'absence_days' => $absenceDays,
            ],
            'salary' => [
                'monthly_basic' => $monthlyBasic->toDecimal(),
                'prorated_basic' => $proratedBasic->toDecimal(),
                'proration_factor' => round($prorationFactor, 6),
                'grade' => $employee->salaryGrade?->name ?? $employee->jobGrade?->name,
                'step' => $employee->salary_step ?? $employee->salaryStep?->step_number,
            ],
            'earnings' => array_map(fn ($line) => [
                'code' => $line['code'],
                'name' => $line['name'],
                'amount' => $line['amount']->toDecimal(),
                'is_taxable' => $line['is_taxable'],
                'is_pensionable' => $line['is_pensionable'],
                'source' => $line['source'],
            ], $earnings),
            'statutory' => [
                'gross' => $gross->toDecimal(),
                'taxable' => $taxable->toDecimal(),
                'pensionable' => $pensionable->toDecimal(),
                'taxable_for_paye' => $taxableForPaye->toDecimal(),
                'paye_base' => $payeBase->toDecimal(),
                'paye' => $paye->toDecimal(),
                'bonus' => $bonus->toDecimal(),
                'qualifying_bonus' => $bonusSplit['qualifying']->toDecimal(),
                'bonus_tax' => $bonusSplit['qualifying_tax']->toDecimal(),
                'overtime' => $overtimeTotal->toDecimal(),
                'overtime_special_tax' => $overtimeTax->toDecimal(),
                'overtime_treatment' => $overtimeTreatment,
                'pension_base' => $pension['base']->toDecimal(),
                'employee_pension' => $employeePension->toDecimal(),
                'tier3' => $tier3->toDecimal(),
                'employer_pension' => $employerPension->toDecimal(),
                'residency' => $employee->tax_residency,
                'is_casual' => $isCasual,
            ],
            'deductions' => array_map(fn ($row) => [
                'code' => $row['code'],
                'name' => $row['name'],
                'amount' => $row['amount']->toDecimal(),
                'is_statutory' => $row['is_statutory'],
                'source' => $row['source'],
            ], $allDeductions),
            'totals' => [
                'gross' => $gross->toDecimal(),
                'total_deductions' => $totalDeductions->toDecimal(),
                'net' => $net->toDecimal(),
                'employer_cost' => $employerCost->toDecimal(),
                'unapplied_deductions' => $unapplied->toDecimal(),
            ],
            'ytd' => [
                'gross' => $ytd['gross']->add($gross)->toDecimal(),
                'taxable' => $ytd['taxable']->add($taxable)->toDecimal(),
                'paye' => $ytd['paye']->add($paye)->toDecimal(),
                'pension' => $ytd['pension']->add($employeePension)->toDecimal(),
                'bonus' => $ytd['bonus']->add($bonus)->toDecimal(),
            ],
        ];

        $result = PayrollRunEmployee::query()->create([
            'bus_id' => $run->bus_id,
            'payroll_run_id' => $run->id,
            'employee_id' => $employee->id,
            'basic_salary' => $monthlyBasic->toDecimal(),
            'prorated_basic' => $proratedBasic->toDecimal(),
            'payable_days' => $payableDays,
            'period_days' => $periodDays,
            'unpaid_leave_days' => $unpaidLeaveDays,
            'gross_earnings' => $gross->toDecimal(),
            'taxable_earnings' => $taxable->toDecimal(),
            'pensionable_earnings' => $pensionable->toDecimal(),
            'employee_pension' => $employeePension->toDecimal(),
            'employer_pension' => $employerPension->toDecimal(),
            'tier1_employee' => $pension['employee_tier1']->toDecimal(),
            'tier2_employee' => $pension['employee_tier2']->toDecimal(),
            'tier3_employee' => $tier3->toDecimal(),
            'tier1_employer' => $pension['employer_tier1']->toDecimal(),
            'tier2_employer' => $pension['employer_tier2']->toDecimal(),
            'paye' => $paye->toDecimal(),
            'bonus_tax' => $bonusSplit['qualifying_tax']->toDecimal(),
            'bonus_earnings' => $bonus->toDecimal(),
            'overtime_tax' => $overtimeTax->toDecimal(),
            'total_deductions' => $totalDeductions->toDecimal(),
            'net_pay' => $net->toDecimal(),
            'unapplied_deductions' => $unapplied->toDecimal(),
            'employer_cost' => $employerCost->toDecimal(),
            'ytd_gross' => $ytd['gross']->add($gross)->toDecimal(),
            'ytd_taxable' => $ytd['taxable']->add($taxable)->toDecimal(),
            'ytd_paye' => $ytd['paye']->add($paye)->toDecimal(),
            'ytd_pension' => $ytd['pension']->add($employeePension)->toDecimal(),
            'ytd_bonus' => $ytd['bonus']->add($bonus)->toDecimal(),
            'qualifying_bonus' => $bonusSplit['qualifying']->toDecimal(),
            'status' => 'calculated',
            'breakdown' => $breakdown,
            'warnings' => $warnings,
            'calculation_hash' => hash('sha256', json_encode([
                $employee->id,
                $monthlyBasic->toDecimal(),
                $proratedBasic->toDecimal(),
                array_map(fn ($e) => [$e['code'], $e['amount']->toDecimal()], $earnings),
                array_map(fn ($d) => [$d['code'], $d['amount']->toDecimal()], $allDeductions),
                $ruleSet->id,
                $ruleSet->updated_at?->toIso8601String(),
                $ytd['paye']->toDecimal(),
                $ytd['bonus']->toDecimal(),
            ])),
        ]);

        foreach ($earnings as $line) {
            PayrollEarning::query()->create([
                'payroll_run_employee_id' => $result->id,
                'earning_type_id' => $line['earning_type_id'],
                'code' => $line['code'],
                'name' => $line['name'],
                'amount' => $line['amount']->toDecimal(),
                'quantity' => $line['quantity'],
                'rate' => $line['rate'],
                'percentage' => $line['percentage'],
                'is_taxable' => $line['is_taxable'],
                'is_pensionable' => $line['is_pensionable'],
                'source' => $line['source'],
            ]);
        }

        foreach ($allDeductions as $row) {
            PayrollDeduction::query()->create([
                'payroll_run_employee_id' => $result->id,
                'deduction_type_id' => $row['deduction_type_id'],
                'contribution_type_id' => $row['contribution_type_id'] ?? null,
                'loan_id' => $row['loan_id'],
                'code' => $row['code'],
                'name' => $row['name'],
                'amount' => $row['amount']->toDecimal(),
                'is_statutory' => $row['is_statutory'],
                'is_loan_repayment' => $row['is_loan_repayment'],
                'priority' => $row['priority'],
                'source' => $row['source'],
            ]);
        }

        foreach ($taxDetails as $detail) {
            PayrollTaxDetail::query()->create([
                'payroll_run_employee_id' => $result->id,
                'sequence' => $detail['sequence'],
                'bracket_from' => $detail['bracket_from'],
                'bracket_to' => $detail['bracket_to'],
                'rate' => $detail['rate'],
                'taxable_amount' => $detail['taxable_amount'],
                'tax_amount' => $detail['tax_amount'],
            ]);
        }

        PayrollPensionDetail::query()->create([
            'payroll_run_employee_id' => $result->id,
            'scheme' => 'SSNIT',
            'tier' => 'tier_1',
            'base_amount' => $pension['base']->toDecimal(),
            'employee_amount' => $pension['employee_tier1']->toDecimal(),
            'employer_amount' => $pension['employer_tier1']->toDecimal(),
            'provider' => $employee->pension_provider,
        ]);
        PayrollPensionDetail::query()->create([
            'payroll_run_employee_id' => $result->id,
            'scheme' => 'Occupational',
            'tier' => 'tier_2',
            'base_amount' => $pension['base']->toDecimal(),
            'employee_amount' => $pension['employee_tier2']->toDecimal(),
            'employer_amount' => $pension['employer_tier2']->toDecimal(),
            'provider' => $employee->pension_provider,
        ]);
        if ($tier3->isPositive()) {
            PayrollPensionDetail::query()->create([
                'payroll_run_employee_id' => $result->id,
                'scheme' => 'Voluntary',
                'tier' => 'tier_3',
                'base_amount' => $tier3->toDecimal(),
                'employee_amount' => $tier3->toDecimal(),
                'employer_amount' => '0.00',
                'provider' => $employee->tier3_provider,
            ]);
        }

        return $result;
    }

    private function computeEarning(
        EarningType $type,
        $assignment,
        Employee $employee,
        $period,
        Money $proratedBasic,
        Money $monthlyBasic,
        float $payableDays,
        int $periodDays,
        array $earnings,
        array &$variables,
    ): Money {
        $percentage = $assignment->percentage ?? $type->percentage;

        return match ($type->calculation_method) {
            'fixed' => Money::from($assignment->amount ?? $type->amount),
            'percentage_basic', 'percent_basic' => $proratedBasic->percentage($percentage ?? 0),
            'percentage_of', 'percent_of' => $this->baseEarningAmount($type, $earnings, $proratedBasic)->percentage($percentage ?? 0),
            'hourly' => (function () use ($type, $assignment, $employee, $period, $monthlyBasic, $periodDays) {
                $hours = $this->approvedTimesheetHours($employee, $period, $type->is_overtime ? 'overtime' : 'normal');
                $rate = $assignment->amount
                    ? Money::from($assignment->amount)
                    : ($type->amount && Money::from($type->amount)->isPositive()
                        ? Money::from($type->amount)
                        : $monthlyBasic->divide(max(1, $periodDays * 8)));

                return $rate->multiply($hours);
            })(),
            'daily' => (function () use ($assignment, $type, $monthlyBasic, $periodDays, $payableDays) {
                $rate = $assignment->amount
                    ? Money::from($assignment->amount)
                    : ($type->amount && Money::from($type->amount)->isPositive()
                        ? Money::from($type->amount)
                        : $monthlyBasic->divide(max(1, $periodDays)));

                return $rate->multiply($payableDays);
            })(),
            'formula' => $type->formula
                ? Money::from(number_format($this->formula->evaluate($type->formula, $variables), 2, '.', ''))
                : Money::zero(),
            default => Money::zero(),
        };
    }

    private function computeDeduction($type, $assignment, Money $basic, Money $gross, array $variables): Money
    {
        $amount = match ($type->calculation_method) {
            'fixed', 'manual' => Money::from($assignment->amount ?? $type->amount),
            'percentage_basic', 'percent_basic' => $basic->percentage($assignment->percentage ?? $type->percentage ?? 0),
            'percentage_gross', 'percent_gross' => $gross->percentage($assignment->percentage ?? $type->percentage ?? 0),
            'formula' => $type->formula ? Money::from(number_format($this->formula->evaluate($type->formula, $variables), 2, '.', '')) : Money::zero(),
            default => Money::from($assignment->amount ?? 0),
        };

        if ($type->min_amount !== null) {
            $amount = $amount->max(Money::from($type->min_amount));
        }
        if ($type->max_amount !== null) {
            $amount = $amount->min(Money::from($type->max_amount));
        }

        return $amount->max(Money::zero());
    }

    private function computeContribution(ContributionType $type, EmployeeContribution $assignment, Money $basic, Money $gross): Money
    {
        $amount = match ($type->calculation_method) {
            'fixed', 'manual' => Money::from($assignment->amount ?? $type->amount),
            'percentage_basic', 'percent_basic' => $basic->percentage($assignment->percentage ?? $type->percentage ?? 0),
            'percentage_gross', 'percent_gross' => $gross->percentage($assignment->percentage ?? $type->percentage ?? 0),
            default => Money::from($assignment->amount ?? 0),
        };

        return $amount->max(Money::zero());
    }

    private function baseEarningAmount(EarningType $type, array $earnings, Money $fallback): Money
    {
        if (! $type->base_earning_type_id) {
            return $fallback;
        }
        foreach ($earnings as $line) {
            if ($line['earning_type_id'] === $type->base_earning_type_id) {
                return $line['amount'];
            }
        }

        return $fallback;
    }

    private function appliesToEmployee($type, Employee $employee): bool
    {
        $categories = $type->employee_categories;
        if (is_array($categories) && count($categories) > 0 && ! in_array('all', $categories, true) && ! in_array($employee->employee_category, $categories, true)) {
            return false;
        }
        $employmentTypes = $type->employment_types ?? null;
        if (is_array($employmentTypes) && count($employmentTypes) > 0 && ! in_array('all', $employmentTypes, true) && ! in_array($employee->employment_type, $employmentTypes, true)) {
            return false;
        }

        return true;
    }

    private function approvedTimesheetHours(Employee $employee, $period, string $kind): float
    {
        $timesheetIds = Timesheet::query()
            ->where('employee_id', $employee->id)
            ->where('status', 'approved')
            ->where('week_start', '<=', $period->end_date)
            ->where('week_end', '>=', $period->start_date)
            ->pluck('id');

        if ($timesheetIds->isEmpty()) {
            return 0.0;
        }

        $column = $kind === 'overtime' ? 'overtime_hours' : 'normal_hours';

        return (float) DB::table('timesheet_lines')
            ->whereIn('timesheet_id', $timesheetIds)
            ->whereBetween('work_date', [$period->start_date->toDateString(), $period->end_date->toDateString()])
            ->sum($column);
    }

    private function unpaidLeaveDays(Employee $employee, $period): int
    {
        $applications = LeaveApplication::query()
            ->with('leaveType')
            ->where('employee_id', $employee->id)
            ->where('status', 'approved')
            ->where('start_date', '<=', $period->end_date)
            ->where('end_date', '>=', $period->start_date)
            ->get();

        $days = 0;
        foreach ($applications as $application) {
            if ($application->leaveType?->is_paid !== false) {
                continue;
            }
            $start = $application->start_date->max($period->start_date);
            $end = $application->end_date->min($period->end_date);
            $days += $this->workingDays($start, $end);
        }

        $timesheetDays = DB::table('timesheet_lines')
            ->join('timesheets', 'timesheets.id', '=', 'timesheet_lines.timesheet_id')
            ->where('timesheets.employee_id', $employee->id)
            ->where('timesheets.status', 'approved')
            ->where('timesheet_lines.day_type', 'unpaid_leave')
            ->whereBetween('timesheet_lines.work_date', [$period->start_date->toDateString(), $period->end_date->toDateString()])
            ->distinct()
            ->count('timesheet_lines.work_date');

        return $days + $timesheetDays;
    }

    private function absenceDays(Employee $employee, $period): int
    {
        return AttendanceRecord::query()
            ->where('employee_id', $employee->id)
            ->whereBetween('attendance_date', [$period->start_date, $period->end_date])
            ->where('status', 'absent')
            ->count();
    }

    /**
     * @return array{gross: Money, taxable: Money, paye: Money, pension: Money, bonus: Money}
     */
    private function yearToDate(Employee $employee, $period): array
    {
        $yearStart = $period->start_date->copy()->startOfYear()->toDateString();
        $before = $period->start_date->toDateString();

        $rows = DB::table('payroll_run_employees')
            ->join('payroll_runs', 'payroll_runs.id', '=', 'payroll_run_employees.payroll_run_id')
            ->join('payroll_periods', 'payroll_periods.id', '=', 'payroll_runs.payroll_period_id')
            ->where('payroll_run_employees.employee_id', $employee->id)
            ->whereIn('payroll_runs.status', ['approved', 'posted', 'paid', 'closed'])
            ->where('payroll_periods.start_date', '>=', $yearStart)
            ->where('payroll_periods.start_date', '<', $before)
            ->selectRaw('COALESCE(SUM(payroll_run_employees.gross_earnings),0) as gross')
            ->selectRaw('COALESCE(SUM(payroll_run_employees.taxable_earnings),0) as taxable')
            ->selectRaw('COALESCE(SUM(payroll_run_employees.paye),0) as paye')
            ->selectRaw('COALESCE(SUM(payroll_run_employees.employee_pension),0) as pension')
            ->selectRaw('COALESCE(SUM(payroll_run_employees.bonus_earnings),0) as bonus')
            ->first();

        return [
            'gross' => Money::from($rows->gross ?? 0),
            'taxable' => Money::from($rows->taxable ?? 0),
            'paye' => Money::from($rows->paye ?? 0),
            'pension' => Money::from($rows->pension ?? 0),
            'bonus' => Money::from($rows->bonus ?? 0),
        ];
    }

    private function workingDays(CarbonInterface $start, CarbonInterface $end): int
    {
        $days = 0;
        $cursor = $start->copy()->startOfDay();
        $last = $end->copy()->startOfDay();

        while ($cursor->lessThanOrEqualTo($last)) {
            if (! $cursor->isWeekend()) {
                $days++;
            }
            $cursor = $cursor->addDay();
        }

        return $days;
    }

    private function sum(array $results, string $field): string
    {
        $total = Money::zero();
        foreach ($results as $result) {
            $total = $total->add($result->{$field});
        }

        return $total->toDecimal();
    }
}
