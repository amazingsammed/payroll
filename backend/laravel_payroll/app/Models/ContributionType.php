<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class ContributionType extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'effective_from' => 'date',
            'effective_to' => 'date',
            'is_statutory' => 'boolean',
            'is_pensionable' => 'boolean',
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
