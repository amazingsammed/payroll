<?php

namespace Database\Seeders;

use App\Models\Account;
use App\Models\Business;
use App\Models\EarningType;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class EarningTypeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Business::query()->orderBy('id')->firstOrFail();
        $accounts = Account::query()->where('bus_id', $org->id)->pluck('id', 'code');

        foreach ($this->loadSeedData('earning_types.json') as $row) {
            $data = array_merge([
                'amount' => 0,
                'percentage' => null,
                'frequency' => 'monthly',
                'is_taxable' => true,
                'is_pensionable' => false,
                'is_tier3_pensionable' => false,
                'include_in_gross' => true,
                'include_in_leave' => false,
                'include_in_overtime' => false,
                'is_basic' => false,
                'is_bonus' => false,
                'is_overtime' => false,
                'is_commission' => false,
                'is_casual' => false,
                'tax_treatment' => 'normal',
                'requires_approval' => false,
                'is_infinite' => false,
                'is_active' => true,
                'sort_order' => 0,
                'effective_from' => '2026-01-01',
            ], Arr::except($row, ['code', 'debit_account_code', 'credit_account_code']));

            $data['debit_account_id'] = isset($row['debit_account_code']) ? $accounts[$row['debit_account_code']] ?? null : null;
            $data['credit_account_id'] = isset($row['credit_account_code']) ? $accounts[$row['credit_account_code']] ?? null : null;
            $data['account_id'] = $data['debit_account_id'] ?? $data['credit_account_id'];

            EarningType::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                $data
            );
        }
    }
}
