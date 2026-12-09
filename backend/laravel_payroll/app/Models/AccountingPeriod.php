<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class AccountingPeriod extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return ['start_date' => 'date', 'end_date' => 'date', 'is_locked' => 'bool'];
    }
}
