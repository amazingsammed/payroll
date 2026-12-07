<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class EmployeeDeduction extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['start_date' => 'date', 'end_date' => 'date', 'is_active' => 'boolean'];
    }

    public function deductionType()
    {
        return $this->belongsTo(DeductionType::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
