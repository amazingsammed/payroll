<?php

use App\Models\Account;
use App\Models\AnalysisCode;
use App\Models\Business;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeCategory;
use App\Models\PayrollGroup;
use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use Database\Seeders\DatabaseSeeder;

it('seeds businesses, permissions, roles and users by default', function () {
    $this->seed(DatabaseSeeder::class);

    $org = Business::query()->where('code', 'SammedPay')->firstOrFail();

    expect($org->name)->toBe('Sammed Tech')
        ->and($org->branches()->count())->toBeGreaterThan(0)
        ->and($org->legalEntities()->count())->toBeGreaterThan(0);

    expect(Permission::query()->count())->toBeGreaterThan(0)
        ->and(Role::query()->where('bus_id', $org->id)->count())->toBeGreaterThan(0)
        ->and(User::query()->count())->toBeGreaterThan(0);

    $accounts = Account::query()->get()->keyBy('code');

    expect($accounts->count())->toBeGreaterThan(20)
        ->and($accounts['5100']->parent_id)->toBe($accounts['5000']->id)
        ->and($accounts['1100']->parent_id)->toBe($accounts['1000']->id)
        ->and($accounts['5100']->is_group)->toBeFalse();

    $codes = AnalysisCode::query()->withCount('dimensions')->get()->keyBy('code');

    expect($codes->keys()->all())->toContain(
        'employee_type',
        'marital_status',
        'section',
        'rank_class',
        'bank',
        'qualification',
    );

    expect($codes['marital_status']->dimensions_count)->toBeGreaterThan(0)
        ->and($codes['bank']->dimensions_count)->toBeGreaterThan(5)
        ->and($codes['trade_union']->dimensions_count)->toBeGreaterThan(5)
        ->and(PayrollGroup::query()->where('code', 'MONTHLY')->exists())->toBeTrue();

    expect(Employee::query()->count())->toBe(20)
        ->and(Employee::query()->where('employee_number', 'EMP020')->exists())->toBeTrue()
        ->and(Employee::query()->where('employee_number', 'EMP001')->firstOrFail()->trade_union)->toBe('UNICOF')
        ->and(Employee::query()->where('employee_number', 'EMP001')->firstOrFail()->employee_category_id)->not->toBeNull();

    expect(EmployeeCategory::query()->where('code', 'casual')->firstOrFail()->is_timesheet_based)->toBeTrue()
        ->and(EmployeeCategory::query()->where('code', 'junior')->firstOrFail()->is_timesheet_based)->toBeFalse();

    expect(EarningType::query()->where('code', 'BASIC')->exists())->toBeTrue()
        ->and(EarningType::query()->count())->toBeGreaterThanOrEqual(16)
        ->and(DeductionType::query()->where('code', 'UNION')->exists())->toBeTrue()
        ->and(DeductionType::query()->count())->toBeGreaterThanOrEqual(11);

    $admin = User::query()->where('email', 'admin@samtech.com')->firstOrFail();

    expect($admin->is_active)->toBeTrue()
        ->and($admin->businesses()->whereKey($org->id)->exists())->toBeTrue()
        ->and($admin->rolesForBusiness($org->id)->pluck('slug')->all())->toContain('super_admin')
        ->and($admin->hasPermission('payroll.calculate', $org->id))->toBeTrue();
});

it('seeds the default data idempotently', function () {
    $this->seed(DatabaseSeeder::class);

    $counts = [
        'businesses' => Business::query()->count(),
        'accounts' => Account::query()->count(),
        'analysis_codes' => AnalysisCode::query()->count(),
        'employee_categories' => EmployeeCategory::query()->count(),
        'earning_types' => EarningType::query()->count(),
        'deduction_types' => DeductionType::query()->count(),
        'payroll_groups' => PayrollGroup::query()->count(),
        'employees' => Employee::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ];

    $this->seed(DatabaseSeeder::class);

    expect([
        'businesses' => Business::query()->count(),
        'accounts' => Account::query()->count(),
        'analysis_codes' => AnalysisCode::query()->count(),
        'employee_categories' => EmployeeCategory::query()->count(),
        'earning_types' => EarningType::query()->count(),
        'deduction_types' => DeductionType::query()->count(),
        'payroll_groups' => PayrollGroup::query()->count(),
        'employees' => Employee::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ])->toBe($counts)
        ->and($counts['employees'])->toBe(20);
});
