<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\Employee;
use App\Models\JobGrade;
use App\Models\PayrollBudget;
use App\Models\PayrollBudgetLine;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class BudgetController extends ApiController
{
    public function index(Request $request): JsonResponse
    {
        $query = PayrollBudget::query()->with('lines');
        if ($request->filled('year')) {
            $query->where('year', $request->integer('year'));
        }

        return $this->ok($query->orderByDesc('year')->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'year' => ['required', 'integer', 'min:2000', 'max:2100'],
            'name' => ['required', 'string', 'max:160'],
            'scenario' => ['nullable', 'array'],
            'lines' => ['required', 'array', 'min:1'],
            'lines.*.department_id' => ['nullable', 'integer', 'exists:departments,id'],
            'lines.*.branch_id' => ['nullable', 'integer', 'exists:branches,id'],
            'lines.*.cost_centre_id' => ['nullable', 'integer', 'exists:cost_centres,id'],
            'lines.*.project_id' => ['nullable', 'integer', 'exists:projects,id'],
            'lines.*.earning_type_id' => ['nullable', 'integer', 'exists:earning_types,id'],
            'lines.*.month' => ['required', 'integer', 'between:1,12'],
            'lines.*.headcount' => ['nullable', 'integer', 'min:0'],
            'lines.*.amount' => ['required', 'numeric', 'min:0'],
            'approve' => ['sometimes', 'boolean'],
        ]);

        $budget = DB::transaction(function () use ($data, $request) {
            $total = collect($data['lines'])->sum('amount');
            $budget = PayrollBudget::query()->create([
                'organization_id' => app(\App\Support\TenantContext::class)->requireId(),
                'year' => $data['year'],
                'name' => $data['name'],
                'status' => ! empty($data['approve']) ? 'approved' : 'draft',
                'total_amount' => number_format($total, 2, '.', ''),
                'scenario' => $data['scenario'] ?? null,
                'created_by' => $request->user()->id,
                'approved_by' => ! empty($data['approve']) ? $request->user()->id : null,
                'approved_at' => ! empty($data['approve']) ? now() : null,
            ]);

            foreach ($data['lines'] as $line) {
                $budget->lines()->create($line);
            }

            return $budget;
        });

        return $this->created($budget->load('lines'), 'Payroll budget created.');
    }

    public function show(PayrollBudget $budget): JsonResponse
    {
        return $this->ok($budget->load(['lines' => fn ($q) => $q->orderBy('month')]));
    }

    public function approve(PayrollBudget $budget): JsonResponse
    {
        $budget->forceFill(['status' => 'approved', 'approved_by' => auth()->id(), 'approved_at' => now()])->save();

        return $this->ok($budget->fresh('lines'), 'Budget approved.');
    }

    public function scenario(Request $request): JsonResponse
    {
        $data = $request->validate([
            'percentage_increment' => ['required', 'numeric', 'between:-100,100'],
            'job_grade_id' => ['nullable', 'integer', 'exists:job_grades,id'],
            'employer_cost_uplift_percent' => ['sometimes', 'numeric', 'between:0,100'],
        ]);

        $query = Employee::query()->whereIn('employment_status', ['active', 'confirmed', 'probation', 'on_leave']);
        if (! empty($data['job_grade_id'])) {
            $query->where('job_grade_id', $data['job_grade_id']);
        }

        $employees = $query->with('salaryHistory')->get();
        $monthlyBasic = Money::zero();
        foreach ($employees as $employee) {
            $monthlyBasic = $monthlyBasic->add($employee->activeSalary()?->basic_salary ?? 0);
        }

        $uplift = (float) $data['percentage_increment'] / 100;
        $newMonthlyBasic = Money::from(number_format($monthlyBasic->toFloat() * (1 + $uplift), 2, '.', ''));
        $employerUplift = (float) ($data['employer_cost_uplift_percent'] ?? 18.5) / 100;
        $currentAnnualCost = $monthlyBasic->multiply(12)->multiply(1 + $employerUplift);
        $projectedAnnualCost = $newMonthlyBasic->multiply(12)->multiply(1 + $employerUplift);

        return $this->ok([
            'employees' => $employees->count(),
            'monthly_basic_current' => $monthlyBasic->toDecimal(),
            'monthly_basic_projected' => $newMonthlyBasic->toDecimal(),
            'annual_cost_current' => $currentAnnualCost->toDecimal(),
            'annual_cost_projected' => $projectedAnnualCost->toDecimal(),
            'annual_impact' => $projectedAnnualCost->subtract($currentAnnualCost)->toDecimal(),
            'assumptions' => ['employer_cost_uplift_percent' => $data['employer_cost_uplift_percent'] ?? 18.5],
        ]);
    }

    public function compare(Request $request): JsonResponse
    {
        $data = $request->validate(['payroll_budget_id' => ['required', 'integer', 'exists:payroll_budgets,id']]);
        $budget = PayrollBudget::query()->with('lines')->findOrFail($data['payroll_budget_id']);

        $actual = DB::table('payroll_runs')
            ->where('organization_id', $budget->organization_id)
            ->whereYear('created_at', $budget->year)
            ->whereIn('status', ['posted', 'paid'])
            ->sum('total_employer_cost');

        $budgeted = Money::from($budget->lines->sum('amount'));
        $actualMoney = Money::from($actual);

        return $this->ok([
            'budgeted' => $budgeted->toDecimal(),
            'actual' => $actualMoney->toDecimal(),
            'variance' => $budgeted->subtract($actualMoney)->toDecimal(),
        ]);
    }
}
