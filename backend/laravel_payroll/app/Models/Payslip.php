<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class Payslip extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['snapshot' => 'array', 'published_at' => 'datetime'];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }

    public function runEmployee()
    {
        return $this->belongsTo(PayrollRunEmployee::class, 'payroll_run_employee_id');
    }
}
