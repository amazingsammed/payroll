<?php

use App\Models\Branch;
use App\Models\Business;
use App\Models\Department;
use App\Models\Employee;
use App\Models\PayrollGroup;
use App\Models\SalaryGrade;
use Database\Seeders\PayrollDemoSeeder;
use Database\Seeders\StatutorySeeder;

beforeEach(function () {
    $this->seed(StatutorySeeder::class);
    $this->seed(PayrollDemoSeeder::class);

    $response = $this->postJson('/api/v1/auth/login', [
        'email' => 'admin@samtech.com',
        'password' => 'Password@123',
    ])->assertOk();
    app('auth')->forgetGuards();

    $this->headers = [
        'Authorization' => 'Bearer '.$response->json('data.token'),
        'X-Business-Id' => (string) Business::query()->firstOrFail()->id,
    ];
});

it('lists and manages analysis lookup codes and dimensions', function () {
    $codes = $this->withHeaders($this->headers)
        ->getJson('/api/v1/analysis-codes')
        ->assertOk()
        ->json('data');

    expect(collect($codes)->pluck('code'))->toContain(
        'employee_type',
        'employee_category',
        'department',
        'branch',
        'marital_status',
        'section',
        'rank_class',
        'trade_union',
        'bank',
    );

    $employeeType = collect($codes)->firstWhere('code', 'employee_type');
    expect($employeeType['dimensions'])->not->toBeEmpty();

    $code = $this->withHeaders($this->headers)
        ->postJson('/api/v1/analysis-codes', ['code' => 'test_lookup', 'name' => 'Test Lookup'])
        ->assertCreated()
        ->json('data');

    $dimension = $this->withHeaders($this->headers)
        ->postJson("/api/v1/analysis-codes/{$code['id']}/dimensions", ['code' => 'one', 'name' => 'Option One'])
        ->assertCreated()
        ->json('data');

    $this->withHeaders($this->headers)
        ->putJson("/api/v1/analysis-code-dimensions/{$dimension['id']}", ['name' => 'Option One Updated'])
        ->assertOk()
        ->assertJsonPath('data.name', 'Option One Updated');

    $this->withHeaders($this->headers)
        ->deleteJson("/api/v1/analysis-codes/{$code['id']}")
        ->assertOk();
});

it('manages salary grades and derives employee basic salary from the grade step', function () {
    $grade = $this->withHeaders($this->headers)
        ->postJson('/api/v1/salary-grades', [
            'code' => 'T1',
            'name' => 'Test Grade',
            'steps' => [
                ['number' => 1, 'monthly_basic' => 1000],
                ['number' => 2, 'monthly_basic' => 1250],
            ],
        ])
        ->assertCreated()
        ->json('data');

    expect($grade['steps'])->toHaveCount(2)
        ->and($grade['minimum_basic'])->toEqual(1000)
        ->and($grade['maximum_basic'])->toEqual(1250);

    $employee = $this->withHeaders($this->headers)
        ->postJson('/api/v1/employees', validEmployeePayload([
            'employee_number' => 'TST001',
            'first_name' => 'Test',
            'last_name' => 'Person',
            'employment_date' => '2026-01-01',
            'salary_grade_id' => $grade['id'],
            'salary_step' => 2,
        ]))
        ->assertCreated()
        ->json('data');

    expect($employee['employment']['grade']['name'])->toBe('Test Grade')
        ->and($employee['employment']['step']['step_number'])->toBe(2)
        ->and((float) $employee['current_salary']['basic_salary'])->toEqual(1250.0);
});

it('stores the extended employee profile fields used by the register form', function () {
    $employee = $this->withHeaders($this->headers)
        ->postJson('/api/v1/employees', validEmployeePayload([
            'employee_number' => 'TST002',
            'first_name' => 'Extended',
            'last_name' => 'Profile',
            'employment_date' => '2026-02-01',
            'confirmation_date' => '2026-08-01',
            'exit_date' => '2027-01-31',
            'marital_status' => 'Married',
            'number_of_children' => 3,
            'section' => 'Finance',
            'rank_class' => 'Class II',
            'trade_union' => 'UNICOF',
            'bank_name' => 'Ecobank Ghana',
            'bank_account_number' => '0123456789',
        ]))
        ->assertCreated()
        ->json('data');

    expect($employee['employee_code'])->toBe('TST002')
        ->and($employee['trade_union'])->toBe('UNICOF')
        ->and($employee['marital_status'])->toBe('Married')
        ->and($employee['number_of_children'])->toBe(3)
        ->and($employee['section'])->toBe('Finance')
        ->and($employee['rank_class'])->toBe('Class II')
        ->and($employee['employment']['date_engaged'])->toBe('2026-02-01')
        ->and($employee['employment']['date_confirmed'])->toBe('2026-08-01')
        ->and($employee['employment']['date_terminated'])->toBe('2027-01-31')
        ->and($employee['banking']['bank'])->toBe('Ecobank Ghana');
});

