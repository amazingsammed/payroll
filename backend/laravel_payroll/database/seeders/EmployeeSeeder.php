<?php

namespace Database\Seeders;

use App\Models\Branch;
use App\Models\Business;
use App\Models\Department;
use App\Models\Employee;
use App\Models\EmployeeCategory;
use App\Models\EmployeeSalaryHistory;
use App\Models\LegalEntity;
use App\Models\PayrollGroup;
use App\Models\SalaryGrade;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class EmployeeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        foreach ($this->loadSeedData('employees.json') as $row) {
            $org = Business::query()->where('code', $row['business'] ?? 'SammedPay')->firstOrFail();
            $entity = LegalEntity::query()->where('bus_id', $org->id)->orderBy('id')->first();
            $department = Department::query()->where('bus_id', $org->id)->where('code', $row['department_code'])->first();
            $branch = Branch::query()->where('bus_id', $org->id)->where('code', $row['branch_code'])->first();
            $group = PayrollGroup::query()->where('bus_id', $org->id)->where('code', $row['payroll_group_code'])->first();
            $category = EmployeeCategory::query()->where('bus_id', $org->id)->where('code', $row['employee_category'])->first();
            $grade = SalaryGrade::query()->where('bus_id', $org->id)->where('code', $row['salary_grade_code'])->first();
            $step = (int) $row['salary_step'];
            $basic = $grade?->basicForStep($step) ?? ($row['basic_salary'] ?? 0);

            $employee = Employee::query()->updateOrCreate(
                ['bus_id' => $org->id, 'employee_number' => $row['employee_code']],
                [
                    'legal_entity_id' => $entity?->id,
                    'first_name' => $row['first_name'],
                    'middle_name' => $row['middle_name'] ?? null,
                    'last_name' => $row['last_name'],
                    'date_of_birth' => $row['date_of_birth'],
                    'gender' => $row['gender'],
                    'nationality' => $row['nationality'] ?? 'Ghanaian',
                    'marital_status' => $row['marital_status'],
                    'number_of_children' => $row['number_of_children'] ?? 0,
                    'section' => $row['section'],
                    'rank_class' => $row['rank_class'],
                    'trade_union' => $row['trade_union'] ?? null,
                    'residential_address' => $row['residential_address'],
                    'phone' => $row['phone'],
                    'email' => $row['email'],
                    'employment_date' => $row['employment_date'],
                    'confirmation_date' => $row['confirmation_date'] ?? null,
                    'employment_status' => $row['employment_status'] ?? 'active',
                    'employment_type' => $row['employment_type'] ?? 'permanent',
                    'contract_type' => $row['contract_type'] ?? 'indefinite',
                    'job_title' => $row['job_title'],
                    'department_id' => $department?->id,
                    'branch_id' => $branch?->id,
                    'payroll_group_id' => $group?->id,
                    'salary_grade_id' => $grade?->id,
                    'salary_step' => $step,
                    'employee_category' => $row['employee_category'] ?? 'general',
                    'employee_category_id' => $category?->id,
                    'tin' => $row['tin'],
                    'ssnit_number' => $row['ssnit_number'],
                    'tax_residency' => $row['tax_residency'] ?? 'resident',
                    'pension_scheme' => $row['pension_scheme'] ?? 'SSNIT Tier 1 & 2',
                    'pension_provider' => $row['pension_provider'] ?? null,
                    'bank_name' => $row['bank_name'],
                    'bank_branch' => $row['bank_branch'] ?? null,
                    'bank_account_name' => $row['bank_account_name'],
                    'bank_account_number' => $row['bank_account_number'],
                    'payment_method' => $row['payment_method'] ?? 'bank',
                ]
            );

            if ($grade) {
                EmployeeSalaryHistory::query()->updateOrCreate(
                    ['employee_id' => $employee->id, 'effective_from' => $row['employment_date']],
                    [
                        'bus_id' => $org->id,
                        'salary_grade_id' => $grade->id,
                        'salary_step' => $step,
                        'basic_salary' => $basic,
                        'currency' => $row['currency'] ?? 'GHS',
                        'effective_from' => $row['employment_date'],
                        'reason' => 'initial',
                    ]
                );
            }
        }
    }
}
