<?php

namespace Database\Seeders;

use App\Models\Business;
use App\Models\Employee;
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
        $org = Business::query()->orderBy('id')->firstOrFail();

        $roleIds = Role::query()
            ->where('bus_id', $org->id)
            ->pluck('id', 'slug');

        foreach ($this->loadSeedData('users.json') as $row) {
            $user = User::query()->updateOrCreate(
                ['email' => $row['email']],
                Arr::except($row, ['email', 'role']) + ['bus_id' => $org->id]
            );

            $user->businesses()->syncWithoutDetaching([
                $org->id => ['is_default' => true, 'status' => 'active'],
            ]);

            if (isset($roleIds[$row['role']])) {
                $user->roles()->syncWithoutDetaching([
                    $roleIds[$row['role']] => ['bus_id' => $org->id],
                ]);
            }
        }

        $employeeUser = User::query()->where('email', 'ama.mensah@samtech.com')->first();

        if ($employeeUser) {
            Employee::query()
                ->where('bus_id', $org->id)
                ->where('employee_number', 'EMP001')
                ->update(['user_id' => $employeeUser->id]);
        }
    }
}
