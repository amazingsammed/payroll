<?php

use App\Models\Account;
use App\Models\AnalysisCode;
use App\Models\Business;
use App\Models\Employee;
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
        ->and(PayrollGroup::query()->where('code', 'MONTHLY')->exists())->toBeTrue();

    $admin = User::query()->where('email', 'admin@samtech.com')->firstOrFail();

    expect($admin->is_active)->toBeTrue()
        ->and($admin->businesses()->whereKey($org->id)->exists())->toBeTrue()
        ->and($admin->rolesForBusiness($org->id)->pluck('slug')->all())->toContain('super_admin')
        ->and($admin->hasPermission('payroll.calculate', $org->id))->toBeTrue();
});

it('seeds the default data idempotently and without payroll demo records', function () {
    $this->seed(DatabaseSeeder::class);

    $counts = [
        'businesses' => Business::query()->count(),
        'accounts' => Account::query()->count(),
        'analysis_codes' => AnalysisCode::query()->count(),
        'payroll_groups' => PayrollGroup::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ];

    $this->seed(DatabaseSeeder::class);

    expect([
        'businesses' => Business::query()->count(),
        'accounts' => Account::query()->count(),
        'analysis_codes' => AnalysisCode::query()->count(),
        'payroll_groups' => PayrollGroup::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ])->toBe($counts)
        ->and(Employee::query()->count())->toBe(0);
});
