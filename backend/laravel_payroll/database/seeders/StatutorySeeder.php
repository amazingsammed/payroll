<?php

namespace Database\Seeders;

use App\Models\StatutoryRuleSet;
use Illuminate\Database\Seeder;

class StatutorySeeder extends Seeder
{
    public function run(): void
    {
        $this->seed2025();
        $this->seed2026();
    }

    private function seed2025(): void
    {
        $ruleSet = StatutoryRuleSet::query()->updateOrCreate(
            ['code' => 'GH-PAYE-2025'],
            [
                'country_code' => 'GH',
                'name' => 'Ghana PAYE and SSNIT 2025',
                'effective_from' => '2025-01-01',
                'effective_to' => '2026-08-31',
                'status' => 'active',
                'is_default' => false,
                'description' => 'Historical schedule retained for reproducible payroll of periods before September 2026.',
            ]
        );

        $band2025 = [
            [1, 0, 500, 0],
            [2, 500, 600, 5],
            [3, 600, 730, 10],
            [4, 730, 3630, 17.5],
            [5, 3630, 19630, 25],
            [6, 19630, 50000, 30],
            [7, 50000, null, 35],
        ];

        $this->writeBrackets($ruleSet, $band2025);
        $this->writeCommonRules($ruleSet, 587.80, 60000);
    }

    private function seed2026(): void
    {
        $ruleSet = StatutoryRuleSet::query()->updateOrCreate(
            ['code' => 'GH-PAYE-2026-09'],
            [
                'country_code' => 'GH',
                'name' => 'Ghana PAYE and SSNIT 2026 (effective 1 September 2026)',
                'effective_from' => '2026-09-01',
                'effective_to' => null,
                'status' => 'active',
                'is_default' => true,
                'description' => 'Resident monthly PAYE bands per the 2026 GRA schedule, three-tier SSNIT and qualifying bonus rules.',
            ]
        );

        $bands = [
            [1, 0, 588, 0],
            [2, 588, 668, 5],
            [3, 668, 768, 10],
            [4, 768, 3668, 17.5],
            [5, 3668, 19668, 25],
            [6, 19668, 50000, 30],
            [7, 50000, null, 35],
        ];

        $this->writeBrackets($ruleSet, $bands);
        $this->writeCommonRules($ruleSet, 587.80, 69000);
    }

    private function writeBrackets(StatutoryRuleSet $ruleSet, array $bands): void
    {
        $ruleSet->taxBrackets()->delete();

        foreach ($bands as [$sequence, $lower, $upper, $rate]) {
            $ruleSet->taxBrackets()->create([
                'sequence' => $sequence,
                'lower_bound' => $lower,
                'upper_bound' => $upper,
                'rate' => $rate,
                'description' => $upper === null ? 'Above '.$lower : $lower.' - '.$upper,
                'employee_category' => 'all',
            ]);
        }

        $ruleSet->taxBrackets()->create([
            'sequence' => 1,
            'lower_bound' => 0,
            'upper_bound' => null,
            'rate' => 20,
            'description' => 'Non-resident individual flat rate',
            'employee_category' => 'non_resident',
        ]);
    }

    private function writeCommonRules(StatutoryRuleSet $ruleSet, float $insurableMin, float $insurableMax): void
    {
        $ruleSet->pensionRules()->delete();
        $ruleSet->pensionRules()->create([
            'name' => 'SSNIT three-tier pension',
            'scheme_code' => 'SSNIT',
            'employee_rate' => 5.5,
            'employer_rate' => 13,
            'tier1_rate' => 13.5,
            'tier2_rate' => 5,
            'tier3_max_rate' => 16.5,
            'insurable_earnings_min' => $insurableMin,
            'insurable_earnings_max' => $insurableMax,
            'employee_tier1_rate' => 0.5,
            'employee_tier2_rate' => 5,
            'is_active' => true,
        ]);

        $ruleSet->bonusRule()->delete();
        $ruleSet->bonusRule()->create([
            'qualifying_percent_of_annual_basic' => 15,
            'bonus_tax_rate' => 5,
            'excess_treatment' => 'marginal',
            'is_active' => true,
        ]);

        $ruleSet->overtimeRules()->delete();
        $ruleSet->overtimeRules()->createMany([
            ['category' => 'junior', 'name' => 'Junior staff overtime (special 5% rate)', 'multiplier' => 1.5, 'tax_treatment' => 'special', 'special_tax_rate' => 5, 'income_threshold' => null],
            ['category' => 'senior', 'name' => 'Senior staff overtime (marginal rates)', 'multiplier' => 1.5, 'tax_treatment' => 'marginal', 'special_tax_rate' => null, 'income_threshold' => null],
            ['category' => 'all', 'name' => 'Default overtime treatment', 'multiplier' => 1.5, 'tax_treatment' => 'marginal', 'special_tax_rate' => null, 'income_threshold' => null],
        ]);

        $ruleSet->casualWorkerRule()->delete();
        $ruleSet->casualWorkerRule()->create([
            'name' => 'Casual worker withholding',
            'withholding_rate' => 5,
            'daily_threshold' => null,
            'is_final_tax' => true,
            'is_active' => true,
        ]);
    }
}
