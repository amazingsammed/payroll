<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class EmployeeEmploymentHistory extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected $table = 'employee_employment_history';

    protected function casts(): array
    {
        return ['effective_date' => 'date', 'from_values' => 'array', 'to_values' => 'array'];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
