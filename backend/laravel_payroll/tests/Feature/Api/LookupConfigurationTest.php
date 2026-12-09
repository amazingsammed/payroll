<?php

use App\Models\Business;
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
        ->postJson('/api/v1/employees', [
            'employee_number' => 'TST001',
            'first_name' => 'Test',
            'last_name' => 'Person',
            'employment_date' => '2026-01-01',
            'salary_grade_id' => $grade['id'],
            'salary_step' => 2,
        ])
        ->assertCreated()
        ->json('data');

    expect($employee['employment']['grade']['name'])->toBe('Test Grade')
        ->and($employee['employment']['step']['step_number'])->toBe(2)
        ->and((float) $employee['current_salary']['basic_salary'])->toEqual(1250.0);
});

it('stores the extended employee profile fields used by the register form', function () {
    $employee = $this->withHeaders($this->headers)
        ->postJson('/api/v1/employees', [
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
            'bank_name' => 'Ecobank Ghana',
            'bank_account_number' => '0123456789',
        ])
        ->assertCreated()
        ->json('data');

    expect($employee['marital_status'])->toBe('Married')
        ->and($employee['number_of_children'])->toBe(3)
        ->and($employee['section'])->toBe('Finance')
        ->and($employee['rank_class'])->toBe('Class II')
        ->and($employee['employment']['date_engaged'])->toBe('2026-02-01')
        ->and($employee['employment']['date_confirmed'])->toBe('2026-08-01')
        ->and($employee['employment']['date_terminated'])->toBe('2027-01-31')
        ->and($employee['banking']['bank'])->toBe('Ecobank Ghana');
});
