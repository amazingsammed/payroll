<?php

namespace App\Services\ImportExport;

use App\Models\Account;
use App\Models\AnalysisAssignment;
use App\Models\AnalysisDimension;
use App\Models\AnalysisDimensionValue;
use App\Models\AttendanceRecord;
use App\Models\Branch;
use App\Models\CostCentre;
use App\Models\DeductionType;
use App\Models\Department;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeDeduction;
use App\Models\EmployeeEarning;
use App\Models\EmployeeLeaveBalance;
use App\Models\EmployeeLoan;
use App\Models\EmployeeSalaryHistory;
use App\Models\ImportBatch;
use App\Models\ImportError;
use App\Models\JobGrade;
use App\Models\Journal;
use App\Models\JournalLine;
use App\Models\LeaveType;
use App\Models\PayrollGroup;
use App\Models\PayrollInput;
use App\Models\PayrollPeriod;
use App\Models\Project;
use App\Models\Timesheet;
use App\Support\Money;
use App\Support\TenantContext;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use PhpOffice\PhpSpreadsheet\IOFactory;
use Throwable;

class ImportService
{
    public const TYPES = [
        'employees' => ['employee_number', 'first_name', 'middle_name', 'last_name', 'gender', 'date_of_birth', 'phone', 'email', 'employment_date', 'employment_type', 'employee_category', 'department_code', 'branch_code', 'job_grade_code', 'payroll_group_code', 'job_title', 'tin', 'ssnit_number', 'bank_name', 'bank_branch', 'bank_account_name', 'bank_account_number', 'basic_salary', 'effective_from'],
        'employee-bank-details' => ['employee_number', 'bank_name', 'bank_branch', 'bank_account_name', 'bank_account_number', 'payment_method'],
        'salary-structures' => ['employee_number', 'basic_salary', 'effective_from', 'job_grade_code', 'step_number', 'reason'],
        'timesheets' => ['employee_number', 'work_date', 'normal_hours', 'overtime_hours', 'weekend_hours', 'holiday_hours', 'project_code', 'cost_centre_code', 'department_code', 'activity', 'start_time', 'end_time', 'break_minutes'],
        'attendance' => ['employee_number', 'attendance_date', 'clock_in', 'clock_out', 'status', 'break_minutes', 'work_mode'],
        'leave-balances' => ['employee_number', 'leave_type_code', 'year', 'entitled_days', 'used_days', 'carried_forward_days'],
        'payroll-inputs' => ['employee_number', 'payroll_period_code', 'component_type', 'component_code', 'amount', 'quantity', 'description'],
        'loans' => ['employee_number', 'loan_number', 'type', 'principal', 'interest_rate', 'term_months', 'start_date', 'purpose'],
        'journal-entries' => ['reference', 'journal_date', 'description', 'account_code', 'debit', 'credit', 'line_description', 'analysis_01', 'analysis_02', 'analysis_03', 'analysis_04', 'analysis_05', 'analysis_06', 'analysis_07', 'analysis_08', 'analysis_09', 'analysis_10'],
    ];

    /** @var array<string, mixed> */
    private array $lookups = [];

    public function readRows(string $path): array
    {
        $fullPath = Storage::disk('local')->path($path);
        $extension = strtolower(pathinfo($path, PATHINFO_EXTENSION));

        if ($extension === 'json') {
            $decoded = json_decode(file_get_contents($fullPath), true);
            if (! is_array($decoded)) {
                throw new \RuntimeException('The JSON import file must contain an array of records.');
            }

            return array_values($decoded);
        }

        if (in_array($extension, ['xlsx', 'xls'], true)) {
            $sheet = IOFactory::load($fullPath)->getActiveSheet();
            $rows = $sheet->toArray(null, true, true, false);

            return $this->associate($rows);
        }

        $handle = fopen($fullPath, 'r');
        if (! $handle) {
            throw new \RuntimeException('The import file could not be opened.');
        }

        $header = null;
        $rows = [];
        while (($line = fgetcsv($handle)) !== false) {
            if ($header === null) {
                $header = array_map(fn ($value) => trim((string) $value), $line);
                $header[0] = preg_replace('/^\xEF\xBB\xBF/', '', $header[0]);
                continue;
            }
            if (count($line) === 1 && trim((string) $line[0]) === '') {
                continue;
            }
            $row = [];
            foreach ($header as $index => $column) {
                $row[$column] = $line[$index] ?? null;
            }
            $rows[] = $row;
        }
        fclose($handle);

        return $rows;
    }

