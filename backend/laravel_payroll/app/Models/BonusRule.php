<?php

namespace App\Models;

class BonusRule extends BaseModel
{
    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }
}
