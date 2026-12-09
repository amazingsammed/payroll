<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use Illuminate\Database\Eloquent\SoftDeletes;

class Business extends BaseModel
{
    use Auditable, SoftDeletes;

    protected function casts(): array
    {
        return ['settings' => 'array'];
    }

    public function users()
    {
        return $this->belongsToMany(User::class, 'business_user', 'bus_id', 'user_id')->withPivot(['is_default', 'status'])->withTimestamps();
    }

    public function legalEntities()
    {
        return $this->hasMany(LegalEntity::class, 'bus_id');
    }

    public function branches()
    {
        return $this->hasMany(Branch::class, 'bus_id');
    }
}