    /**
     * @return array{rows_total: int, rows_valid: int, rows_failed: int, errors: array<int, array<string, mixed>>, preview: array<int, array<string, mixed>>}
     */
    public function validate(ImportBatch $batch): array
    {
        $rows = $this->readRows($batch->stored_path);
        $mapping = $batch->mapping ?? [];
        $normalised = [];

        foreach ($rows as $index => $row) {
            $mapped = [];
            foreach ($row as $header => $value) {
                $target = $mapping[$header] ?? $this->normaliseHeader((string) $header);
                if ($target) {
                    $mapped[$target] = is_string($value) ? trim($value) : $value;
                }
            }
            $mapped['__row'] = $index + 2;
            $normalised[] = $mapped;
        }

        $errors = [];
        $validRows = [];
        $seen = [];

        foreach ($normalised as $row) {
            [$valid, $rowErrors] = $this->validateRow($batch->type, $row, $batch->organization_id, $seen);
            if ($valid) {
                $validRows[] = $row;
            } else {
                foreach ($rowErrors as $message) {
                    $errors[] = ['row_number' => $row['__row'], 'message' => $message, 'row_data' => $row];
                }
            }
        }

        $batch->errors()->delete();
        foreach (array_slice($errors, 0, 500) as $error) {
            $batch->errors()->create($error);
        }

        $directory = 'imports/'.$batch->id;
        Storage::disk('local')->put($directory.'/validated.json', json_encode($validRows, JSON_PRETTY_PRINT));

        $batch->forceFill([
            'rows_total' => count($normalised),
            'rows_valid' => count($validRows),
            'rows_failed' => count($normalised) - count($validRows),
            'status' => count($validRows) > 0 ? 'validated' : 'failed',
        ])->save();

        return [
            'rows_total' => $batch->rows_total,
            'rows_valid' => $batch->rows_valid,
            'rows_failed' => $batch->rows_failed,
            'errors' => array_slice($errors, 0, 100),
            'preview' => array_slice($validRows, 0, 25),
        ];
    }

    /**
     * @return array{imported: int, failed: int, errors: array<int, string>}
     */
    public function commit(ImportBatch $batch): array
    {
        if (! in_array($batch->status, ['validated', 'uploaded'], true)) {
            throw new \RuntimeException('Only validated import batches can be committed.');
        }

        app(TenantContext::class)->set($batch->organization_id);

        $validatedPath = 'imports/'.$batch->id.'/validated.json';
        $rows = json_decode(Storage::disk('local')->get($validatedPath) ?: '[]', true);

        if (! is_array($rows) || $rows === []) {
            throw new \RuntimeException('There are no validated rows to import.');
        }

        $imported = 0;
        $errors = [];

        if ($batch->type === 'journal-entries') {
            [$imported, $errors] = $this->importJournals($batch, $rows);
        } elseif ($batch->type === 'timesheets') {
            [$imported, $errors] = $this->importTimesheets($batch, $rows);
        } else {
            foreach (array_chunk($rows, 100) as $chunk) {
                foreach ($chunk as $row) {
                    try {
                        DB::transaction(fn () => $this->importRow($batch, $row));
                        $imported++;
                    } catch (Throwable $exception) {
                        $errors[] = 'Row '.$row['__row'].': '.$exception->getMessage();
                    }
                }
            }
        }

        $batch->forceFill([
            'status' => 'completed',
            'rows_imported' => $imported,
            'completed_at' => now(),
        ])->save();

        return ['imported' => $imported, 'failed' => count($errors), 'errors' => array_slice($errors, 0, 100)];
    }

