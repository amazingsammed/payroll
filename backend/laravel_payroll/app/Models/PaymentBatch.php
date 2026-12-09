<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class PaymentBatch extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return ['exported_at' => 'datetime', 'confirmed_at' => 'datetime'];
    }

    public function items()
    {
        return $this->hasMany(PaymentBatchItem::class);
    }

    public function payrollRun()
    {
        return $this->belongsTo(PayrollRun::class, 'payroll_run_id');
    }
}
