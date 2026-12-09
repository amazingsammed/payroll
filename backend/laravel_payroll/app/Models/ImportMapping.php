<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class ImportMapping extends BaseModel
{
    use BelongsToBusiness;

    protected function casts(): array
    {
        return ['mapping' => 'array', 'is_default' => 'boolean'];
    }
}
