<?php

namespace App\Models;

class StatutorySettingAudit extends BaseModel
{
    protected function casts(): array
    {
        return ['old_values' => 'array', 'new_values' => 'array'];
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