    private function validateRow(string $type, array $row, int $orgId, array &$seen): array
    {
        $errors = [];
        $required = match ($type) {
            'employees' => ['employee_number', 'first_name', 'last_name', 'employment_date'],
            'employee-bank-details' => ['employee_number', 'bank_name', 'bank_account_number'],
            'salary-structures' => ['employee_number', 'basic_salary', 'effective_from'],
            'timesheets' => ['employee_number', 'work_date', 'normal_hours'],
            'attendance' => ['employee_number', 'attendance_date'],
            'leave-balances' => ['employee_number', 'leave_type_code', 'year'],
            'payroll-inputs' => ['employee_number', 'payroll_period_code', 'component_type', 'component_code', 'amount'],
            'loans' => ['employee_number', 'principal', 'term_months', 'start_date'],
            'journal-entries' => ['reference', 'journal_date', 'account_code'],
            default => [],
        };

        foreach ($required as $field) {
            if (($row[$field] ?? null) === null || $row[$field] === '') {
                $errors[] = "Missing required field [{$field}].";
            }
        }

        if ($errors) {
            return [false, $errors];
        }

        if (in_array($type, ['employees', 'employee-bank-details', 'salary-structures', 'timesheets', 'attendance', 'leave-balances', 'payroll-inputs', 'loans'], true)) {
            $employee = $this->employee($orgId, (string) $row['employee_number']);
            if (in_array($type, ['employees'], true) && $employee) {
                $errors[] = "Employee number [{$row['employee_number']}] already exists.";
            }
            if (! in_array($type, ['employees'], true) && ! $employee) {
                $errors[] = "Employee number [{$row['employee_number']}] does not exist.";
            }
        }

        if ($type === 'employees') {
            $key = 'emp:'.$row['employee_number'];
            if (isset($seen[$key])) {
                $errors[] = "Duplicate employee number [{$row['employee_number']}] in the import file.";
            }
            $seen[$key] = true;
            if (! empty($row['department_code']) && ! $this->lookup('departments', $orgId, $row['department_code'])) {
                $errors[] = "Unknown department code [{$row['department_code']}].";
            }
            if (! empty($row['branch_code']) && ! $this->lookup('branches', $orgId, $row['branch_code'])) {
                $errors[] = "Unknown branch code [{$row['branch_code']}].";
            }
        }

        if ($type === 'timesheets') {
            if ((float) $row['normal_hours'] > 24 || (float) $row['normal_hours'] < 0) {
                $errors[] = 'Normal hours must be between 0 and 24.';
            }
            if (! empty($row['project_code']) && ! $this->lookup('projects', $orgId, $row['project_code'])) {
                $errors[] = "Unknown project code [{$row['project_code']}].";
            }
        }

        if ($type === 'journal-entries' && empty($row['debit']) && empty($row['credit'])) {
            $errors[] = 'A journal line must have a debit or a credit.';
        }

        if ($type === 'payroll-inputs') {
            if (! in_array(strtolower((string) $row['component_type']), ['earning', 'deduction'], true)) {
                $errors[] = 'Component type must be earning or deduction.';
            }
            if (! $this->period($orgId, (string) $row['payroll_period_code'])) {
                $errors[] = "Unknown payroll period [{$row['payroll_period_code']}].";
            }
        }

        return [$errors === [], $errors];
    }

