<?php

namespace Database\Seeders;

use App\Models\Permission;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class PermissionSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        foreach ($this->loadSeedData('permissions.json') as $permission) {
            Permission::query()->updateOrCreate(
                ['slug' => $permission['slug']],
                Arr::except($permission, ['slug'])
            );
        }
    }
}
