<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class ExportTemplate extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['columns' => 'array', 'filters' => 'array', 'is_active' => 'boolean'];
    }
}