    private function importRow(ImportBatch $batch, array $row): void
    {
        $orgId = $batch->organization_id;
        $userId = $batch->created_by;

        match ($batch->type) {
            'employees' => $this->importEmployee($orgId, $row, $userId),
            'employee-bank-details' => $this->employee($orgId, $row['employee_number'])->update([
                'bank_name' => $row['bank_name'],
                'bank_branch' => $row['bank_branch'] ?? null,
                'bank_account_name' => $row['bank_account_name'] ?? null,
                'bank_account_number' => $row['bank_account_number'],
                'payment_method' => $row['payment_method'] ?? 'bank',
            ]),
            'salary-structures' => $this->importSalary($orgId, $row, $userId),
            'attendance' => $this->importAttendance($orgId, $row),
            'leave-balances' => $this->importLeaveBalance($orgId, $row),
            'payroll-inputs' => $this->importPayrollInput($orgId, $row, $userId),
            'loans' => $this->importLoan($orgId, $row, $userId),
            default => throw new \RuntimeException("Unsupported import type [{$batch->type}]."),
        };
    }

    private function importEmployee(int $orgId, array $row, ?int $userId): void
    {
        $department = ! empty($row['department_code']) ? $this->lookup('departments', $orgId, $row['department_code']) : null;
        $branch = ! empty($row['branch_code']) ? $this->lookup('branches', $orgId, $row['branch_code']) : null;
        $grade = ! empty($row['job_grade_code']) ? $this->lookup('job_grades', $orgId, $row['job_grade_code']) : null;
        $group = ! empty($row['payroll_group_code']) ? $this->lookup('payroll_groups', $orgId, $row['payroll_group_code']) : null;

        $employee = Employee::query()->create([
            'organization_id' => $orgId,
            'employee_number' => $row['employee_number'],
            'first_name' => $row['first_name'],
            'middle_name' => $row['middle_name'] ?? null,
            'last_name' => $row['last_name'],
            'gender' => $row['gender'] ?? null,
            'date_of_birth' => $row['date_of_birth'] ?? null,
            'phone' => $row['phone'] ?? null,
            'email' => $row['email'] ?? null,
            'employment_date' => $row['employment_date'],
            'employment_type' => $row['employment_type'] ?? 'permanent',
            'employee_category' => $row['employee_category'] ?? 'general',
            'employment_status' => 'active',
            'department_id' => $department?->id,
            'branch_id' => $branch?->id,
            'job_grade_id' => $grade?->id,
            'payroll_group_id' => $group?->id,
            'job_title' => $row['job_title'] ?? null,
            'tin' => $row['tin'] ?? null,
            'ssnit_number' => $row['ssnit_number'] ?? null,
            'bank_name' => $row['bank_name'] ?? null,
            'bank_branch' => $row['bank_branch'] ?? null,
            'bank_account_name' => $row['bank_account_name'] ?? null,
            'bank_account_number' => $row['bank_account_number'] ?? null,
            'created_by' => $userId,
        ]);

        if (! empty($row['basic_salary'])) {
            $employee->salaryHistory()->create([
                'organization_id' => $orgId,
                'job_grade_id' => $grade?->id,
                'basic_salary' => $row['basic_salary'],
                'effective_from' => $row['effective_from'] ?? $row['employment_date'],
                'reason' => 'import',
                'created_by' => $userId,
            ]);
        }
    }

    private function importSalary(int $orgId, array $row, ?int $userId): void
    {
        $employee = $this->employee($orgId, $row['employee_number']);
        $grade = ! empty($row['job_grade_code']) ? $this->lookup('job_grades', $orgId, $row['job_grade_code']) : null;

        $employee->salaryHistory()->create([
            'organization_id' => $orgId,
            'job_grade_id' => $grade?->id ?? $employee->job_grade_id,
            'basic_salary' => $row['basic_salary'],
            'effective_from' => $row['effective_from'],
            'reason' => $row['reason'] ?? 'import',
            'created_by' => $userId,
        ]);

        if ($grade) {
            $employee->update(['job_grade_id' => $grade->id]);
        }
    }

