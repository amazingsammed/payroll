<?php

namespace App\Models;

class TaxBracket extends BaseModel
{
    public function ruleSet()
    {
        return $this->belongsTo(StatutoryRuleSet::class, 'statutory_rule_set_id');
    }
}
