<?php

namespace Database\Seeders;

use App\Models\Branch;
use App\Models\Business;
use App\Models\LegalEntity;
use App\Models\PayrollGroup;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class PayrollGroupSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        foreach ($this->loadSeedData('payroll_groups.json') as $row) {
            $org = Business::query()->where('code', $row['business'])->firstOrFail();
            $entity = LegalEntity::query()->where('bus_id', $org->id)->where('code', $row['legal_entity'])->first();
            $branch = Branch::query()->where('bus_id', $org->id)->where('code', $row['branch'])->first();

            PayrollGroup::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                [
                    'legal_entity_id' => $entity?->id,
                    'branch_id' => $branch?->id,
                    'name' => $row['name'],
                    'frequency' => $row['frequency'] ?? 'monthly',
                    'currency' => $row['currency'] ?? 'GHS',
                    'payment_day' => $row['payment_day'] ?? 28,
                    'employee_selection_rule' => $row['employee_selection_rule'] ?? 'all',
                    'selection_filters' => $row['selection_filters'] ?? null,
                    'status' => $row['status'] ?? 'active',
                ]
            );
        }
    }
}
