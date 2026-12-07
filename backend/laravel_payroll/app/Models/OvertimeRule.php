<?php

namespace App\Models;

class OvertimeRule extends BaseModel
{
    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }
}
