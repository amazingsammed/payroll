<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class EmployeeCategory extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return [
            'is_timesheet_based' => 'boolean',
            'is_active' => 'boolean',
        ];
    }

    public function employees()
    {
        return $this->hasMany(Employee::class);
    }
}
