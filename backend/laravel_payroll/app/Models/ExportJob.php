<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class ExportJob extends BaseModel
{
    use BelongsToBusiness;

    protected function casts(): array
    {
        return ['filters' => 'array', 'completed_at' => 'datetime'];
    }
}
