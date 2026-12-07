<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class ExportJob extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['filters' => 'array', 'completed_at' => 'datetime'];
    }
}
