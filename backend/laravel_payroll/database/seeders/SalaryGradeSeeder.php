<?php

namespace Database\Seeders;

use App\Models\Business;
use App\Models\SalaryGrade;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class SalaryGradeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Business::query()->orderBy('id')->firstOrFail();

        foreach ($this->loadSeedData('salary_grades.json') as $row) {
            SalaryGrade::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'steps' => $row['steps'],
                    'is_active' => $row['is_active'] ?? true,
                ]
            );
        }
    }
}
