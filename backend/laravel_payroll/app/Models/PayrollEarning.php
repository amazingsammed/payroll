<?php

namespace App\Models;

class PayrollEarning extends BaseModel
{
    protected function casts(): array
    {
        return ['is_taxable' => 'boolean', 'is_pensionable' => 'boolean'];
    }

    public function runEmployee()
    {
        return $this->belongsTo(PayrollRunEmployee::class, 'payroll_run_employee_id');
    }
}
