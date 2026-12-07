<?php

namespace Database\Seeders;

use App\Models\Account;
use App\Models\AccountingPeriod;
use App\Models\AnalysisDimension;
use App\Models\AnalysisDimensionValue;
use App\Models\Branch;
use App\Models\BusinessUnit;
use App\Models\CostCentre;
use App\Models\Department;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeDeduction;
use App\Models\EmployeeEarning;
use App\Models\EmployeeLeaveBalance;
use App\Models\EmployeeLoan;
use App\Models\EmployeeSalaryHistory;
use App\Models\JobGrade;
use App\Models\LeaveType;
use App\Models\LegalEntity;
use App\Models\Organization;
use App\Models\PayrollGroup;
use App\Models\PayrollPeriod;
use App\Models\PayrollRun;
use App\Models\Permission;
use App\Models\Position;
use App\Models\Project;
use App\Models\Role;
use App\Models\SalaryStep;
use App\Models\Shift;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DemoSeeder extends Seeder
{
    public function run(): void
    {
        $org = Organization::query()->updateOrCreate(
            ['code' => 'ACME-GH'],
            [
                'name' => 'Acme Ghana Ltd',
                'slug' => 'acme-ghana',
                'country_code' => 'GH',
                'base_currency' => 'GHS',
                'timezone' => 'Africa/Accra',
                'status' => 'active',
                'settings' => ['payroll_rounding' => 'half_up', 'payroll_currency' => 'GHS'],
            ]
        );

        $entity = LegalEntity::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'ACME'],
            [
                'name' => 'Acme Ghana Ltd',
                'tin' => 'C0001234567',
                'ssnit_employer_number' => 'SSNIT-EMP-001',
                'address' => '12 Independence Avenue',
                'city' => 'Accra',
                'phone' => '+233302000000',
                'email' => 'payroll@acme.test',
                'currency' => 'GHS',
                'fiscal_year_start_month' => 1,
                'status' => 'active',
            ]
        );

        $accra = Branch::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'ACC'],
            ['legal_entity_id' => $entity->id, 'name' => 'Accra Head Office', 'city' => 'Accra', 'region' => 'Greater Accra', 'is_head_office' => true, 'status' => 'active']
        );
        $kumasi = Branch::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'KUM'],
            ['legal_entity_id' => $entity->id, 'name' => 'Kumasi Branch', 'city' => 'Kumasi', 'region' => 'Ashanti', 'status' => 'active']
        );

        $finance = Department::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'FIN'], ['branch_id' => $accra->id, 'name' => 'Finance', 'status' => 'active']);
        $operations = Department::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'OPS'], ['branch_id' => $accra->id, 'name' => 'Operations', 'status' => 'active']);
        $hr = Department::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'HR'], ['branch_id' => $accra->id, 'name' => 'Human Resources', 'status' => 'active']);
        $sales = Department::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'SAL'], ['branch_id' => $kumasi->id, 'name' => 'Sales', 'status' => 'active']);

        $ccFinance = CostCentre::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'CC-FIN'], ['branch_id' => $accra->id, 'department_id' => $finance->id, 'name' => 'Finance Cost Centre']);
        $ccOps = CostCentre::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'CC-OPS'], ['branch_id' => $accra->id, 'department_id' => $operations->id, 'name' => 'Operations Cost Centre']);
        $ccHr = CostCentre::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'CC-HR'], ['branch_id' => $accra->id, 'department_id' => $hr->id, 'name' => 'HR Cost Centre']);
        $ccSales = CostCentre::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'CC-SAL'], ['branch_id' => $kumasi->id, 'department_id' => $sales->id, 'name' => 'Sales Cost Centre']);

        $residential = BusinessUnit::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'RES'], ['name' => 'Residential Division']);
        $commercial = BusinessUnit::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'COM'], ['name' => 'Commercial Division']);

        $projectA = Project::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'PRJ-001'], ['branch_id' => $accra->id, 'name' => 'Accra Estates Phase 1', 'start_date' => '2026-01-01', 'status' => 'active']);
        $projectB = Project::query()->updateOrCreate(['organization_id' => $org->id, 'code' => 'PRJ-002'], ['branch_id' => $kumasi->id, 'name' => 'Kumasi Commercial Centre', 'start_date' => '2026-03-01', 'status' => 'active']);

        $this->seedAccounts($org);
        $this->seedAnalysisDimensions($org, [$accra, $kumasi], [$finance, $operations, $hr, $sales], [$ccFinance, $ccOps, $ccHr, $ccSales], [$residential, $commercial], [$projectA, $projectB]);

        $accountingPeriod = AccountingPeriod::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => '2026-12'],
            ['legal_entity_id' => $entity->id, 'name' => 'December 2026', 'start_date' => '2026-12-01', 'end_date' => '2026-12-31', 'status' => 'open']
        );
        AccountingPeriod::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => '2026-11'],
            ['legal_entity_id' => $entity->id, 'name' => 'November 2026', 'start_date' => '2026-11-01', 'end_date' => '2026-11-30', 'status' => 'open']
        );

        $group = PayrollGroup::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'MONTHLY'],
            ['legal_entity_id' => $entity->id, 'branch_id' => $accra->id, 'name' => 'Monthly Staff', 'frequency' => 'monthly', 'currency' => 'GHS', 'payment_day' => 28, 'employee_selection_rule' => 'all', 'status' => 'active']
        );

        $period = PayrollPeriod::query()->updateOrCreate(
            ['organization_id' => $org->id, 'payroll_group_id' => $group->id, 'code' => '2026-12'],
            ['accounting_period_id' => $accountingPeriod->id, 'start_date' => '2026-12-01', 'end_date' => '2026-12-31', 'payment_date' => '2026-12-28', 'status' => 'open', 'working_days' => 23, 'settings' => ['pay_frequency' => 'monthly']]
        );
        PayrollPeriod::query()->updateOrCreate(
            ['organization_id' => $org->id, 'payroll_group_id' => $group->id, 'code' => '2026-11'],
            ['accounting_period_id' => AccountingPeriod::query()->where('organization_id', $org->id)->where('code', '2026-11')->value('id'), 'start_date' => '2026-11-01', 'end_date' => '2026-11-30', 'payment_date' => '2026-11-27', 'status' => 'closed', 'working_days' => 21, 'settings' => ['pay_frequency' => 'monthly']]
        );

        $this->seedCompensation($org, $group, $period, [$finance, $operations, $hr, $sales], [$accra, $kumasi], [$ccFinance, $ccOps, $ccHr, $ccSales], [$residential, $commercial]);

        $this->seedPermissionsAndUsers($org);
    }

    private function seedAccounts(Organization $org): void
    {
        $accounts = [
            ['1000', 'Assets', 'asset', 'debit', true, null],
            ['1100', 'Current Assets', 'asset', 'debit', true, '1000'],
            ['1110', 'Bank', 'asset', 'debit', false, '1100'],
            ['1130', 'Staff Receivables', 'asset', 'debit', false, '1100'],
            ['1140', 'Staff Loan Receivables', 'asset', 'debit', false, '1100'],
            ['2000', 'Liabilities', 'liability', 'credit', true, null],
            ['2100', 'Current Liabilities', 'liability', 'credit', true, '2000'],
            ['2110', 'PAYE Payable', 'liability', 'credit', false, '2100'],
            ['2120', 'SSNIT Employee Payable', 'liability', 'credit', false, '2100'],
            ['2130', 'SSNIT Employer Payable', 'liability', 'credit', false, '2100'],
            ['2140', 'Tier 2 Pension Payable', 'liability', 'credit', false, '2100'],
            ['2150', 'Third Tier Pension Payable', 'liability', 'credit', false, '2100'],
            ['2160', 'Net Salaries Payable', 'liability', 'credit', false, '2100'],
            ['2170', 'Staff Loan Deductions Payable', 'liability', 'credit', false, '2100'],
            ['2180', 'Other Payroll Deductions Payable', 'liability', 'credit', false, '2100'],
            ['3000', 'Equity', 'equity', 'credit', true, null],
            ['3100', 'Retained Earnings', 'equity', 'credit', false, '3000'],
            ['4000', 'Income', 'income', 'credit', true, null],
            ['4100', 'Payroll Recoveries', 'income', 'credit', false, '4000'],
            ['5000', 'Expenses', 'expense', 'debit', true, null],
            ['5100', 'Basic Salary Expense', 'expense', 'debit', false, '5000'],
            ['5200', 'Allowance Expense', 'expense', 'debit', false, '5000'],
            ['5300', 'Transport Allowance Expense', 'expense', 'debit', false, '5000'],
            ['5400', 'Overtime Expense', 'expense', 'debit', false, '5000'],
            ['5500', 'Bonus Expense', 'expense', 'debit', false, '5000'],
            ['5600', 'Employer Pension Expense', 'expense', 'debit', false, '5000'],
            ['5700', 'Medical Benefits Expense', 'expense', 'debit', false, '5000'],
            ['5800', 'Other Staff Benefits Expense', 'expense', 'debit', false, '5000'],
            ['5999', 'Payroll Rounding / Control', 'expense', 'debit', false, '5000'],
        ];

        $byCode = [];
        foreach ($accounts as [$code, $name, $type, $normal, $isGroup, $parentCode]) {
            $byCode[$code] = Account::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                ['name' => $name, 'type' => $type, 'normal_balance' => $normal, 'is_group' => $isGroup, 'parent_id' => $parentCode ? ($byCode[$parentCode]->id ?? null) : null, 'currency' => 'GHS', 'is_active' => true]
            );
        }
    }

    private function seedAnalysisDimensions(Organization $org, array $branches, array $departments, array $costCentres, array $units, array $projects): void
    {
        $dimensions = [
            [1, 'AN01', 'Legal Entity', 'legal_entity', 'ACME', 'Acme Ghana Ltd'],
            [2, 'AN02', 'Branch', 'branch', null, null],
            [3, 'AN03', 'Department', 'department', null, null],
            [4, 'AN04', 'Cost Centre', 'cost_centre', null, null],
            [5, 'AN05', 'Project', 'project', null, null],
            [6, 'AN06', 'Employee', 'employee', null, null],
            [7, 'AN07', 'Position', 'position', null, null],
            [8, 'AN08', 'Payroll Group', 'payroll_group', 'MONTHLY', 'Monthly Staff'],
            [9, 'AN09', 'Business Unit', 'business_unit', null, null],
            [10, 'AN10', 'Management Category', 'custom', null, null],
        ];

        foreach ($dimensions as [$slot, $code, $name, $type, $valueCode, $valueName]) {
            $dimension = AnalysisDimension::query()->updateOrCreate(
                ['organization_id' => $org->id, 'slot_number' => $slot],
                ['code' => $code, 'name' => $name, 'dimension_type' => $type, 'is_active' => true, 'is_required' => false, 'sort_order' => $slot]
            );

            if ($valueCode) {
                AnalysisDimensionValue::query()->updateOrCreate(
                    ['analysis_dimension_id' => $dimension->id, 'code' => $valueCode],
                    ['organization_id' => $org->id, 'name' => $valueName, 'is_active' => true]
                );
            }

            if ($type === 'branch') {
                foreach ($branches as $branch) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $branch->code],
                        ['organization_id' => $org->id, 'name' => $branch->name, 'is_active' => true]
                    );
                }
            }

            if ($type === 'department') {
                foreach ($departments as $department) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $department->code],
                        ['organization_id' => $org->id, 'name' => $department->name, 'is_active' => true]
                    );
                }
            }

            if ($type === 'cost_centre') {
                foreach ($costCentres as $costCentre) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $costCentre->code],
                        ['organization_id' => $org->id, 'name' => $costCentre->name, 'is_active' => true]
                    );
                }
            }

            if ($type === 'business_unit') {
                foreach ($units as $unit) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $unit->code],
                        ['organization_id' => $org->id, 'name' => $unit->name, 'is_active' => true]
                    );
                }
            }

            if ($type === 'project') {
                foreach ($projects as $project) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $project->code],
                        ['organization_id' => $org->id, 'name' => $project->name, 'is_active' => true]
                    );
                }
            }

            if ($type === 'custom') {
                foreach ([['MGMT', 'Management Staff'], ['SUPPORT', 'Support Staff']] as [$codeValue, $nameValue]) {
                    AnalysisDimensionValue::query()->updateOrCreate(
                        ['analysis_dimension_id' => $dimension->id, 'code' => $codeValue],
                        ['organization_id' => $org->id, 'name' => $nameValue, 'is_active' => true]
                    );
                }
            }
        }
    }

    private function seedCompensation(Organization $org, PayrollGroup $group, PayrollPeriod $period, array $departments, array $branches, array $costCentres, array $units): void
    {
        $grades = [
            ['A1', 'Grade A1 - Support', 1800, 3200, 2500],
            ['B1', 'Grade B1 - Officer', 3000, 6000, 4500],
            ['B2', 'Grade B2 - Senior Officer', 5000, 9000, 7000],
            ['C1', 'Grade C1 - Manager', 9000, 16000, 12500],
            ['EXEC', 'Executive Grade', 18000, 40000, 29000],
        ];

        $gradeModels = [];
        foreach ($grades as [$code, $name, $min, $max, $mid]) {
            $grade = JobGrade::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                ['name' => $name, 'min_salary' => $min, 'max_salary' => $max, 'midpoint_salary' => $mid, 'currency' => 'GHS', 'salary_frequency' => 'monthly', 'effective_from' => '2026-01-01', 'status' => 'active', 'employee_categories' => ['junior', 'senior']]
            );
            $gradeModels[$code] = $grade;

            for ($step = 1; $step <= 5; $step++) {
                SalaryStep::query()->updateOrCreate(
                    ['job_grade_id' => $grade->id, 'step_number' => $step, 'effective_from' => \Carbon\Carbon::parse('2026-01-01')],
                    ['organization_id' => $org->id, 'code' => $code.'-S'.$step, 'name' => 'Step '.$step, 'basic_salary' => $min + (($max - $min) / 4) * ($step - 1), 'currency' => 'GHS', 'is_active' => true]
                );
            }
        }

        $positions = [
            ['FIN-MGR', 'Finance Manager', $departments[0]->id, 'C1'],
            ['ACC-OFF', 'Accountant', $departments[0]->id, 'B2'],
            ['HR-MGR', 'HR Manager', $departments[2]->id, 'C1'],
            ['OPS-MGR', 'Operations Manager', $departments[1]->id, 'C1'],
            ['OPS-SUP', 'Operations Supervisor', $departments[1]->id, 'B2'],
            ['TECH', 'Technician', $departments[1]->id, 'B1'],
            ['SALES-REP', 'Sales Representative', $departments[3]->id, 'B1'],
            ['ADMIN', 'Administrative Assistant', $departments[2]->id, 'A1'],
            ['MD', 'Managing Director', $departments[0]->id, 'EXEC'],
        ];

        $positionModels = [];
        foreach ($positions as [$code, $title, $departmentId, $gradeCode]) {
            $positionModels[$code] = Position::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                ['title' => $title, 'department_id' => $departmentId, 'approved_headcount' => 5, 'status' => 'active']
            );
        }

        $earningTypes = [
            ['BASIC', 'Basic Salary', 'fixed', 0, null, true, true, true, true, false, false, '5100'],
            ['HOUSING', 'Housing Allowance', 'percentage_basic', 0, 10, true, true, false, true, false, false, '5200'],
            ['TRANSPORT', 'Transport Allowance', 'fixed', 300, null, true, false, false, true, false, false, '5300'],
            ['MEDICAL', 'Medical Allowance', 'fixed', 150, null, true, false, false, true, false, false, '5700'],
            ['RESPONSIBILITY', 'Responsibility Allowance', 'percentage_basic', 0, 8, true, true, false, true, false, false, '5200'],
            ['OVERTIME', 'Overtime', 'hourly', 0, null, true, false, false, true, true, false, '5400'],
            ['BONUS', 'Annual Bonus', 'manual', 0, null, true, false, false, true, false, true, '5500'],
            ['COMMISSION', 'Sales Commission', 'manual', 0, null, true, false, false, true, false, false, '5200'],
            ['PERFORMANCE', 'Performance Bonus', 'manual', 0, null, true, false, false, true, false, true, '5500'],
            ['ARREARS', 'Salary Arrears', 'manual', 0, null, true, true, false, true, false, false, '5100'],
        ];

        $earningModels = [];
        foreach ($earningTypes as [$code, $name, $method, $amount, $pct, $taxable, $pensionable, $basic, $gross, $overtime, $bonus, $accountCode]) {
            $account = Account::query()->where('organization_id', $org->id)->where('code', $accountCode)->first();
            $earningModels[$code] = EarningType::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                [
                    'name' => $name,
                    'calculation_method' => $method,
                    'amount' => $amount,
                    'percentage' => $pct,
                    'frequency' => 'monthly',
                    'is_taxable' => $taxable,
                    'is_pensionable' => $pensionable,
                    'is_basic' => $basic,
                    'include_in_gross' => $gross,
                    'is_overtime' => $overtime,
                    'is_bonus' => $bonus,
                    'is_active' => true,
                    'debit_account_id' => $account?->id,
                    'effective_from' => '2026-01-01',
                ]
            );
        }

        $deductionTypes = [
            ['COOP', 'Cooperative Deduction', 'fixed', 100, null, null, null, 60, false, '2180'],
            ['UNION', 'Union Dues', 'fixed', 50, null, null, null, 70, false, '2180'],
            ['PROVIDENT', 'Provident Fund', 'percentage_basic', 0, 2, null, null, 30, false, '2180'],
            ['STAFF-PURCHASE', 'Staff Purchases', 'fixed', 0, null, null, null, 80, false, '2180'],
            ['COURT', 'Court Ordered Garnishment', 'fixed', 0, null, null, null, 25, false, '2180'],
        ];

        $deductionModels = [];
        foreach ($deductionTypes as [$code, $name, $method, $amount, $pct, $max, $min, $priority, $statutory, $accountCode]) {
            $account = Account::query()->where('organization_id', $org->id)->where('code', $accountCode)->first();
            $deductionModels[$code] = DeductionType::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                [
                    'name' => $name,
                    'calculation_method' => $method,
                    'amount' => $amount,
                    'percentage' => $pct,
                    'max_amount' => $max,
                    'min_amount' => $min,
                    'priority' => $priority,
                    'is_statutory' => $statutory,
                    'is_recurring' => true,
                    'is_active' => true,
                    'credit_account_id' => $account?->id,
                    'effective_from' => '2026-01-01',
                ]
            );
        }

        $employees = [
            ['EMP001', 'Ama', 'Akosua', 'Mensah', 'F', 'C1', 3, 'FIN-MGR', 0, 14500, 'senior', 'FIN', 0, 'MGMT'],
            ['EMP002', 'Kwame', 'Kofi', 'Owusu', 'M', 'B2', 4, 'ACC-OFF', 0, 7200, 'senior', 'FIN', 1, 'SUPPORT'],
            ['EMP003', 'Efua', 'Abena', 'Boateng', 'F', 'C1', 2, 'HR-MGR', 2, 11800, 'senior', 'HR', 2, 'MGMT'],
            ['EMP004', 'Yaw', 'Nana', 'Asante', 'M', 'C1', 1, 'OPS-MGR', 1, 12200, 'senior', 'OPS', 1, 'MGMT'],
            ['EMP005', 'Adwoa', 'Afia', 'Frimpong', 'F', 'B2', 5, 'OPS-SUP', 4, 6400, 'junior', 'OPS', 0, 'SUPPORT'],
            ['EMP006', 'Kofi', 'Kojo', 'Annor', 'M', 'B1', 4, 'TECH', 3, 4400, 'junior', 'OPS', 4, 'SUPPORT'],
            ['EMP007', 'Abena', 'Naa', 'Adjei', 'F', 'B1', 3, 'SALES-REP', 3, 4000, 'junior', 'SAL', 3, 'SUPPORT'],
            ['EMP008', 'Samuel', 'Kojo', 'Tetteh', 'M', 'B1', 2, 'TECH', 3, 3600, 'junior', 'OPS', 1, 'SUPPORT'],
            ['EMP009', 'Akosua', 'Afua', 'Ofori', 'F', 'A1', 5, 'ADMIN', 3, 2500, 'junior', 'HR', 3, 'SUPPORT'],
            ['EMP010', 'Daniel', 'Kwesi', 'Agyeman', 'M', 'EXEC', 1, 'MD', 0, 29000, 'senior', 'FIN', 0, 'MGMT'],
        ];

        $employeeModels = [];
        foreach ($employees as $index => [$number, $firstName, $middleName, $lastName, $gender, $gradeCode, $step, $positionCode, $deptIndex, $basic, $category, $deptCode, $branchIndex, $managementCategory]) {
            $department = collect($departments)->firstWhere('code', $deptCode) ?? $departments[0];
            $branch = $branches[$branchIndex === 0 ? 0 : 1];
            $costCentre = collect($costCentres)->firstWhere('department_id', $department->id) ?? $costCentres[0];

            $employee = Employee::query()->updateOrCreate(
                ['organization_id' => $org->id, 'employee_number' => $number],
                [
                    'legal_entity_id' => $org->legalEntities()->value('id'),
                    'first_name' => $firstName,
                    'middle_name' => $middleName,
                    'last_name' => $lastName,
                    'date_of_birth' => '199'.$index.'-0'.(($index % 9) + 1).'-15',
                    'gender' => $gender,
                    'nationality' => 'Ghanaian',
                    'ghana_card_number' => 'GHA-'.str_pad((string) (100000000 + $index), 9, '0', STR_PAD_LEFT).'-1',
                    'marital_status' => 'single',
                    'residential_address' => 'Accra, Ghana',
                    'phone' => '+23324'.str_pad((string) (1000000 + $index), 7, '0', STR_PAD_LEFT),
                    'email' => strtolower($firstName.'.'.$lastName).'@acme.test',
                    'next_of_kin' => ['name' => 'Family Contact', 'phone' => '+233201234567'],
                    'employment_date' => '2024-01-15',
                    'confirmation_date' => '2024-07-15',
                    'employment_status' => 'active',
                    'employment_type' => $index === 6 ? 'permanent' : 'permanent',
                    'contract_type' => 'indefinite',
                    'job_title' => $positionModels[$positionCode]->title,
                    'position_id' => $positionModels[$positionCode]->id,
                    'job_grade_id' => $gradeModels[$gradeCode]->id,
                    'salary_step_id' => SalaryStep::query()->where('job_grade_id', $gradeModels[$gradeCode]->id)->where('step_number', $step)->value('id'),
                    'department_id' => $department->id,
                    'branch_id' => $branch->id,
                    'cost_centre_id' => $costCentre->id,
                    'business_unit_id' => $units[$index % count($units)]->id,
                    'payroll_group_id' => $group->id,
                    'employee_category' => $category,
                    'supervisor_id' => $index === 3 ? $employeeModels[0]->id ?? null : null,
                    'tin' => 'P00'.str_pad((string) ($index + 1), 8, '0', STR_PAD_LEFT),
                    'ssnit_number' => 'SSNIT'.str_pad((string) ($index + 1), 6, '0', STR_PAD_LEFT),
                    'tax_residency' => 'resident',
                    'secondary_employment' => false,
                    'pension_scheme' => 'SSNIT Tier 1 & 2',
                    'pension_provider' => 'Enterprise Trustees',
                    'bank_name' => 'Ecobank Ghana',
                    'bank_branch' => 'Accra Main',
                    'bank_account_name' => $firstName.' '.$lastName,
                    'bank_account_number' => '01234567'.str_pad((string) ($index + 1), 2, '0', STR_PAD_LEFT),
                    'payment_method' => 'bank',
                    'tier3_monthly' => $index === 0 ? 200 : 0,
                ]
            );
            $employeeModels[] = $employee;

            EmployeeSalaryHistory::query()->updateOrCreate(
                ['employee_id' => $employee->id, 'effective_from' => \Carbon\Carbon::parse('2026-01-01')],
                [
                    'organization_id' => $org->id,
                    'job_grade_id' => $gradeModels[$gradeCode]->id,
                    'salary_step_id' => SalaryStep::query()->where('job_grade_id', $gradeModels[$gradeCode]->id)->where('step_number', $step)->value('id'),
                    'basic_salary' => $basic,
                    'currency' => 'GHS',
                    'effective_from' => '2026-01-01',
                    'reason' => 'annual_review',
                    'approved_by' => null,
                    'created_by' => null,
                ]
            );

            EmployeeEarning::query()->updateOrCreate(
                ['employee_id' => $employee->id, 'earning_type_id' => $earningModels['HOUSING']->id],
                ['organization_id' => $org->id, 'percentage' => 10, 'effective_from' => '2026-01-01', 'is_active' => true, 'status' => 'approved']
            );
            EmployeeEarning::query()->updateOrCreate(
                ['employee_id' => $employee->id, 'earning_type_id' => $earningModels['TRANSPORT']->id],
                ['organization_id' => $org->id, 'amount' => 300, 'effective_from' => '2026-01-01', 'is_active' => true, 'status' => 'approved']
            );

            EmployeeDeduction::query()->updateOrCreate(
                ['employee_id' => $employee->id, 'deduction_type_id' => $deductionModels['UNION']->id],
                ['organization_id' => $org->id, 'amount' => 50, 'start_date' => '2026-01-01', 'is_active' => true, 'status' => 'approved']
            );
            if ($index % 2 === 0) {
                EmployeeDeduction::query()->updateOrCreate(
                    ['employee_id' => $employee->id, 'deduction_type_id' => $deductionModels['PROVIDENT']->id],
                    ['organization_id' => $org->id, 'percentage' => 2, 'start_date' => '2026-01-01', 'is_active' => true, 'status' => 'approved']
                );
            }

            $position = $positionModels[$positionCode];
            AnalysisDimensionValue::query()->updateOrCreate(
                ['analysis_dimension_id' => AnalysisDimension::query()->where('organization_id', $org->id)->where('slot_number', 6)->value('id'), 'code' => $employee->employee_number],
                ['organization_id' => $org->id, 'name' => $employee->full_name, 'is_active' => true]
            );
            AnalysisDimensionValue::query()->updateOrCreate(
                ['analysis_dimension_id' => AnalysisDimension::query()->where('organization_id', $org->id)->where('slot_number', 7)->value('id'), 'code' => $position->code],
                ['organization_id' => $org->id, 'name' => $position->title, 'is_active' => true]
            );
        }

        $leaveTypes = [
            ['ANNUAL', 'Annual Leave', 15, true, null],
            ['SICK', 'Sick Leave', 10, true, null],
            ['MATERNITY', 'Maternity Leave', 90, true, 'female'],
            ['PATERNITY', 'Paternity Leave', 10, true, 'male'],
            ['COMPASSIONATE', 'Compassionate Leave', 5, true, null],
            ['UNPAID', 'Unpaid Leave', 0, false, null],
        ];

        foreach ($leaveTypes as [$code, $name, $days, $paid, $gender]) {
            $leaveType = LeaveType::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $code],
                ['name' => $name, 'days_per_year' => $days, 'accrual_method' => 'annual', 'is_paid' => $paid, 'requires_approval' => true, 'gender_restriction' => $gender, 'is_active' => true]
            );

            foreach ($employeeModels as $employee) {
                EmployeeLeaveBalance::query()->updateOrCreate(
                    ['employee_id' => $employee->id, 'leave_type_id' => $leaveType->id, 'year' => 2026],
                    ['organization_id' => $org->id, 'entitled_days' => $days, 'accrued_days' => $days, 'used_days' => 0, 'balance_days' => $days]
                );
            }
        }

        $loanEmployee = $employeeModels[4];
        EmployeeLoan::query()->updateOrCreate(
            ['organization_id' => $org->id, 'loan_number' => 'LN-2026-0001'],
            [
                'employee_id' => $loanEmployee->id,
                'type' => 'staff_loan',
                'principal' => 12000,
                'interest_rate' => 5,
                'interest_method' => 'reducing_balance',
                'term_months' => 12,
                'installment_amount' => 1000,
                'total_repayable' => 12000,
                'balance' => 9000,
                'start_date' => '2026-03-01',
                'first_due_date' => '2026-04-28',
                'purpose' => 'Emergency home repair',
                'status' => 'active',
                'disbursed_at' => '2026-03-01',
            ]
        );

        Shift::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'DAY'],
            ['name' => 'Day Shift', 'start_time' => '08:00:00', 'end_time' => '17:00:00', 'break_minutes' => 60, 'is_night_shift' => false, 'days_of_week' => [1, 2, 3, 4, 5], 'is_active' => true]
        );
        Shift::query()->updateOrCreate(
            ['organization_id' => $org->id, 'code' => 'NIGHT'],
            ['name' => 'Night Shift', 'start_time' => '20:00:00', 'end_time' => '05:00:00', 'break_minutes' => 30, 'is_night_shift' => true, 'days_of_week' => [1, 2, 3, 4, 5], 'is_active' => true]
        );

        PayrollRun::query()->updateOrCreate(
            ['organization_id' => $org->id, 'payroll_group_id' => $group->id, 'payroll_period_id' => $period->id, 'run_number' => '2026-12-01'],
            ['type' => 'regular', 'status' => 'draft', 'notes' => 'December 2026 monthly payroll', 'statutory_rule_set_id' => null]
        );
    }

    private function seedPermissionsAndUsers(Organization $org): void
    {
        $permissions = [
            'organization.manage' => 'System Administration',
            'user.manage' => 'System Administration',
            'audit.view' => 'Audit and Compliance',
            'employee.create' => 'Human Resources',
            'employee.view' => 'Human Resources',
            'employee.update' => 'Human Resources',
            'employee.delete' => 'Human Resources',
            'employee.salary.view' => 'Compensation',
            'employee.salary.update' => 'Compensation',
            'employee.bank.view' => 'Human Resources',
            'contract.manage' => 'Human Resources',
            'leave.apply' => 'Leave',
            'leave.approve' => 'Leave',
            'timesheet.submit' => 'Workforce',
            'timesheet.approve' => 'Workforce',
            'attendance.manage' => 'Workforce',
            'overtime.approve' => 'Workforce',
            'payroll.view' => 'Payroll',
            'payroll.configure' => 'Payroll',
            'payroll.calculate' => 'Payroll',
            'payroll.review' => 'Payroll',
            'payroll.approve' => 'Payroll',
            'payroll.post' => 'Payroll',
            'payroll.reverse' => 'Payroll',
            'payroll.export' => 'Payroll',
            'payslip.view' => 'Employee Self Service',
            'payslip.publish' => 'Payroll',
            'statutory.configure' => 'Statutory Compliance',
            'accounting.journal.post' => 'Accounting',
            'accounting.journal.reverse' => 'Accounting',
            'accounting.report.view' => 'Accounting',
            'analysis.configure' => 'Analytic Accounting',
            'budget.manage' => 'Budgeting',
            'loan.manage' => 'Employee Benefits',
            'report.view' => 'Reporting',
            'import.manage' => 'Data Import',
            'export.manage' => 'Data Export',
            'payment.manage' => 'Bank Payments',
        ];

        $permissionModels = [];
        foreach ($permissions as $slug => $module) {
            $permissionModels[$slug] = Permission::query()->updateOrCreate(
                ['slug' => $slug],
                ['name' => str($slug)->replace('.', ' ')->title()->toString(), 'module' => $module]
            );
        }

        $roles = [
            'super_admin' => array_keys($permissions),
            'payroll_admin' => ['employee.view', 'employee.salary.view', 'payroll.view', 'payroll.configure', 'payroll.calculate', 'payroll.review', 'payroll.approve', 'payroll.post', 'payroll.export', 'payslip.publish', 'statutory.configure', 'accounting.journal.post', 'accounting.report.view', 'analysis.configure', 'report.view', 'export.manage', 'import.manage', 'payment.manage', 'loan.manage'],
            'hr_manager' => ['employee.create', 'employee.view', 'employee.update', 'employee.salary.view', 'employee.salary.update', 'employee.bank.view', 'contract.manage', 'leave.apply', 'leave.approve', 'timesheet.approve', 'attendance.manage', 'overtime.approve', 'report.view'],
            'hr_officer' => ['employee.create', 'employee.view', 'employee.update', 'employee.bank.view', 'contract.manage', 'leave.apply', 'timesheet.approve', 'attendance.manage'],
            'finance_manager' => ['employee.view', 'payroll.view', 'payroll.review', 'payroll.approve', 'payroll.post', 'payroll.export', 'accounting.journal.post', 'accounting.journal.reverse', 'accounting.report.view', 'budget.manage', 'report.view', 'export.manage'],
            'supervisor' => ['employee.view', 'timesheet.approve', 'leave.approve', 'overtime.approve', 'report.view'],
            'employee' => ['payslip.view', 'timesheet.submit', 'leave.apply', 'attendance.manage'],
            'auditor' => ['payroll.view', 'report.view', 'audit.view', 'accounting.report.view'],
        ];

        $roleModels = [];
        foreach ($roles as $slug => $slugs) {
            $role = Role::query()->updateOrCreate(
                ['organization_id' => $org->id, 'slug' => $slug],
                ['name' => str($slug)->replace('_', ' ')->title()->toString(), 'description' => 'System role: '.$slug, 'is_system' => true]
            );
            $role->permissions()->sync(collect($slugs)->map(fn ($s) => $permissionModels[$s]->id)->all());
            $roleModels[$slug] = $role;
        }

        $users = [
            ['System Administrator', 'admin@acme.test', 'super_admin'],
            ['Payroll Administrator', 'payroll@acme.test', 'payroll_admin'],
            ['HR Manager', 'hr@acme.test', 'hr_manager'],
            ['Finance Manager', 'finance@acme.test', 'finance_manager'],
            ['Ama Mensah', 'ama.mensah@acme.test', 'employee'],
        ];

        foreach ($users as [$name, $email, $roleSlug]) {
            $user = User::query()->updateOrCreate(
                ['email' => $email],
                ['name' => $name, 'organization_id' => $org->id, 'password' => 'Password@123', 'email_verified_at' => now(), 'is_active' => true, 'phone' => '+233200000000']
            );
            $user->organizations()->syncWithoutDetaching([$org->id => ['is_default' => true, 'status' => 'active']]);
            $user->roles()->syncWithoutDetaching([$roleModels[$roleSlug]->id => ['organization_id' => $org->id]]);
        }

        $employeeUser = User::query()->where('email', 'ama.mensah@acme.test')->first();
        Employee::query()->where('organization_id', $org->id)->where('employee_number', 'EMP001')->update(['user_id' => $employeeUser->id]);
    }
}