it('updates the employee profile fields used by the edit form', function () {
    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();

    $updated = $this->withHeaders($this->headers)
        ->putJson("/api/v1/employees/{$employee->id}", validEmployeePayload([
            'employee_number' => 'EMP001',
            'first_name' => 'Ama',
            'last_name' => 'Mensah',
            'date_of_birth' => '1988-05-14',
            'gender' => 'female',
            'marital_status' => 'Married',
            'trade_union' => 'TUC',
            'section' => 'Human Resources',
            'bank_account_number' => '9999999999',
        ]))
        ->assertOk()
        ->json('data');

    expect($updated['trade_union'])->toBe('TUC')
        ->and($updated['section'])->toBe('Human Resources')
        ->and($updated['date_of_birth'])->toBe('1988-05-14')
        ->and($updated['banking']['bank_account_number'])->toBe('9999999999');
});

it('manages employee categories and their timesheet basis', function () {
    $category = $this->withHeaders($this->headers)
        ->postJson('/api/v1/employee-categories', [
            'code' => 'shift_worker',
            'name' => 'Shift Worker',
            'description' => 'Paid from approved timesheet hours.',
            'is_timesheet_based' => true,
            'is_active' => true,
            'sort_order' => 200,
        ])
        ->assertCreated()
        ->json('data');

    expect($category['code'])->toBe('shift_worker')
        ->and($category['is_timesheet_based'])->toBeTrue();

    $updated = $this->withHeaders($this->headers)
        ->putJson("/api/v1/employee-categories/{$category['id']}", [
            'name' => 'Shift Worker (Monthly)',
            'is_timesheet_based' => false,
        ])
        ->assertOk()
        ->json('data');

    expect($updated['name'])->toBe('Shift Worker (Monthly)')
        ->and($updated['is_timesheet_based'])->toBeFalse();
});

it('creates and amends a draft statutory version', function () {
    $created = $this->withHeaders($this->headers)
        ->postJson('/api/v1/statutory/rule-sets', [
            'code' => 'GH-TEST-2027',
            'name' => 'Test statutory 2027',
            'effective_from' => '2027-01-01',
            'effective_to' => '2027-12-31',
            'brackets' => [
                ['sequence' => 1, 'lower_bound' => 0, 'upper_bound' => null, 'rate' => 0, 'employee_category' => 'all'],
            ],
            'pension' => ['employee_rate' => 5.5, 'employer_rate' => 13, 'insurable_earnings_min' => 0],
            'bonus' => ['qualifying_percent_of_annual_basic' => 15, 'bonus_tax_rate' => 5],
            'overtime' => [['category' => 'all', 'name' => 'Default', 'multiplier' => 1.5, 'tax_treatment' => 'marginal']],
            'casual' => ['name' => 'Casual withholding', 'withholding_rate' => 5],
        ])
        ->assertCreated()
        ->json('data');

    expect($created['status'])->toBe('draft')
        ->and($created['tax_brackets'])->toHaveCount(1);

    $updated = $this->withHeaders($this->headers)
        ->putJson("/api/v1/statutory/rule-sets/{$created['id']}", [
            'name' => 'Test statutory 2027 amended',
            'brackets' => [
                ['sequence' => 1, 'lower_bound' => 0, 'upper_bound' => 1000, 'rate' => 0, 'employee_category' => 'all'],
                ['sequence' => 2, 'lower_bound' => 1000, 'upper_bound' => null, 'rate' => 20, 'employee_category' => 'all'],
            ],
        ])
        ->assertOk()
        ->json('data');

    expect($updated['name'])->toBe('Test statutory 2027 amended')
        ->and($updated['tax_brackets'])->toHaveCount(2);
});

function validEmployeePayload(array $overrides = []): array
{
    $org = Business::query()->firstOrFail();

    return array_merge([
        'employee_number' => 'TST000',
        'first_name' => 'Test',
        'last_name' => 'Employee',
        'date_of_birth' => '1990-01-01',
        'gender' => 'male',
        'nationality' => 'Ghanaian',
        'marital_status' => 'Single',
        'number_of_children' => 0,
        'section' => 'Finance',
        'rank_class' => 'Officer',
        'trade_union' => 'None',
        'residential_address' => 'Accra, Ghana',
        'phone' => '+233200000099',
        'email' => 'test.employee@example.com',
        'employment_date' => '2026-01-01',
        'employment_status' => 'active',
        'employment_type' => 'permanent',
        'contract_type' => 'indefinite',
        'job_title' => 'Accountant',
        'department_id' => Department::query()->where('bus_id', $org->id)->value('id'),
        'branch_id' => Branch::query()->where('bus_id', $org->id)->value('id'),
        'payroll_group_id' => PayrollGroup::query()->where('bus_id', $org->id)->value('id'),
        'employee_category' => 'junior',
        'tin' => 'P000000099',
        'ssnit_number' => 'SSNIT000099',
        'bank_name' => 'Ecobank Ghana',
        'bank_account_name' => 'Test Employee',
        'bank_account_number' => '0123456799',
        'payment_method' => 'bank',
        'salary_grade_id' => SalaryGrade::query()->where('bus_id', $org->id)->value('id'),
        'salary_step' => 1,
    ], $overrides);
}
