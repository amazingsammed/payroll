<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class EmployeeEarning extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['effective_from' => 'date', 'effective_to' => 'date', 'is_active' => 'boolean'];
    }

    public function earningType()
    {
        return $this->belongsTo(EarningType::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
