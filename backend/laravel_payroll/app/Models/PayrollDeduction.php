<?php

namespace App\Models;

class PayrollDeduction extends BaseModel
{
    protected function casts(): array
    {
        return ['is_statutory' => 'boolean', 'is_loan_repayment' => 'boolean'];
    }

    public function runEmployee()
    {
        return $this->belongsTo(PayrollRunEmployee::class, 'payroll_run_employee_id');
    }
}
