<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class DeductionType extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'employee_categories' => 'array',
            'start_date' => 'date',
            'end_date' => 'date',
            'effective_from' => 'date',
            'effective_to' => 'date',
            'is_taxable' => 'boolean',
            'is_pensionable' => 'boolean',
            'is_statutory' => 'boolean',
            'is_recurring' => 'boolean',
            'affects_net_pay' => 'boolean',
            'is_infinite' => 'boolean',
            'is_active' => 'boolean',
        ];
    }

    protected $appends = ['account_code'];

    public function account()
    {
        return $this->belongsTo(Account::class);
    }

    public function getAccountCodeAttribute(): ?string
    {
        return $this->account?->code;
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
