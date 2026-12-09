<?php

namespace App\Services\ImportExport;

use App\Models\AnalysisDimension;
use App\Models\Employee;
use App\Models\ExportJob;
use App\Models\JournalLine;
use App\Models\PayrollBudget;
use App\Models\PayrollRun;
use App\Support\Money;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;

class ExportService
{
    /**
     * @return array{headers: array<int, string>, rows: array<int, array<int, mixed>>, filename: string}
     */
    public function dataset(string $type, int $orgId, array $filters): array
    {
        return match ($type) {
            'payroll-register' => $this->payrollRegister($orgId, $filters),
            'paye-schedule' => $this->payeSchedule($orgId, $filters),
            'ssnit-schedule' => $this->ssnitSchedule($orgId, $filters),
            'employee-register' => $this->employeeRegister($orgId, $filters),
            'journal-lines' => $this->journalLines($orgId, $filters),
            'trial-balance' => $this->trialBalance($orgId, $filters),
            'dimension-analysis' => $this->dimensionAnalysis($orgId, $filters),
            'loan-balances' => $this->loanBalances($orgId),
            'budget-variance' => $this->budgetVariance($orgId, $filters),
            default => throw new \RuntimeException("Unsupported export type [{$type}]."),
        };
    }

    public function generate(ExportJob $job): ExportJob
    {
        $data = $this->dataset($job->type, $job->organization_id, $job->filters ?? []);
        $directory = 'exports/'.$job->organization_id;
        $filename = $data['filename'].'-'.now()->format('YmdHis').'.'.$job->format;
        $path = $directory.'/'.$filename;

        if ($job->format === 'csv') {
            $handle = fopen('php://temp', 'r+');
            fputcsv($handle, $data['headers']);
            foreach ($data['rows'] as $row) {
                fputcsv($handle, $row);
            }
            rewind($handle);
            Storage::disk('local')->put($path, stream_get_contents($handle));
            fclose($handle);
        } elseif ($job->format === 'json') {
            Storage::disk('local')->put($path, json_encode([
                'exported_at' => now()->toIso8601String(),
                'type' => $job->type,
                'headers' => $data['headers'],
                'rows' => $data['rows'],
            ], JSON_PRETTY_PRINT));
        } else {
            $spreadsheet = new Spreadsheet;
            $sheet = $spreadsheet->getActiveSheet();
            $sheet->fromArray($data['headers'], null, 'A1');
            $sheet->fromArray($data['rows'], null, 'A2');
            foreach (range('A', $sheet->getHighestColumn()) as $column) {
                $sheet->getColumnDimension($column)->setAutoSize(true);
            }
            $sheet->getStyle('A1:'.$sheet->getHighestColumn().'1')->getFont()->setBold(true);
            Storage::disk('local')->makeDirectory($directory);
            (new Xlsx($spreadsheet))->save(Storage::disk('local')->path($path));
        }

        $job->forceFill([
            'status' => 'completed',
            'file_path' => $path,
            'row_count' => count($data['rows']),
            'completed_at' => now(),
        ])->save();

        return $job;
    }

