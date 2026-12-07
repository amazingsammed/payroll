<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class PayrollBudget extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['scenario' => 'array', 'approved_at' => 'datetime'];
    }

    public function lines()
    {
        return $this->hasMany(PayrollBudgetLine::class);
    }
}
