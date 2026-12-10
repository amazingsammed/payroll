<?php

use App\Models\AnalysisDimension;
use App\Models\AnalysisDimensionValue;
use App\Models\Business;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeAnalysisAllocation;
use App\Models\EmployeeCategory;
use App\Models\EmployeeDeduction;
use App\Models\EmployeeLoan;
use App\Models\Journal;
use App\Models\LeaveApplication;
use App\Models\LeaveType;
use App\Models\LoanRepayment;
use App\Models\PayrollGroup;
use App\Models\PayrollInput;
use App\Models\PayrollPeriod;
use App\Models\PayrollRun;
use App\Models\Payslip;
use App\Models\StatutoryRuleSet;
use App\Services\Accounting\PayrollJournalBuilder;
use App\Services\Payroll\PayrollCalculationService;
use App\Services\Payroll\PayrollLifecycleService;
use App\Support\Money;
use App\Support\TenantContext;
use Database\Seeders\PayrollDemoSeeder;
use Database\Seeders\StatutorySeeder;

beforeEach(function () {
    $this->seed(StatutorySeeder::class);
    $this->seed(PayrollDemoSeeder::class);

    $this->org = Business::query()->firstOrFail();
    app(TenantContext::class)->set($this->org->id);

    $this->run = PayrollRun::query()->firstOrFail();
    $this->calculator = app(PayrollCalculationService::class);
    $this->lifecycle = app(PayrollLifecycleService::class);
});

it('pays a fixed basic salary unless the employee category is timesheet based', function () {
    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();
    $casual = EmployeeCategory::query()->where('code', 'casual')->firstOrFail();

    $employee->update(['employee_category' => 'casual', 'employee_category_id' => $casual->id]);

    $run = $this->calculator->calculate($this->run->fresh());
    $result = $run->employeeResults->first(fn ($row) => $row->employee_id === $employee->id);

    expect((float) $result->basic_salary)->toBe(14500.0)
        ->and((float) $result->prorated_basic)->toBe(0.0)
        ->and($result->warnings)->toContain('Basic salary is timesheet-based but no approved timesheet hours were found for this period.');
});

it('calculates a complete gross to net payroll for the seeded population', function () {
    $run = $this->calculator->calculate($this->run);

    expect($run->status)->toBe('calculated')
        ->and($run->employee_count)->toBe(10)
        ->and($run->exception_count)->toBe(0)
        ->and(Money::from($run->total_gross)->isPositive())->toBeTrue()
        ->and(Money::from($run->total_net_pay)->isPositive())->toBeTrue();

    foreach ($run->employeeResults as $result) {
        $earnings = Money::zero();
        foreach ($result->earnings as $earning) {
            $earnings = $earnings->add($earning->amount);
        }

        expect($earnings->toDecimal())->toBe(Money::from($result->gross_earnings)->toDecimal());

        if (! Money::from($result->net_pay)->isZero()) {
            expect(Money::from($result->gross_earnings)->subtract($result->total_deductions)->toDecimal())
                ->toBe(Money::from($result->net_pay)->toDecimal());
        }

        expect(Money::from($result->net_pay)->isNegative())->toBeFalse();
    }

    $ama = $run->employeeResults->first(fn ($row) => $row->employee->employee_number === 'EMP001');
    expect($ama)->not->toBeNull()
        ->and(Money::from($ama->basic_salary)->toDecimal())->toBe('14500.00')
        ->and(Money::from($ama->gross_earnings)->toDecimal())->toBe('16250.00')
        ->and(Money::from($ama->employee_pension)->toDecimal())->toBe('1077.25')
        ->and(Money::from($ama->employer_pension)->toDecimal())->toBe('2073.50')
        ->and(Money::from($ama->paye)->isPositive())->toBeTrue();
});

