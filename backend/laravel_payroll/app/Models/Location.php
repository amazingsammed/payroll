<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class Location extends BaseModel
{
    use Auditable, BelongsToOrganization;

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }
}
