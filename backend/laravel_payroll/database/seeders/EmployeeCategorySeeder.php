<?php

namespace Database\Seeders;

use App\Models\Business;
use App\Models\EmployeeCategory;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class EmployeeCategorySeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Business::query()->orderBy('id')->firstOrFail();

        foreach ($this->loadSeedData('employee_categories.json') as $row) {
            EmployeeCategory::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'description' => $row['description'] ?? null,
                    'is_timesheet_based' => $row['is_timesheet_based'] ?? false,
                    'is_active' => $row['is_active'] ?? true,
                    'sort_order' => $row['sort_order'] ?? 0,
                ]
            );
        }
    }
}