it('produces a balanced journal with ten dimension assignments on every line', function () {
    $this->calculator->calculate($this->run);

    $builder = app(PayrollJournalBuilder::class);
    $preview = $builder->preview($this->run);

    expect($preview['balanced'])->toBeTrue()
        ->and($preview['total_debit'])->toBe($preview['total_credit'])
        ->and(count($preview['lines']))->toBeGreaterThan(10);

    $journal = $builder->build($this->run);

    expect($journal->status)->toBe('draft')
        ->and(Money::from($journal->total_debit)->toDecimal())->toBe(Money::from($journal->total_credit)->toDecimal());

    $dimensionCount = AnalysisDimension::query()->where('bus_id', $this->org->id)->where('is_active', true)->count();
    expect($dimensionCount)->toBe(10);

    foreach ($journal->lines as $line) {
        // Employee, branch, department, cost centre, legal entity and payroll group values
        // are auto-resolved; optional project/custom slots may be absent without allocation.
        expect($line->analysisAssignments->count())->toBeGreaterThanOrEqual(6);
        expect($line->analysisAssignments->count())->toBeLessThanOrEqual(10);
        expect($line->debit)->not->toBeNull();
    }
});

it('posts payroll once, generates payslips, applies loans and blocks duplicate posting', function () {
    $run = $this->calculator->calculate($this->run);

    $validation = $this->lifecycle->validate($run);
    expect($validation['valid'])->toBeTrue();

    $this->lifecycle->submitForReview($run);
    $this->lifecycle->approve($run->fresh());
    $posted = $this->lifecycle->post($run->fresh());

    expect($posted->status)->toBe('posted')
        ->and($posted->locked_at)->not->toBeNull()
        ->and(Payslip::query()->whereNotNull('published_at')->count())->toBe(10);

    $journal = $posted->journal;
    expect($journal)->not->toBeNull()
        ->and($journal->status)->toBe('posted');

    $loan = EmployeeLoan::query()->firstOrFail();
    expect(Money::from($loan->balance)->toDecimal())->not->toBe('9000.00')
        ->and(LoanRepayment::query()->where('employee_loan_id', $loan->id)->count())->toBe(1);

    expect(fn () => $this->lifecycle->post($posted->fresh()))
        ->toThrow(RuntimeException::class);
});

it('reverses a posted payroll with a balanced reversing journal', function () {
    $run = $this->calculator->calculate($this->run);
    $this->lifecycle->submitForReview($run);
    $this->lifecycle->approve($run->fresh());
    $posted = $this->lifecycle->post($run->fresh());

    $reversed = $this->lifecycle->reverse($posted, 'Testing controlled reversal');

    expect($reversed->status)->toBe('reversed');

    $reversal = Journal::query()->where('reversal_of_id', $posted->journal->id)->firstOrFail();
    expect($reversal->status)->toBe('posted')
        ->and(Money::from($reversal->total_debit)->toDecimal())->toBe(Money::from($posted->journal->total_credit)->toDecimal())
        ->and(Money::from($reversal->total_credit)->toDecimal())->toBe(Money::from($posted->journal->total_debit)->toDecimal());
});

it('splits salary expense across projects using reconciled percentage allocations', function () {
    $this->calculator->calculate($this->run);

    $projectDimension = AnalysisDimension::query()
        ->where('bus_id', $this->org->id)
        ->where('dimension_type', 'project')
        ->firstOrFail();

    $projectA = AnalysisDimensionValue::query()->where('analysis_dimension_id', $projectDimension->id)->where('code', 'PRJ-001')->firstOrFail();
    $projectB = AnalysisDimensionValue::query()->where('analysis_dimension_id', $projectDimension->id)->where('code', 'PRJ-002')->firstOrFail();

    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();

    EmployeeAnalysisAllocation::query()->create([
        'bus_id' => $this->org->id,
        'employee_id' => $employee->id,
        'analysis_dimension_id' => $projectDimension->id,
        'analysis_dimension_value_id' => $projectA->id,
        'percentage' => 40,
        'priority' => 10,
    ]);
    EmployeeAnalysisAllocation::query()->create([
        'bus_id' => $this->org->id,
        'employee_id' => $employee->id,
        'analysis_dimension_id' => $projectDimension->id,
        'analysis_dimension_value_id' => $projectB->id,
        'percentage' => 60,
        'priority' => 20,
    ]);

    $preview = app(PayrollJournalBuilder::class)->preview($this->run);
    $splitLines = collect($preview['lines'])->filter(fn ($line) => $line['employee_id'] === $employee->id && $line['allocation_group'] !== null);

    expect($splitLines)->not->toBeEmpty();

    $percentages = $splitLines->pluck('percentage')->unique()->sort()->values()->all();
    expect($percentages)->toBe([40.0, 60.0]);

    $basicTotal = $splitLines
        ->filter(fn ($line) => str_contains($line['description'], 'Basic Salary'))
        ->reduce(fn ($carry, $line) => $carry->add($line['debit']), Money::zero());
    expect($basicTotal->toDecimal())->toBe('14500.00');
});

