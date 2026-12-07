<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class LeaveAdjustment extends BaseModel
{
    use Auditable, BelongsToOrganization;
}
