<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class LeaveType extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return ['is_paid' => 'boolean', 'requires_approval' => 'boolean', 'is_active' => 'boolean'];
    }
}
