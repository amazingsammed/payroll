<?php

namespace Database\Seeders;

use App\Models\ContributionType;
use App\Models\Organization;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class ContributionTypeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Organization::query()->orderBy('id')->firstOrFail();

        foreach ($this->loadSeedData('contribution_types.json') as $row) {
            ContributionType::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'description' => $row['description'] ?? null,
                    'calculation_method' => $row['calculation_method'] ?? 'fixed',
                    'amount' => $row['amount'] ?? 0,
                    'percentage' => $row['percentage'] ?? null,
                    'frequency' => $row['frequency'] ?? 'monthly',
                    'is_statutory' => $row['is_statutory'] ?? false,
                    'is_pensionable' => $row['is_pensionable'] ?? false,
                    'priority' => $row['priority'] ?? 50,
                    'effective_from' => $row['effective_from'] ?? '2026-01-01',
                    'effective_to' => $row['effective_to'] ?? null,
                    'is_active' => $row['is_active'] ?? true,
                ]
            );
        }
    }
}
