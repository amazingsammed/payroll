<?php

namespace App\Models;

class PayrollPensionDetail extends BaseModel
{
    public function runEmployee()
    {
        return $this->belongsTo(PayrollRunEmployee::class, 'payroll_run_employee_id');
    }
}
