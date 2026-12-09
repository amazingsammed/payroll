<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class CostCentre extends BaseModel
{
    use Auditable, BelongsToBusiness;

    public function department()
    {
        return $this->belongsTo(Department::class);
    }
}
