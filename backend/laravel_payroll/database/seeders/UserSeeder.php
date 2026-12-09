<?php

namespace Database\Seeders;

use App\Models\Employee;
use App\Models\Organization;
use App\Models\Role;
use App\Models\User;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class UserSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Organization::query()->orderBy('id')->firstOrFail();

        $roleIds = Role::query()
            ->where('organization_id', $org->id)
            ->pluck('id', 'slug');

        foreach ($this->loadSeedData('users.json') as $row) {
            $user = User::query()->updateOrCreate(
                ['email' => $row['email']],
                Arr::except($row, ['email', 'role']) + ['organization_id' => $org->id]
            );

            $user->organizations()->syncWithoutDetaching([
                $org->id => ['is_default' => true, 'status' => 'active'],
            ]);

            if (isset($roleIds[$row['role']])) {
                $user->roles()->syncWithoutDetaching([
                    $roleIds[$row['role']] => ['organization_id' => $org->id],
                ]);
            }
        }

        $employeeUser = User::query()->where('email', 'ama.mensah@samtech.com')->first();

        if ($employeeUser) {
            Employee::query()
                ->where('organization_id', $org->id)
                ->where('employee_number', 'EMP001')
                ->update(['user_id' => $employeeUser->id]);
        }
    }
}
