<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class Shift extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return ['days_of_week' => 'array', 'is_night_shift' => 'boolean', 'is_active' => 'boolean'];
    }
}
