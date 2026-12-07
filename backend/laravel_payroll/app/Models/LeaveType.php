<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class LeaveType extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['is_paid' => 'boolean', 'requires_approval' => 'boolean', 'is_active' => 'boolean'];
    }
}
