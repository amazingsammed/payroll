<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class CostCentre extends BaseModel
{
    use Auditable, BelongsToOrganization;

    public function department()
    {
        return $this->belongsTo(Department::class);
    }
}
