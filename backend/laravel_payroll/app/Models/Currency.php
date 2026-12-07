<?php

namespace App\Models;

class Currency extends BaseModel
{
    protected function casts(): array
    {
        return ['decimal_places' => 'integer', 'is_active' => 'boolean'];
    }
}
