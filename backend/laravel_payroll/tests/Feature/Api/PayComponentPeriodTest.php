<?php

use App\Models\ContributionType;
use App\Models\EarningType;
use App\Models\Employee;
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

it('creates payroll periods from code, name, start and end dates', function () {
    $response = $this->withHeaders($this->headers)
        ->postJson('/api/v1/payroll-periods', [
            'code' => '2027-01',
            'name' => 'January 2027',
            'start_date' => '2027-01-01',
            'end_date' => '2027-01-31',
        ])
        ->assertCreated();

    expect($response->json('data.name'))->toBe('January 2027')
        ->and($response->json('data.payment_date'))->toContain('2027-01-31')
        ->and($response->json('data.payroll_group_id'))->not->toBeNull()
        ->and($response->json('data.working_days'))->toBe(21);
});

it('manages contribution types and assigns them within a payroll period', function () {
    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();
    $type = ContributionType::query()->where('code', 'PROVIDENT')->firstOrFail();

    $this->withHeaders($this->headers)
        ->getJson('/api/v1/contribution-types')
        ->assertOk()
        ->assertJsonFragment(['code' => 'PROVIDENT']);

    $this->withHeaders($this->headers)
        ->postJson("/api/v1/employees/{$employee->id}/contributions", [
            'contribution_type_id' => $type->id,
            'percentage' => 5,
            'effective_from' => '2026-12-01',
            'effective_to' => '2026-12-31',
        ])
        ->assertCreated()
        ->assertJsonPath('data.contribution_type.code', 'PROVIDENT');

    $this->withHeaders($this->headers)
        ->getJson("/api/v1/employees/{$employee->id}/contributions")
        ->assertOk()
        ->assertJsonCount(1, 'data');

    $this->withHeaders($this->headers)
        ->postJson("/api/v1/employees/{$employee->id}/contributions", [
            'contribution_type_id' => $type->id,
            'percentage' => 5,
            'effective_from' => '2027-06-01',
            'effective_to' => '2027-06-30',
        ])
        ->assertStatus(422);
});

it('rejects employee earnings whose effective range is outside every payroll period', function () {
    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();
    $type = EarningType::query()->where('code', 'HOUSING')->firstOrFail();

    $this->withHeaders($this->headers)
        ->postJson("/api/v1/employees/{$employee->id}/earnings", [
            'earning_type_id' => $type->id,
            'amount' => 100,
            'effective_from' => '2027-06-01',
            'effective_to' => '2027-06-30',
        ])
        ->assertStatus(422);

    $this->withHeaders($this->headers)
        ->postJson("/api/v1/employees/{$employee->id}/earnings", [
            'earning_type_id' => $type->id,
            'amount' => 100,
            'effective_from' => '2026-12-01',
            'effective_to' => '2026-12-31',
        ])
        ->assertCreated();
});
