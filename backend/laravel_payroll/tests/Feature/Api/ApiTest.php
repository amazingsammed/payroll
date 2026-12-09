<?php

use App\Models\Employee;
use App\Models\Journal;
use App\Models\LeaveApplication;
use App\Models\LeaveType;
use App\Models\Organization;
use App\Models\PayrollRun;
use App\Models\Payslip;
use App\Models\Timesheet;
use App\Models\User;
use Database\Seeders\PayrollDemoSeeder;
use Database\Seeders\StatutorySeeder;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Hash;

beforeEach(function () {
    $this->seed(StatutorySeeder::class);
    $this->seed(PayrollDemoSeeder::class);

    $this->org = Organization::query()->firstOrFail();
});

function apiLogin($test, string $email = 'admin@samtech.com', string $password = 'Password@123'): array
{
    $response = $test->postJson('/api/v1/auth/login', ['email' => $email, 'password' => $password])->assertOk();
    app('auth')->forgetGuards();

    return [$response->json('data.token'), $response->json('data.user')];
}

it('authenticates a user and returns roles and permissions', function () {
    [$token, $user] = apiLogin($this);

    expect($token)->toBeString()
        ->and($user['email'])->toBe('admin@samtech.com')
        ->and($user['permissions'])->toContain('payroll.calculate')
        ->and($user['roles'][0]['slug'])->toBe('super_admin');
});

it('lists employees with salary data only for authorised users', function () {
    [$token] = apiLogin($this);

    $response = $this->withToken($token)
        ->withHeader('X-Organization-Id', (string) $this->org->id)
        ->getJson('/api/v1/employees')
        ->assertOk();

    expect($response->json('data'))->toHaveCount(10)
        ->and($response->json('data.0.current_salary'))->not->toBeNull();

    [$employeeToken] = apiLogin($this, 'ama.mensah@samtech.com');

    $other = $this->withToken($employeeToken)
        ->withHeader('X-Organization-Id', (string) $this->org->id)
        ->getJson('/api/v1/employees')
        ->assertForbidden();

    $own = $this->withToken($employeeToken)
        ->withHeader('X-Organization-Id', (string) $this->org->id)
        ->getJson('/api/v1/me/employee')
        ->assertOk();

    expect($own->json('data.employee_number'))->toBe('EMP001');
});

it('calculates, approves, posts and payslips a payroll through the API', function () {
    [$token] = apiLogin($this);
    $headers = ['Authorization' => 'Bearer '.$token, 'X-Organization-Id' => (string) $this->org->id];

    $runId = PayrollRun::query()->value('id');

    $this->withHeaders($headers)->postJson("/api/v1/payroll-runs/{$runId}/calculate")
        ->assertOk()
        ->assertJsonPath('data.status', 'calculated');

    $this->withHeaders($headers)->postJson("/api/v1/payroll-runs/{$runId}/validate")
        ->assertOk()
        ->assertJsonPath('data.valid', true);

    $this->withHeaders($headers)->postJson("/api/v1/payroll-runs/{$runId}/submit")->assertOk();
    $this->withHeaders($headers)->postJson("/api/v1/payroll-runs/{$runId}/approve")->assertOk();
    $this->withHeaders($headers)->postJson("/api/v1/payroll-runs/{$runId}/post")
        ->assertOk()
        ->assertJsonPath('data.status', 'posted');

    $journal = Journal::query()->where('source_id', $runId)->firstOrFail();
    expect($journal->status)->toBe('posted')
        ->and($journal->total_debit)->toBe($journal->total_credit);

    $payslip = Payslip::query()->firstOrFail();
    $this->withHeaders($headers)->get("/api/v1/payslips/{$payslip->id}/pdf")->assertOk();
});

it('returns organization meta including job grades for employee forms', function () {
    [$token] = apiLogin($this);

    $response = $this->withToken($token)
        ->withHeader('X-Organization-Id', (string) $this->org->id)
        ->getJson('/api/v1/organization/meta')
        ->assertOk();

    $jobGrades = $response->json('data.job_grades');

    expect($jobGrades)->toBeArray()->not->toBeEmpty()
        ->and($jobGrades[0])->toHaveKeys(['id', 'name']);
});

