<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use Illuminate\Database\Eloquent\SoftDeletes;

class Organization extends BaseModel
{
    use Auditable, SoftDeletes;

    protected function casts(): array
    {
        return ['settings' => 'array'];
    }

    public function users()
    {
        return $this->belongsToMany(User::class, 'organization_user')->withPivot(['is_default', 'status'])->withTimestamps();
    }

    public function legalEntities()
    {
        return $this->hasMany(LegalEntity::class);
    }

    public function branches()
    {
        return $this->hasMany(Branch::class);
    }
}
