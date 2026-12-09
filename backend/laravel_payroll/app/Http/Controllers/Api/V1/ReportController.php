<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\AnalysisDimension;
use App\Models\Employee;
use App\Models\JournalLine;
use App\Models\PayrollBudget;
use App\Models\PayrollRun;
use App\Models\PayrollRunEmployee;
use App\Support\Money;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReportController extends ApiController
{
    public function payrollRegister(Request $request): JsonResponse
    {
        $run = $this->run($request);
        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->leftJoin('departments', 'departments.id', '=', 'employees.department_id')
            ->leftJoin('branches', 'branches.id', '=', 'employees.branch_id')
            ->leftJoin('job_grades', 'job_grades.id', '=', 'employees.job_grade_id')
            ->leftJoin('salary_grades', 'salary_grades.id', '=', 'employees.salary_grade_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select([
                'employees.employee_number', 'employees.first_name', 'employees.last_name',
                'departments.name as department', 'branches.name as branch',
                DB::raw('COALESCE(salary_grades.name, job_grades.name) as grade'),
                'payroll_run_employees.basic_salary', 'payroll_run_employees.gross_earnings',
                'payroll_run_employees.taxable_earnings', 'payroll_run_employees.employee_pension',
                'payroll_run_employees.employer_pension', 'payroll_run_employees.paye',
                'payroll_run_employees.total_deductions', 'payroll_run_employees.net_pay',
                'payroll_run_employees.employer_cost',
            ])
            ->orderBy('employees.employee_number')
            ->get();

        return $this->ok([
            'run' => $run->only(['id', 'run_number', 'status', 'employee_count', 'total_gross', 'total_paye', 'total_net_pay']),
            'period' => $run->period?->only(['code', 'start_date', 'end_date']),
            'rows' => $rows,
            'totals' => [
                'gross' => $run->total_gross,
                'paye' => $run->total_paye,
                'employee_pension' => $run->total_employee_pension,
                'employer_pension' => $run->total_employer_pension,
                'deductions' => $run->total_deductions,
                'net' => $run->total_net_pay,
                'employer_cost' => $run->total_employer_cost,
            ],
        ]);
    }

    public function payrollSummary(Request $request): JsonResponse
    {
        $run = $this->run($request);

        $byDepartment = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->leftJoin('departments', 'departments.id', '=', 'employees.department_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->groupBy('departments.id', 'departments.name')
            ->selectRaw("COALESCE(departments.name, 'Unassigned') as department")
            ->selectRaw('COUNT(*) as headcount')
            ->selectRaw('SUM(payroll_run_employees.gross_earnings) as gross')
            ->selectRaw('SUM(payroll_run_employees.paye) as paye')
            ->selectRaw('SUM(payroll_run_employees.employee_pension) as pension')
            ->selectRaw('SUM(payroll_run_employees.net_pay) as net')
            ->selectRaw('SUM(payroll_run_employees.employer_cost) as employer_cost')
            ->get();

        $byEarning = DB::table('payroll_earnings')
            ->join('payroll_run_employees', 'payroll_run_employees.id', '=', 'payroll_earnings.payroll_run_employee_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->groupBy('payroll_earnings.code', 'payroll_earnings.name')
            ->selectRaw('payroll_earnings.code, payroll_earnings.name, SUM(payroll_earnings.amount) as amount, COUNT(*) as occurrences')
            ->orderByDesc('amount')
            ->get();

        return $this->ok(['run' => $run->only(['id', 'run_number', 'status']), 'by_department' => $byDepartment, 'by_earning' => $byEarning]);
    }

    public function payeSchedule(Request $request): JsonResponse
    {
        $run = $this->run($request);

        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select([
                'employees.employee_number', 'employees.tin', 'employees.ssnit_number',
                'employees.first_name', 'employees.last_name', 'employees.tax_residency',
                'payroll_run_employees.taxable_earnings', 'payroll_run_employees.employee_pension',
                'payroll_run_employees.paye', 'payroll_run_employees.ytd_paye',
            ])
            ->orderBy('employees.employee_number')
            ->get();

        return $this->ok([
            'period' => $run->period?->code,
            'employer' => $run->payrollGroup?->legal_entity_id,
            'rows' => $rows,
            'totals' => ['paye' => $run->total_paye, 'ytd_paye' => Money::from($rows->sum('ytd_paye'))->toDecimal()],
            'filing_note' => 'GRA monthly PAYE return. File by the 15th of the following month. Amounts are in GHS.',
        ]);
    }

    public function ssnitSchedule(Request $request): JsonResponse
    {
        $run = $this->run($request);

        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select([
                'employees.employee_number', 'employees.ssnit_number', 'employees.first_name', 'employees.last_name',
                'payroll_run_employees.pensionable_earnings', 'payroll_run_employees.tier1_employee',
                'payroll_run_employees.tier2_employee', 'payroll_run_employees.tier3_employee',
                'payroll_run_employees.tier1_employer', 'payroll_run_employees.employee_pension',
                'payroll_run_employees.employer_pension',
            ])
            ->orderBy('employees.employee_number')
            ->get();

        return $this->ok([
            'period' => $run->period?->code,
            'rows' => $rows,
            'totals' => [
                'tier1_employee' => Money::from($rows->sum('tier1_employee'))->toDecimal(),
                'tier2_employee' => Money::from($rows->sum('tier2_employee'))->toDecimal(),
                'tier3_employee' => Money::from($rows->sum('tier3_employee'))->toDecimal(),
                'tier1_employer' => Money::from($rows->sum('tier1_employer'))->toDecimal(),
                'employee_total' => $run->total_employee_pension,
                'employer_total' => $run->total_employer_pension,
            ],
        ]);
    }

    public function costByDimension(Request $request): JsonResponse
    {
        $data = $request->validate([
            'analysis_dimension_id' => ['required', 'integer', 'exists:analysis_dimensions,id'],
            'accounting_period_id' => ['nullable', 'integer'],
            'from' => ['nullable', 'date'],
            'to' => ['nullable', 'date'],
        ]);

        $dimension = AnalysisDimension::query()->findOrFail($data['analysis_dimension_id']);

        $query = DB::table('analysis_assignments')
            ->join('analysis_dimension_values', 'analysis_dimension_values.id', '=', 'analysis_assignments.analysis_dimension_value_id')
            ->join('journal_lines', 'journal_lines.id', '=', 'analysis_assignments.journal_line_id')
            ->join('journals', 'journals.id', '=', 'journal_lines.journal_id')
            ->join('accounts', 'accounts.id', '=', 'journal_lines.account_id')
            ->where('analysis_assignments.analysis_dimension_id', $dimension->id)
            ->where('journals.organization_id', app(TenantContext::class)->requireId())
            ->where('journals.status', 'posted')
            ->where('accounts.type', 'expense');

        if (! empty($data['accounting_period_id'])) {
            $query->where('journals.accounting_period_id', $data['accounting_period_id']);
        }
        if (! empty($data['from'])) {
            $query->whereDate('journals.journal_date', '>=', $data['from']);
        }
        if (! empty($data['to'])) {
            $query->whereDate('journals.journal_date', '<=', $data['to']);
        }

        $rows = $query
            ->groupBy('analysis_dimension_values.id', 'analysis_dimension_values.code', 'analysis_dimension_values.name')
            ->selectRaw('analysis_dimension_values.id, analysis_dimension_values.code, analysis_dimension_values.name')
            ->selectRaw('SUM(journal_lines.debit - journal_lines.credit) as amount')
            ->orderByDesc('amount')
            ->get();

        return $this->ok([
            'dimension' => $dimension->only(['id', 'slot_number', 'code', 'name', 'dimension_type']),
            'rows' => $rows,
            'total' => Money::from($rows->sum('amount'))->toDecimal(),
        ]);
    }

    public function headcount(Request $request): JsonResponse
    {
        $query = Employee::query();

        $byDepartment = (clone $query)
            ->leftJoin('departments', 'departments.id', '=', 'employees.department_id')
            ->groupBy('departments.id', 'departments.name')
            ->selectRaw("COALESCE(departments.name, 'Unassigned') as department, COUNT(*) as headcount")
            ->get();

        $byStatus = (clone $query)->groupBy('employment_status')->selectRaw('employment_status, COUNT(*) as headcount')->get();
        $byType = (clone $query)->groupBy('employment_type')->selectRaw('employment_type, COUNT(*) as headcount')->get();

        return $this->ok([
            'total' => Employee::query()->whereIn('employment_status', ['active', 'confirmed', 'probation', 'on_leave'])->count(),
            'by_department' => $byDepartment,
            'by_status' => $byStatus,
            'by_type' => $byType,
        ]);
    }

    public function turnover(Request $request): JsonResponse
    {
        $data = $request->validate(['year' => ['nullable', 'integer']]);
        $year = $data['year'] ?? now()->year;

        $joiners = Employee::query()->whereYear('employment_date', $year)->count();
        $leavers = Employee::query()->whereYear('exit_date', $year)->count();
        $average = max(1, Employee::query()->count());

        return $this->ok([
            'year' => $year,
            'joiners' => $joiners,
            'leavers' => $leavers,
            'turnover_rate' => round($leavers / $average * 100, 2),
            'list' => Employee::query()->whereYear('exit_date', $year)->get(['id', 'employee_number', 'first_name', 'last_name', 'exit_date', 'exit_reason']),
        ]);
    }

    public function leaveBalances(Request $request): JsonResponse
    {
        $rows = DB::table('employee_leave_balances')
            ->join('employees', 'employees.id', '=', 'employee_leave_balances.employee_id')
            ->join('leave_types', 'leave_types.id', '=', 'employee_leave_balances.leave_type_id')
            ->where('employee_leave_balances.organization_id', app(TenantContext::class)->requireId())
            ->when($request->filled('year'), fn ($q) => $q->where('employee_leave_balances.year', $request->integer('year')))
            ->select(['employees.employee_number', 'employees.first_name', 'employees.last_name', 'leave_types.name as leave_type', 'employee_leave_balances.year', 'employee_leave_balances.entitled_days', 'employee_leave_balances.used_days', 'employee_leave_balances.balance_days'])
            ->orderBy('employees.employee_number')
            ->get();

        $liability = DB::table('employee_leave_balances')
            ->where('organization_id', app(TenantContext::class)->requireId())
            ->sum('balance_days');

        return $this->ok(['rows' => $rows, 'total_unused_days' => $liability]);
    }

    public function overtime(Request $request): JsonResponse
    {
        $rows = DB::table('overtime_records')
            ->join('employees', 'employees.id', '=', 'overtime_records.employee_id')
            ->where('overtime_records.organization_id', app(TenantContext::class)->requireId())
            ->where('overtime_records.status', 'approved')
            ->when($request->filled('from'), fn ($q) => $q->whereDate('overtime_records.overtime_date', '>=', $request->date('from')))
            ->when($request->filled('to'), fn ($q) => $q->whereDate('overtime_records.overtime_date', '<=', $request->date('to')))
            ->groupBy('employees.id', 'employees.employee_number', 'employees.first_name', 'employees.last_name')
            ->selectRaw('employees.id, employees.employee_number, employees.first_name, employees.last_name, SUM(overtime_records.hours) as hours, SUM(overtime_records.amount) as amount')
            ->orderByDesc('hours')
            ->get();

        return $this->ok(['rows' => $rows, 'total_hours' => $rows->sum('hours'), 'total_amount' => Money::from($rows->sum('amount'))->toDecimal()]);
    }

    public function loanBalances(): JsonResponse
    {
        $rows = DB::table('employee_loans')
            ->join('employees', 'employees.id', '=', 'employee_loans.employee_id')
            ->where('employee_loans.organization_id', app(TenantContext::class)->requireId())
            ->whereIn('employee_loans.status', ['active', 'approved'])
            ->select(['employees.employee_number', 'employees.first_name', 'employees.last_name', 'employee_loans.loan_number', 'employee_loans.principal', 'employee_loans.balance', 'employee_loans.status'])
            ->get();

        return $this->ok(['rows' => $rows, 'total_balance' => Money::from($rows->sum('balance'))->toDecimal()]);
    }

    public function budgetVariance(Request $request): JsonResponse
    {
        $data = $request->validate(['payroll_budget_id' => ['required', 'integer', 'exists:payroll_budgets,id']]);
        $budget = PayrollBudget::query()->with('lines')->findOrFail($data['payroll_budget_id']);

        $actual = DB::table('payroll_runs')
            ->where('organization_id', $budget->organization_id)
            ->whereIn('status', ['posted', 'paid', 'approved'])
            ->when($request->filled('year'), fn ($q) => $q->whereYear('created_at', $budget->year))
            ->sum('total_employer_cost');

        $budgeted = Money::from($budget->lines->sum('amount'));

        return $this->ok([
            'budget' => $budget->only(['id', 'name', 'year', 'total_amount']),
            'budgeted' => $budgeted->toDecimal(),
            'actual' => Money::from($actual)->toDecimal(),
            'variance' => $budgeted->subtract($actual)->toDecimal(),
            'variance_percent' => $budgeted->isPositive() ? round(($budgeted->toFloat() - (float) $actual) / $budgeted->toFloat() * 100, 2) : null,
            'lines' => $budget->lines,
        ]);
    }

    public function payrollHistory(Request $request): JsonResponse
    {
        $runs = PayrollRun::query()->with(['period', 'payrollGroup'])
            ->when($request->filled('payroll_group_id'), fn ($q) => $q->where('payroll_group_id', $request->integer('payroll_group_id')))
            ->orderByDesc('id')->limit(50)->get();

        return $this->ok($runs);
    }

    public function exceptions(Request $request): JsonResponse
    {
        $run = $this->run($request);
        $rows = PayrollRunEmployee::query()->with('employee')
            ->where('payroll_run_id', $run->id)
            ->where(fn ($q) => $q->whereNotNull('warnings')->orWhere('unapplied_deductions', '>', 0))
            ->get();

        return $this->ok(['run_id' => $run->id, 'exceptions' => $run->exceptions, 'warnings' => $rows]);
    }

    public function drilldown(Request $request): JsonResponse
    {
        $query = JournalLine::query()->with([
            'journal', 'account', 'employee',
            'analysisAssignments.dimension', 'analysisAssignments.value',
        ])->whereHas('journal', fn ($q) => $q->where('status', 'posted'));

        if ($request->filled('journal_id')) {
            $query->where('journal_id', $request->integer('journal_id'));
        }
        if ($request->filled('account_id')) {
            $query->where('account_id', $request->integer('account_id'));
        }
        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->integer('employee_id'));
        }

        return $this->ok($query->orderByDesc('id')->paginate(100));
    }

    private function run(Request $request): PayrollRun
    {
        $request->validate(['payroll_run_id' => ['required', 'integer', 'exists:payroll_runs,id']]);

        return PayrollRun::query()->with(['period', 'payrollGroup'])->findOrFail($request->integer('payroll_run_id'));
    }
}
