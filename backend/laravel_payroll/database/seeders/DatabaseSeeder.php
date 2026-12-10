<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call([
            StatutorySeeder::class,
            BusinessSeeder::class,
            ChartOfAccountSeeder::class,
            AnalysisCodeSeeder::class,
            SalaryGradeSeeder::class,
            EmployeeCategorySeeder::class,
            ContributionTypeSeeder::class,
            EarningTypeSeeder::class,
            DeductionTypeSeeder::class,
            PayrollGroupSeeder::class,
            EmployeeSeeder::class,
            PermissionSeeder::class,
            RoleSeeder::class,
            UserSeeder::class,
        ]);
    }
}