    private function importAttendance(int $orgId, array $row): void
    {
        $employee = $this->employee($orgId, $row['employee_number']);

        AttendanceRecord::query()->updateOrCreate(
            [
                'employee_id' => $employee->id,
                'attendance_date' => $row['attendance_date'],
                'clock_in' => $row['clock_in'] ?? null,
            ],
            [
                'organization_id' => $orgId,
                'clock_out' => $row['clock_out'] ?? null,
                'status' => $row['status'] ?? 'present',
                'break_minutes' => $row['break_minutes'] ?? 0,
                'work_mode' => $row['work_mode'] ?? 'office',
                'source' => 'import',
            ]
        );
    }

    private function importLeaveBalance(int $orgId, array $row): void
    {
        $employee = $this->employee($orgId, $row['employee_number']);
        $type = $this->lookup('leave_types', $orgId, $row['leave_type_code']);
        if (! $type) {
            throw new \RuntimeException("Unknown leave type [{$row['leave_type_code']}].");
        }

        $entitled = (float) ($row['entitled_days'] ?? 0);
        $used = (float) ($row['used_days'] ?? 0);

        EmployeeLeaveBalance::query()->updateOrCreate(
            ['employee_id' => $employee->id, 'leave_type_id' => $type->id, 'year' => (int) $row['year']],
            [
                'organization_id' => $orgId,
                'entitled_days' => $entitled,
                'accrued_days' => $entitled,
                'used_days' => $used,
                'carried_forward_days' => (float) ($row['carried_forward_days'] ?? 0),
                'balance_days' => $entitled + (float) ($row['carried_forward_days'] ?? 0) - $used,
            ]
        );
    }

    private function importPayrollInput(int $orgId, array $row, ?int $userId): void
    {
        $employee = $this->employee($orgId, $row['employee_number']);
        $period = $this->period($orgId, $row['payroll_period_code']);
        $componentType = strtolower($row['component_type']);
        $component = $componentType === 'earning'
            ? $this->lookup('earning_types', $orgId, $row['component_code'])
            : $this->lookup('deduction_types', $orgId, $row['component_code']);

        if (! $component) {
            throw new \RuntimeException("Unknown {$componentType} code [{$row['component_code']}].");
        }

        PayrollInput::query()->create([
            'organization_id' => $orgId,
            'payroll_period_id' => $period->id,
            'employee_id' => $employee->id,
            'component_type' => $componentType,
            'component_id' => $component->id,
            'amount' => $row['amount'],
            'quantity' => $row['quantity'] ?? null,
            'description' => $row['description'] ?? null,
            'source' => 'import',
            'status' => 'pending',
            'submitted_by' => $userId,
        ]);
    }

    private function importLoan(int $orgId, array $row, ?int $userId): void
    {
        $employee = $this->employee($orgId, $row['employee_number']);
        $principal = Money::from($row['principal']);
        $term = (int) $row['term_months'];
        $rate = (float) ($row['interest_rate'] ?? 0);

        EmployeeLoan::query()->create([
            'organization_id' => $orgId,
            'employee_id' => $employee->id,
            'loan_number' => $row['loan_number'] ?? 'LN-IMP-'.str_pad((string) $employee->id, 6, '0', STR_PAD_LEFT),
            'type' => $row['type'] ?? 'staff_loan',
            'principal' => $principal->toDecimal(),
            'interest_rate' => $rate,
            'term_months' => $term,
            'installment_amount' => $principal->divide($term)->toDecimal(),
            'total_repayable' => $principal->toDecimal(),
            'balance' => $principal->toDecimal(),
            'start_date' => $row['start_date'],
            'purpose' => $row['purpose'] ?? null,
            'status' => 'approved',
            'approved_by' => $userId,
            'approved_at' => now(),
            'created_by' => $userId,
        ]);
    }

