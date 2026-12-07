<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use Illuminate\Database\Eloquent\SoftDeletes;

class StatutoryRuleSet extends BaseModel
{
    use Auditable, SoftDeletes;

    protected function casts(): array
    {
        return [
            'effective_from' => 'date',
            'effective_to' => 'date',
            'is_default' => 'boolean',
            'activated_at' => 'datetime',
        ];
    }

    public function taxBrackets()
    {
        return $this->hasMany(TaxBracket::class)->orderBy('sequence');
    }

    public function pensionRules()
    {
        return $this->hasMany(PensionRule::class);
    }

    public function bonusRule()
    {
        return $this->hasOne(BonusRule::class);
    }

    public function overtimeRules()
    {
        return $this->hasMany(OvertimeRule::class);
    }

    public function casualWorkerRule()
    {
        return $this->hasOne(CasualWorkerRule::class);
    }

    public function isEffectiveOn(string $date): bool
    {
        return $this->effective_from->toDateString() <= $date
            && ($this->effective_to === null || $this->effective_to->toDateString() >= $date);
    }
}
