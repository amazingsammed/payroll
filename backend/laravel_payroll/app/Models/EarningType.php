<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class EarningType extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'employee_categories' => 'array',
            'employment_types' => 'array',
            'effective_from' => 'date',
            'effective_to' => 'date',
            'is_taxable' => 'boolean',
            'is_pensionable' => 'boolean',
            'is_tier3_pensionable' => 'boolean',
            'include_in_gross' => 'boolean',
            'include_in_leave' => 'boolean',
            'include_in_overtime' => 'boolean',
            'is_basic' => 'boolean',
            'is_bonus' => 'boolean',
            'is_overtime' => 'boolean',
            'is_commission' => 'boolean',
            'is_casual' => 'boolean',
            'requires_approval' => 'boolean',
            'is_active' => 'boolean',
        ];
    }

    public function debitAccount()
    {
        return $this->belongsTo(Account::class, 'debit_account_id');
    }

    public function creditAccount()
    {
        return $this->belongsTo(Account::class, 'credit_account_id');
    }
}