    private function importTimesheets(ImportBatch $batch, array $rows): array
    {
        $orgId = $batch->organization_id;
        $groups = [];

        foreach ($rows as $row) {
            $employee = $this->employee($orgId, $row['employee_number']);
            if (! $employee) {
                continue;
            }
            $weekStart = Carbon::parse($row['work_date'])->startOfWeek(Carbon::MONDAY)->toDateString();
            $groups[$employee->id.'|'.$weekStart]['employee'] = $employee;
            $groups[$employee->id.'|'.$weekStart]['week_start'] = $weekStart;
            $groups[$employee->id.'|'.$weekStart]['lines'][] = $row;
        }

        $imported = 0;
        $errors = [];

        foreach ($groups as $group) {
            try {
                DB::transaction(function () use ($group, $orgId, $batch) {
                    $employee = $group['employee'];
                    $timesheet = Timesheet::query()->firstOrNew([
                        'employee_id' => $employee->id,
                        'week_start' => $group['week_start'],
                    ]);

                    if ($timesheet->exists && $timesheet->status === 'approved') {
                        throw new \RuntimeException('An approved timesheet already exists for this week.');
                    }

                    $timesheet->fill([
                        'organization_id' => $orgId,
                        'week_end' => Carbon::parse($group['week_start'])->endOfWeek(Carbon::SUNDAY)->toDateString(),
                        'status' => 'submitted',
                        'submitted_by' => $batch->created_by,
                        'submitted_at' => now(),
                        'created_by' => $batch->created_by,
                    ]);
                    $timesheet->save();
                    $timesheet->lines()->delete();

                    foreach ($group['lines'] as $line) {
                        $project = ! empty($line['project_code']) ? $this->lookup('projects', $orgId, $line['project_code']) : null;
                        $costCentre = ! empty($line['cost_centre_code']) ? $this->lookup('cost_centres', $orgId, $line['cost_centre_code']) : null;
                        $department = ! empty($line['department_code']) ? $this->lookup('departments', $orgId, $line['department_code']) : null;

                        $timesheet->lines()->create([
                            'work_date' => $line['work_date'],
                            'normal_hours' => $line['normal_hours'],
                            'overtime_hours' => $line['overtime_hours'] ?? 0,
                            'weekend_hours' => $line['weekend_hours'] ?? 0,
                            'holiday_hours' => $line['holiday_hours'] ?? 0,
                            'project_id' => $project?->id,
                            'cost_centre_id' => $costCentre?->id,
                            'department_id' => $department?->id,
                            'activity' => $line['activity'] ?? null,
                            'start_time' => $line['start_time'] ?? null,
                            'end_time' => $line['end_time'] ?? null,
                            'break_minutes' => $line['break_minutes'] ?? 0,
                            'status' => 'submitted',
                        ]);
                    }

                    $timesheet->forceFill([
                        'total_normal_hours' => collect($group['lines'])->sum('normal_hours'),
                        'total_overtime_hours' => collect($group['lines'])->sum(fn ($line) => (float) ($line['overtime_hours'] ?? 0)),
                    ])->save();
                });
                $imported++;
            } catch (Throwable $exception) {
                $errors[] = $exception->getMessage();
            }
        }

        return [$imported, $errors];
    }

