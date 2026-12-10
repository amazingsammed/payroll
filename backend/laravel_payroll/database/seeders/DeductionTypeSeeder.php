<?php

namespace Database\Seeders;

use App\Models\Account;
use App\Models\Business;
use App\Models\DeductionType;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class DeductionTypeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Business::query()->orderBy('id')->firstOrFail();
        $accounts = Account::query()->where('bus_id', $org->id)->pluck('id', 'code');

        foreach ($this->loadSeedData('deduction_types.json') as $row) {
            $data = array_merge([
                'amount' => 0,
                'percentage' => null,
                'max_amount' => null,
                'min_amount' => null,
                'priority' => 100,
                'is_taxable' => false,
                'is_pensionable' => false,
                'is_statutory' => false,
                'is_recurring' => true,
                'affects_net_pay' => true,
                'is_infinite' => false,
                'is_active' => true,
                'effective_from' => '2026-01-01',
            ], Arr::except($row, ['code', 'debit_account_code', 'credit_account_code']));

            $data['debit_account_id'] = isset($row['debit_account_code']) ? $accounts[$row['debit_account_code']] ?? null : null;
            $data['credit_account_id'] = isset($row['credit_account_code']) ? $accounts[$row['credit_account_code']] ?? null : null;
            $data['account_id'] = $data['credit_account_id'] ?? $data['debit_account_id'];

            DeductionType::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                $data
            );
        }
    }
}
