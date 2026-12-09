<?php

namespace Database\Seeders;

use App\Models\Account;
use App\Models\Business;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class ChartOfAccountSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Business::query()->orderBy('id')->firstOrFail();
        $accounts = [];

        foreach ($this->loadSeedData('chart_of_accounts.json') as $row) {
            $parentCode = $row['parent_code'] ?? null;

            $accounts[$row['code']] = Account::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'type' => $row['type'],
                    'normal_balance' => $row['normal_balance'] ?? 'debit',
                    'currency' => $row['currency'] ?? $org->base_currency ?? 'GHS',
                    'is_group' => $row['is_group'] ?? false,
                    'is_active' => $row['is_active'] ?? true,
                    'description' => $row['description'] ?? null,
                    'parent_id' => $parentCode
                        ? ($accounts[$parentCode]->id ?? Account::query()->where('bus_id', $org->id)->where('code', $parentCode)->value('id'))
                        : null,
                ]
            );
        }
    }
}