    private function importJournals(ImportBatch $batch, array $rows): array
    {
        $orgId = $batch->organization_id;
        $groups = collect($rows)->groupBy('reference');
        $imported = 0;
        $errors = [];

        foreach ($groups as $reference => $lines) {
            try {
                DB::transaction(function () use ($reference, $lines, $orgId, $batch) {
                    $debit = $lines->reduce(fn ($carry, $line) => $carry->add($line['debit'] ?? 0), Money::zero());
                    $credit = $lines->reduce(fn ($carry, $line) => $carry->add($line['credit'] ?? 0), Money::zero());

                    if (! $debit->equals($credit)) {
                        throw new \RuntimeException("Journal [{$reference}] does not balance ({$debit} debit vs {$credit} credit).");
                    }

                    $dimensions = AnalysisDimension::query()->where('organization_id', $orgId)->get()->keyBy('slot_number');

                    $journal = Journal::query()->create([
                        'organization_id' => $orgId,
                        'journal_number' => 'IMP-'.substr((string) $reference, 0, 40),
                        'type' => 'import',
                        'journal_date' => $lines->first()['journal_date'],
                        'description' => $lines->first()['description'] ?? 'Imported journal',
                        'reference' => (string) $reference,
                        'currency' => 'GHS',
                        'total_debit' => $debit->toDecimal(),
                        'total_credit' => $credit->toDecimal(),
                        'status' => 'draft',
                        'created_by' => $batch->created_by,
                    ]);

                    foreach ($lines->values() as $index => $line) {
                        $account = $this->lookup('accounts', $orgId, $line['account_code']);
                        if (! $account) {
                            throw new \RuntimeException("Unknown account code [{$line['account_code']}].");
                        }

                        $journalLine = JournalLine::query()->create([
                            'journal_id' => $journal->id,
                            'line_number' => $index + 1,
                            'account_id' => $account->id,
                            'debit' => number_format((float) ($line['debit'] ?? 0), 2, '.', ''),
                            'credit' => number_format((float) ($line['credit'] ?? 0), 2, '.', ''),
                            'description' => $line['line_description'] ?? $line['description'] ?? 'Imported line',
                        ]);

                        for ($slot = 1; $slot <= 10; $slot++) {
                            $code = $line['analysis_'.str_pad((string) $slot, 2, '0', STR_PAD_LEFT)] ?? null;
                            if (! $code || ! $dimensions->has($slot)) {
                                continue;
                            }
                            $value = AnalysisDimensionValue::query()
                                ->where('analysis_dimension_id', $dimensions[$slot]->id)
                                ->where('code', $code)
                                ->first();
                            if ($value) {
                                $journalLine->analysisAssignments()->create([
                                    'analysis_dimension_id' => $dimensions[$slot]->id,
                                    'analysis_dimension_value_id' => $value->id,
                                ]);
                            }
                        }
                    }
                });
                $imported++;
            } catch (Throwable $exception) {
                $errors[] = "Journal [{$reference}]: ".$exception->getMessage();
            }
        }

        return [$imported, $errors];
    }

    private function employee(int $orgId, string $number): ?Employee
    {
        return $this->lookups['employee'][$orgId][$number] ??= Employee::query()
            ->where('organization_id', $orgId)
            ->where('employee_number', $number)
            ->first();
    }

    private function period(int $orgId, string $code): ?PayrollPeriod
    {
        return $this->lookups['period'][$orgId][$code] ??= PayrollPeriod::query()
            ->where('organization_id', $orgId)
            ->where('code', $code)
            ->first();
    }

    private function lookup(string $type, int $orgId, string $code): mixed
    {
        if (isset($this->lookups[$type][$orgId][$code])) {
            return $this->lookups[$type][$orgId][$code];
        }

        $model = match ($type) {
            'departments' => Department::class,
            'branches' => Branch::class,
            'job_grades' => JobGrade::class,
            'payroll_groups' => PayrollGroup::class,
            'projects' => Project::class,
            'cost_centres' => CostCentre::class,
            'leave_types' => LeaveType::class,
            'earning_types' => EarningType::class,
            'deduction_types' => DeductionType::class,
            'accounts' => Account::class,
            default => null,
        };

        if (! $model) {
            return null;
        }

        return $this->lookups[$type][$orgId][$code] = $model::query()
            ->where('organization_id', $orgId)
            ->where('code', $code)
            ->first();
    }

    private function normaliseHeader(string $header): string
    {
        $header = strtolower(trim($header));

        return str_replace([' ', '-', '.'], '_', $header);
    }

    private function associate(array $rows): array
    {
        if ($rows === []) {
            return [];
        }

        $header = array_map(fn ($value) => trim((string) $value), array_shift($rows));
        $out = [];
        foreach ($rows as $row) {
            if (count(array_filter($row, fn ($value) => $value !== null && $value !== '')) === 0) {
                continue;
            }
            $item = [];
            foreach ($header as $index => $column) {
                $item[$column] = $row[$index] ?? null;
            }
            $out[] = $item;
        }

        return $out;
    }
}
