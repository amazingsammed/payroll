<?php

use App\Models\Organization;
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
        'X-Organization-Id' => (string) Organization::query()->firstOrFail()->id,
    ];
});

it('lists and manages analysis lookup codes and dimensions', function () {
    $codes = $this->withHeaders($this->headers)
        ->getJson('/api/v1/analysis-codes')
        ->assertOk()
        ->json('data');

    expect(collect($codes)->pluck('code'))->toContain('employee_type', 'employee_category', 'department', 'branch');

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
