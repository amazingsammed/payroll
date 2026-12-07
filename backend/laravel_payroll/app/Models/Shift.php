<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class Shift extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['days_of_week' => 'array', 'is_night_shift' => 'boolean', 'is_active' => 'boolean'];
    }
}
