<?php

namespace App\Models;

class CasualWorkerRule extends BaseModel
{
    protected function casts(): array
    {
        return ['is_final_tax' => 'boolean', 'is_active' => 'boolean'];
    }
}
