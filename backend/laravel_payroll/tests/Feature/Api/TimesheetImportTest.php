<?php

use App\Models\Business;
use App\Models\Employee;
use App\Models\Timesheet;
use Database\Seeders\PayrollDemoSeeder;
use Database\Seeders\StatutorySeeder;
use Illuminate\Http\UploadedFile;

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

it('downloads an Excel timesheet template', function () {
    $response = $this->withHeaders($this->headers)
        ->get('/api/v1/timesheets/template')
        ->assertOk();

    expect($response->headers->get('content-type'))->toContain('spreadsheetml');
});

it('imports a timesheet file in the Dart model format', function () {
    $csv = implode("\n", [
        'employee_number,date,entry_time,exit_time,break_minutes,type',
        'EMP001,2026-12-01,08:00,17:00,60,worked',
        'EMP001,2026-12-02,,,0,paid_leave',
    ]);

    $file = UploadedFile::fake()->createWithContent('timesheets.csv', $csv);

    $response = $this->withHeaders($this->headers)
        ->post('/api/v1/timesheets/import', ['file' => $file])
        ->assertOk();

    expect($response->json('data.imported'))->toBe(1)
        ->and($response->json('data.rows'))->toBe(2)
        ->and($response->json('data.failed'))->toBe(0);

    $employee = Employee::query()->where('employee_number', 'EMP001')->firstOrFail();
    $timesheet = Timesheet::query()
        ->where('employee_id', $employee->id)
        ->whereDate('week_start', '2026-11-30')
        ->with('lines')
        ->firstOrFail();

    expect($timesheet->lines)->toHaveCount(2)
        ->and((float) $timesheet->total_normal_hours)->toBe(8.0)
        ->and($timesheet->lines->pluck('day_type')->sort()->values()->all())->toBe(['paid_leave', 'worked']);
});

it('creates a manual timesheet using entry and exit times', function () {
    $employee = Employee::query()->where('employee_number', 'EMP002')->firstOrFail();

    $response = $this->withHeaders($this->headers)
        ->postJson('/api/v1/timesheets', [
            'employee_id' => $employee->id,
            'lines' => [
                ['date' => '2026-12-08', 'entry_time' => '08:00', 'exit_time' => '19:00', 'break_minutes' => 60, 'type' => 'worked'],
                ['date' => '2026-12-09', 'type' => 'unpaid_leave'],
            ],
        ])
        ->assertCreated();

    expect((float) $response->json('data.total_normal_hours'))->toBe(8.0)
        ->and((float) $response->json('data.total_overtime_hours'))->toBe(2.0)
        ->and($response->json('data.week_start'))->toBe('2026-12-07')
        ->and($response->json('data.lines.0.day_type'))->toBe('worked')
        ->and($response->json('data.lines.1.day_type'))->toBe('unpaid_leave');
});
