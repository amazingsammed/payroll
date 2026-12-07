<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class Journal extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'journal_date' => 'date',
            'approved_at' => 'datetime',
            'posted_at' => 'datetime',
            'metadata' => 'array',
        ];
    }

    public function lines()
    {
        return $this->hasMany(JournalLine::class)->orderBy('line_number');
    }

    public function accountingPeriod()
    {
        return $this->belongsTo(AccountingPeriod::class);
    }

    public function source()
    {
        return $this->morphTo();
    }

    public function isBalanced(): bool
    {
        return \App\Support\Money::from($this->total_debit)->equals(\App\Support\Money::from($this->total_credit));
    }
}
