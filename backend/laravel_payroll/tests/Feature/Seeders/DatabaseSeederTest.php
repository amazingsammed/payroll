<?php

use App\Models\Employee;
use App\Models\Organization;
use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use Database\Seeders\DatabaseSeeder;

it('seeds businesses, permissions, roles and users by default', function () {
    $this->seed(DatabaseSeeder::class);

    $org = Organization::query()->where('code', 'SammedPay')->firstOrFail();

    expect($org->name)->toBe('Sammed Tech')
        ->and($org->branches()->count())->toBeGreaterThan(0)
        ->and($org->legalEntities()->count())->toBeGreaterThan(0);

    expect(Permission::query()->count())->toBeGreaterThan(0)
        ->and(Role::query()->where('organization_id', $org->id)->count())->toBeGreaterThan(0)
        ->and(User::query()->count())->toBeGreaterThan(0);

    $admin = User::query()->where('email', 'admin@samtech.com')->firstOrFail();

    expect($admin->is_active)->toBeTrue()
        ->and($admin->organizations()->whereKey($org->id)->exists())->toBeTrue()
        ->and($admin->rolesForOrganization($org->id)->pluck('slug')->all())->toContain('super_admin')
        ->and($admin->hasPermission('payroll.calculate', $org->id))->toBeTrue();
});

it('seeds the default data idempotently and without payroll demo records', function () {
    $this->seed(DatabaseSeeder::class);

    $counts = [
        'organizations' => Organization::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ];

    $this->seed(DatabaseSeeder::class);

    expect([
        'organizations' => Organization::query()->count(),
        'permissions' => Permission::query()->count(),
        'roles' => Role::query()->count(),
        'users' => User::query()->count(),
    ])->toBe($counts)
        ->and(Employee::query()->count())->toBe(0);
});
