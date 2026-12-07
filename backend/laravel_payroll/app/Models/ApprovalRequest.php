<?php

namespace App\Models;

class ApprovalRequest extends BaseModel
{
    protected function casts(): array
    {
        return ['metadata' => 'array'];
    }

    public function actions()
    {
        return $this->hasMany(ApprovalAction::class);
    }

    public function approvable()
    {
        return $this->morphTo();
    }
}
