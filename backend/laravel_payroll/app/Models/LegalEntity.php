<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;
use Illuminate\Database\Eloquent\SoftDeletes;

class LegalEntity extends BaseModel
{
    use Auditable, BelongsToBusiness, SoftDeletes;

    public function business()
    {
        return $this->belongsTo(Business::class, 'bus_id');
    }

    public function branches()
    {
        return $this->hasMany(Branch::class, 'bus_id');
    }
}
