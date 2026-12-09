<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class ExportTemplate extends BaseModel
{
    use BelongsToBusiness;

    protected function casts(): array
    {
        return ['columns' => 'array', 'filters' => 'array', 'is_active' => 'boolean'];
    }
}
