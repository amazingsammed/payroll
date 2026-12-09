<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class BusinessUnit extends BaseModel
{
    use Auditable, BelongsToBusiness;
}