it('enforces organization isolation for multi-company access', function () {
    $otherOrg = Organization::query()->create([
        'name' => 'Other Ghana Ltd',
        'code' => 'OTHER',
        'slug' => 'other',
        'country_code' => 'GH',
        'base_currency' => 'GHS',
        'status' => 'active',
    ]);

    $user = User::query()->create([
        'name' => 'Other Admin',
        'email' => 'other@example.test',
        'password' => Hash::make('Password@123'),
        'organization_id' => $otherOrg->id,
        'is_active' => true,
        'email_verified_at' => now(),
    ]);
    $user->organizations()->attach($otherOrg->id, ['is_default' => true, 'status' => 'active']);

    [$token] = apiLogin($this, 'other@example.test');

    $this->withToken($token)
        ->withHeader('X-Organization-Id', (string) $this->org->id)
        ->getJson('/api/v1/employees')
        ->assertForbidden();
});

it('submits and approves a timesheet and leave application', function () {
    [$token] = apiLogin($this, 'ama.mensah@samtech.com');
    $headers = ['Authorization' => 'Bearer '.$token, 'X-Organization-Id' => (string) $this->org->id];

    $this->withHeaders($headers)->postJson('/api/v1/timesheets', [
        'week_start' => '2026-12-01',
        'week_end' => '2026-12-07',
        'lines' => [
            ['work_date' => '2026-12-01', 'normal_hours' => 8, 'overtime_hours' => 1],
            ['work_date' => '2026-12-02', 'normal_hours' => 8, 'overtime_hours' => 0],
        ],
    ])->assertCreated();

    $timesheetId = Timesheet::query()->value('id');
    $this->withHeaders($headers)->postJson("/api/v1/timesheets/{$timesheetId}/submit")->assertOk();

    [$adminToken] = apiLogin($this);
    $this->withHeaders(['Authorization' => 'Bearer '.$adminToken, 'X-Organization-Id' => (string) $this->org->id])
        ->postJson("/api/v1/timesheets/{$timesheetId}/approve")
        ->assertOk();

    $leaveTypeId = LeaveType::query()->where('code', 'ANNUAL')->value('id');

    app('auth')->forgetGuards();
    $this->withHeaders($headers)->postJson('/api/v1/leave/applications', [
        'leave_type_id' => $leaveTypeId,
        'start_date' => '2026-12-14',
        'end_date' => '2026-12-16',
        'reason' => 'Family event',
    ])->assertCreated();

    $leaveId = LeaveApplication::query()->value('id');
    app('auth')->forgetGuards();
    $this->withHeaders(['Authorization' => 'Bearer '.$adminToken, 'X-Organization-Id' => (string) $this->org->id])
        ->postJson("/api/v1/leave/applications/{$leaveId}/approve")
        ->assertOk();

    expect(LeaveApplication::query()->find($leaveId)->status)->toBe('approved');
});

it('imports employees through the validation and commit workflow', function () {
    [$token] = apiLogin($this);
    $headers = ['Authorization' => 'Bearer '.$token, 'X-Organization-Id' => (string) $this->org->id];

    $csv = implode("\n", [
        'employee_number,first_name,last_name,employment_date,department_code,branch_code,basic_salary,effective_from',
        'IMP001,Kofi,Import,2026-01-05,FIN,ACC,5000,2026-01-05',
        'IMP002,Ama,Import,2026-01-05,OPS,ACC,4200,2026-01-05',
    ]);

    $file = UploadedFile::fake()->createWithContent('employees.csv', $csv);

    $response = $this->withHeaders($headers)
        ->post('/api/v1/imports', [
            'type' => 'employees',
            'file' => $file,
        ], ['Accept' => 'application/json'])
        ->assertCreated();

    expect($response->json('data.rows_valid'))->toBe(2)
        ->and($response->json('data.rows_failed'))->toBe(0);

    $batchId = $response->json('data.batch.id');
    $this->withHeaders($headers)->postJson("/api/v1/imports/{$batchId}/commit")
        ->assertOk()
        ->assertJsonPath('data.imported', 2);

    expect(Employee::query()->where('employee_number', 'IMP001')->exists())->toBeTrue();
});
