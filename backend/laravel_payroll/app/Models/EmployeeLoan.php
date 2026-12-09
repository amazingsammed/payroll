<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class EmployeeLoan extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return [
            'start_date' => 'date',
            'first_due_date' => 'date',
            'approved_at' => 'datetime',
            'disbursed_at' => 'datetime',
        ];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }

    public function repayments()
    {
        return $this->hasMany(LoanRepayment::class);
    }
}
