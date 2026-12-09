<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class EmployeeLeaveBalance extends BaseModel
{
    use BelongsToBusiness;

    public function leaveType()
    {
        return $this->belongsTo(LeaveType::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
