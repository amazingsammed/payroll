<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class ImportMapping extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['mapping' => 'array', 'is_default' => 'boolean'];
    }
}
