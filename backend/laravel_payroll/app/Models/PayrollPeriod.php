<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class PayrollPeriod extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'start_date' => 'date',
            'end_date' => 'date',
            'payment_date' => 'date',
            'settings' => 'array',
        ];
    }

    public function payrollGroup()
    {
        return $this->belongsTo(PayrollGroup::class);
    }

    public function runs()
    {
        return $this->hasMany(PayrollRun::class);
    }

    public function statutoryRuleSet()
    {
        return $this->belongsTo(StatutoryRuleSet::class);
    }
}