    private function payrollRegister(int $orgId, array $filters): array
    {
        $run = $this->run($orgId, $filters);

        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->leftJoin('departments', 'departments.id', '=', 'employees.department_id')
            ->leftJoin('branches', 'branches.id', '=', 'employees.branch_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select(['employees.employee_number', 'employees.first_name', 'employees.last_name', 'departments.name as department', 'branches.name as branch', 'payroll_run_employees.basic_salary', 'payroll_run_employees.gross_earnings', 'payroll_run_employees.paye', 'payroll_run_employees.employee_pension', 'payroll_run_employees.total_deductions', 'payroll_run_employees.net_pay', 'payroll_run_employees.employer_cost'])
            ->orderBy('employees.employee_number')
            ->get();

        return [
            'headers' => ['Employee Number', 'First Name', 'Last Name', 'Department', 'Branch', 'Basic', 'Gross', 'PAYE', 'Employee Pension', 'Total Deductions', 'Net Pay', 'Employer Cost'],
            'rows' => $rows->map(fn ($r) => array_values((array) $r))->all(),
            'filename' => 'payroll-register-'.$run->run_number,
        ];
    }

    private function payeSchedule(int $orgId, array $filters): array
    {
        $run = $this->run($orgId, $filters);
        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select(['employees.employee_number', 'employees.tin', 'employees.first_name', 'employees.last_name', 'payroll_run_employees.taxable_earnings', 'payroll_run_employees.employee_pension', 'payroll_run_employees.paye', 'payroll_run_employees.ytd_paye'])
            ->orderBy('employees.employee_number')->get();

        return [
            'headers' => ['Employee Number', 'TIN', 'First Name', 'Last Name', 'Taxable Earnings', 'Pension', 'PAYE', 'YTD PAYE'],
            'rows' => $rows->map(fn ($r) => array_values((array) $r))->all(),
            'filename' => 'gra-paye-schedule-'.$run->period?->code,
        ];
    }

    private function ssnitSchedule(int $orgId, array $filters): array
    {
        $run = $this->run($orgId, $filters);
        $rows = DB::table('payroll_run_employees')
            ->join('employees', 'employees.id', '=', 'payroll_run_employees.employee_id')
            ->where('payroll_run_employees.payroll_run_id', $run->id)
            ->select(['employees.ssnit_number', 'employees.employee_number', 'employees.first_name', 'employees.last_name', 'payroll_run_employees.pensionable_earnings', 'payroll_run_employees.tier1_employee', 'payroll_run_employees.tier2_employee', 'payroll_run_employees.tier3_employee', 'payroll_run_employees.tier1_employer'])
            ->orderBy('employees.employee_number')->get();

        return [
            'headers' => ['SSNIT Number', 'Employee Number', 'First Name', 'Last Name', 'Pensionable Earnings', 'Tier 1 Employee', 'Tier 2 Employee', 'Tier 3 Employee', 'Tier 1 Employer'],
            'rows' => $rows->map(fn ($r) => array_values((array) $r))->all(),
            'filename' => 'ssnit-schedule-'.$run->period?->code,
        ];
    }

    private function employeeRegister(int $orgId, array $filters): array
    {
        $rows = Employee::query()->with(['department', 'branch', 'salaryGrade', 'jobGrade', 'position', 'payrollGroup'])
            ->when($filters['employment_status'] ?? null, fn ($q, $status) => $q->where('employment_status', $status))
            ->orderBy('employee_number')->get();

        return [
            'headers' => ['Employee Number', 'First Name', 'Middle Name', 'Last Name', 'Gender', 'Employment Date', 'Status', 'Type', 'Job Title', 'Position', 'Grade', 'Department', 'Branch', 'Payroll Group', 'TIN', 'SSNIT Number', 'Phone', 'Email'],
            'rows' => $rows->map(fn ($e) => [
                $e->employee_number, $e->first_name, $e->middle_name, $e->last_name, $e->gender,
                $e->employment_date?->toDateString(), $e->employment_status, $e->employment_type,
                $e->job_title, $e->position?->title, $e->salaryGrade?->name ?? $e->jobGrade?->name, $e->department?->name,
                $e->branch?->name, $e->payrollGroup?->name, $e->tin, $e->ssnit_number, $e->phone, $e->email,
            ])->all(),
            'filename' => 'employee-register',
        ];
    }

    private function journalLines(int $orgId, array $filters): array
    {
        $query = JournalLine::query()
            ->join('journals', 'journals.id', '=', 'journal_lines.journal_id')
            ->join('accounts', 'accounts.id', '=', 'journal_lines.account_id')
            ->where('journals.organization_id', $orgId)
            ->where('journals.status', 'posted');

        if (! empty($filters['journal_id'])) {
            $query->where('journals.id', $filters['journal_id']);
        }
        if (! empty($filters['from'])) {
            $query->whereDate('journals.journal_date', '>=', $filters['from']);
        }
        if (! empty($filters['to'])) {
            $query->whereDate('journals.journal_date', '<=', $filters['to']);
        }

        $rows = $query->select(['journals.journal_number', 'journals.journal_date', 'accounts.code', 'accounts.name', 'journal_lines.debit', 'journal_lines.credit', 'journal_lines.description'])
            ->orderBy('journals.journal_date')->orderBy('journal_lines.id')->get();

        return [
            'headers' => ['Journal Number', 'Date', 'Account Code', 'Account Name', 'Debit', 'Credit', 'Description'],
            'rows' => $rows->map(fn ($r) => array_values((array) $r))->all(),
            'filename' => 'payroll-journal-lines',
        ];
    }

    private function trialBalance(int $orgId, array $filters): array
    {
        $rows = DB::table('journal_lines')
            ->join('journals', 'journals.id', '=', 'journal_lines.journal_id')
            ->join('accounts', 'accounts.id', '=', 'journal_lines.account_id')
            ->where('journals.organization_id', $orgId)
            ->where('journals.status', 'posted')
            ->when($filters['accounting_period_id'] ?? null, fn ($q, $period) => $q->where('journals.accounting_period_id', $period))
            ->groupBy('accounts.code', 'accounts.name', 'accounts.type')
            ->selectRaw('accounts.code, accounts.name, accounts.type, SUM(journal_lines.debit) as debit, SUM(journal_lines.credit) as credit')
            ->orderBy('accounts.code')->get();

        return [
            'headers' => ['Account Code', 'Account Name', 'Type', 'Debit', 'Credit'],
            'rows' => $rows->map(fn ($r) => [(string) $r->code, $r->name, $r->type, $r->debit, $r->credit])->all(),
            'filename' => 'payroll-trial-balance',
        ];
    }

    private function dimensionAnalysis(int $orgId, array $filters): array
    {
        $dimension = AnalysisDimension::query()->where('organization_id', $orgId)->findOrFail($filters['analysis_dimension_id'] ?? 0);

        $rows = DB::table('analysis_assignments')
            ->join('analysis_dimension_values', 'analysis_dimension_values.id', '=', 'analysis_assignments.analysis_dimension_value_id')
            ->join('journal_lines', 'journal_lines.id', '=', 'analysis_assignments.journal_line_id')
            ->join('journals', 'journals.id', '=', 'journal_lines.journal_id')
            ->join('accounts', 'accounts.id', '=', 'journal_lines.account_id')
            ->where('analysis_assignments.analysis_dimension_id', $dimension->id)
            ->where('journals.organization_id', $orgId)
            ->where('journals.status', 'posted')
            ->where('accounts.type', 'expense')
            ->groupBy('analysis_dimension_values.code', 'analysis_dimension_values.name')
            ->selectRaw('analysis_dimension_values.code, analysis_dimension_values.name, SUM(journal_lines.debit - journal_lines.credit) as amount')
            ->orderByDesc('amount')->get();

        return [
            'headers' => ['Analysis Slot', 'Dimension', 'Code', 'Value', 'Amount (GHS)'],
            'rows' => $rows->map(fn ($r) => [$dimension->slot_number, $dimension->name, $r->code, $r->name, $r->amount])->all(),
            'filename' => 'analysis-'.$dimension->code,
        ];
    }

    private function loanBalances(int $orgId): array
    {
        $rows = DB::table('employee_loans')
            ->join('employees', 'employees.id', '=', 'employee_loans.employee_id')
            ->where('employee_loans.organization_id', $orgId)
            ->whereIn('employee_loans.status', ['active', 'approved'])
            ->select(['employees.employee_number', 'employees.first_name', 'employees.last_name', 'employee_loans.loan_number', 'employee_loans.principal', 'employee_loans.balance', 'employee_loans.installment_amount'])
            ->get();

        return [
            'headers' => ['Employee Number', 'First Name', 'Last Name', 'Loan Number', 'Principal', 'Balance', 'Installment'],
            'rows' => $rows->map(fn ($r) => array_values((array) $r))->all(),
            'filename' => 'employee-loan-balances',
        ];
    }

    private function budgetVariance(int $orgId, array $filters): array
    {
        $budget = PayrollBudget::query()->where('organization_id', $orgId)->with('lines')->findOrFail($filters['payroll_budget_id'] ?? 0);
        $budgeted = Money::from($budget->lines->sum('amount'));
        $actual = Money::from(DB::table('payroll_runs')->where('organization_id', $orgId)->whereYear('created_at', $budget->year)->whereIn('status', ['posted', 'paid'])->sum('total_employer_cost'));

        return [
            'headers' => ['Year', 'Budget', 'Budgeted', 'Actual', 'Variance'],
            'rows' => [[$budget->year, $budget->name, $budgeted->toDecimal(), $actual->toDecimal(), $budgeted->subtract($actual)->toDecimal()]],
            'filename' => 'budget-variance-'.$budget->year,
        ];
    }

    private function run(int $orgId, array $filters): PayrollRun
    {
        $query = PayrollRun::query()->where('organization_id', $orgId);

        if (! empty($filters['payroll_run_id'])) {
            return $query->findOrFail($filters['payroll_run_id']);
        }

        $run = $query->orderByDesc('id')->first();

        if (! $run) {
            throw new \RuntimeException('No payroll run exists for this organization. Calculate a payroll run before exporting.');
        }

        return $run;
    }
}
