<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;
use Illuminate\Database\Eloquent\SoftDeletes;

class Branch extends BaseModel
{
    use Auditable, BelongsToBusiness, SoftDeletes;

    public function business()
    {
        return $this->belongsTo(Business::class, 'bus_id');
    }

    public function legalEntity()
    {
        return $this->belongsTo(LegalEntity::class);
    }

    public function departments()
    {
        return $this->hasMany(Department::class);
    }
}
