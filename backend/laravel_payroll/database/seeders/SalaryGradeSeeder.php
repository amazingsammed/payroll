<?php

namespace Database\Seeders;

use App\Models\Organization;
use App\Models\SalaryGrade;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class SalaryGradeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Organization::query()->orderBy('id')->firstOrFail();

        foreach ($this->loadSeedData('salary_grades.json') as $row) {
            SalaryGrade::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'steps' => $row['steps'],
                    'is_active' => $row['is_active'] ?? true,
                ]
            );
        }
    }
}
