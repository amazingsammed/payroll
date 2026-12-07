<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class EmployeeLeaveBalance extends BaseModel
{
    use BelongsToOrganization;

    public function leaveType()
    {
        return $this->belongsTo(LeaveType::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
