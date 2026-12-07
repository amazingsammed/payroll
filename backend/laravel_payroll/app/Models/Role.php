<?php

namespace App\Models;

class Role extends BaseModel
{
    public function permissions()
    {
        return $this->belongsToMany(Permission::class);
    }

    public function users()
    {
        return $this->belongsToMany(User::class, 'role_user')->withPivot('organization_id');
    }
}
