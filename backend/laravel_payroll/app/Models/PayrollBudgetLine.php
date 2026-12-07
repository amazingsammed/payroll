<?php

namespace App\Models;

class PayrollBudgetLine extends BaseModel
{
    public function budget()
    {
        return $this->belongsTo(PayrollBudget::class, 'payroll_budget_id');
    }
}
