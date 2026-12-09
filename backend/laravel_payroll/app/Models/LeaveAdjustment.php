<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class LeaveAdjustment extends BaseModel
{
    use Auditable, BelongsToBusiness;
}
