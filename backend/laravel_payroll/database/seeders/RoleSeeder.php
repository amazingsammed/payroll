<?php

namespace Database\Seeders;

use App\Models\Organization;
use App\Models\Permission;
use App\Models\Role;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class RoleSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Organization::query()->orderBy('id')->firstOrFail();

        $permissionIds = Permission::query()->pluck('id', 'slug');

        foreach ($this->loadSeedData('roles.json') as $row) {
            $role = Role::query()->updateOrCreate(
                ['organization_id' => $org->id, 'slug' => $row['slug']],
                Arr::except($row, ['slug', 'permissions'])
            );

            $permissions = $row['permissions'];

            $role->permissions()->sync(
                $permissions === '*'
                    ? $permissionIds->values()->all()
                    : collect($permissions)
                        ->map(fn (string $permission) => $permissionIds[$permission] ?? null)
                        ->filter()
                        ->values()
                        ->all()
            );
        }
    }
}
