<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;
use Illuminate\Database\Eloquent\SoftDeletes;

class Branch extends BaseModel
{
    use Auditable, BelongsToOrganization, SoftDeletes;

    public function organization()
    {
        return $this->belongsTo(Organization::class);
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
