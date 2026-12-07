<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class BusinessUnit extends BaseModel
{
    use Auditable, BelongsToOrganization;
}