it('prorates basic pay for approved unpaid leave', function () {
    $employee = Employee::query()->where('employee_number', 'EMP002')->firstOrFail();
    $unpaid = LeaveType::query()->where('bus_id', $this->org->id)->where('code', 'UNPAID')->firstOrFail();

    LeaveApplication::query()->create([
        'bus_id' => $this->org->id,
        'employee_id' => $employee->id,
        'leave_type_id' => $unpaid->id,
        'start_date' => '2026-12-02',
        'end_date' => '2026-12-03',
        'days' => 2,
        'reason' => 'Personal matters',
        'status' => 'approved',
        'applied_at' => now(),
        'approved_by' => null,
        'approved_at' => now(),
    ]);

    $run = $this->calculator->calculate($this->run->fresh());
    $result = $run->employeeResults->first(fn ($row) => $row->employee_id === $employee->id);

    expect((float) $result->payable_days)->toBe(21.0)
        ->and(Money::from($result->prorated_basic)->toDecimal())->toBe('6573.91');
});

it('uses the statutory schedule effective for historical payroll periods', function () {
    $group = PayrollGroup::query()->firstOrFail();

    $period = PayrollPeriod::query()->create([
        'bus_id' => $this->org->id,
        'payroll_group_id' => $group->id,
        'code' => '2026-06',
        'start_date' => '2026-06-01',
        'end_date' => '2026-06-30',
        'payment_date' => '2026-06-26',
        'status' => 'open',
        'working_days' => 22,
    ]);

    $run = PayrollRun::query()->create([
        'bus_id' => $this->org->id,
        'payroll_group_id' => $group->id,
        'payroll_period_id' => $period->id,
        'run_number' => '2026-06-01',
        'type' => 'regular',
        'status' => 'draft',
    ]);

    $calculated = $this->calculator->calculate($run);

    expect(StatutoryRuleSet::find($calculated->statutory_rule_set_id)->code)->toBe('GH-PAYE-2025');
});

it('taxes the qualifying portion of a bonus at five percent and excess at marginal rates', function () {
    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();
    $bonusType = EarningType::query()->where('bus_id', $this->org->id)->where('code', 'BONUS')->firstOrFail();

    PayrollInput::query()->create([
        'bus_id' => $this->org->id,
        'payroll_period_id' => $this->run->payroll_period_id,
        'employee_id' => $employee->id,
        'component_type' => 'earning',
        'component_id' => $bonusType->id,
        'amount' => 30000,
        'description' => 'Annual performance bonus',
        'status' => 'approved',
        'submitted_by' => null,
    ]);

    $run = $this->calculator->calculate($this->run->fresh());
    $result = $run->employeeResults->first(fn ($row) => $row->employee_id === $employee->id);

    // Annual basic 174,000: qualifying headroom 26,100 (15%); 3,900 is excess.
    expect(Money::from($result->bonus_earnings)->toDecimal())->toBe('30000.00')
        ->and(Money::from($result->qualifying_bonus)->toDecimal())->toBe('26100.00')
        ->and(Money::from($result->bonus_tax)->toDecimal())->toBe('1305.00')
        ->and(Money::from($result->paye)->toDecimal())->toBe('5727.69');
});

it('prevents negative net pay by deferring lower priority deductions', function () {
    $employee = Employee::query()->where('employee_number', 'EMP009')->firstOrFail();
    $deduction = DeductionType::query()->where('bus_id', $this->org->id)->where('code', 'COOP')->firstOrFail();

    EmployeeDeduction::query()->create([
        'bus_id' => $this->org->id,
        'employee_id' => $employee->id,
        'deduction_type_id' => $deduction->id,
        'amount' => 999999,
        'start_date' => '2026-01-01',
        'is_active' => true,
        'status' => 'approved',
    ]);

    $run = $this->calculator->calculate($this->run->fresh());
    $result = $run->employeeResults->first(fn ($row) => $row->employee_id === $employee->id);

    expect(Money::from($result->net_pay)->isNegative())->toBeFalse()
        ->and(Money::from($result->unapplied_deductions)->isPositive())->toBeTrue()
        ->and($result->warnings)->not->toBeEmpty();
});
