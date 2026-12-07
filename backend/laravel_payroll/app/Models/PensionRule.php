<?php

namespace App\Models;

class PensionRule extends BaseModel
{
    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }
}
