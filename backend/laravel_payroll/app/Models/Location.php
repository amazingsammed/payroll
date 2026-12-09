<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class Location extends BaseModel
{
    use Auditable, BelongsToBusiness;

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }
}
