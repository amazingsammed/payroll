<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class PayrollInput extends BaseModel
{
    use Auditable, BelongsToOrganization;

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }

    public function period()
    {
        return $this->belongsTo(PayrollPeriod::class, 'payroll_period_id');
    }

    public function earningType()
    {
        return $this->belongsTo(EarningType::class, 'component_id');
    }

    public function deductionType()
    {
        return $this->belongsTo(DeductionType::class, 'component_id');
    }
}
