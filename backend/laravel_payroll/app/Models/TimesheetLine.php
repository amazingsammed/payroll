<?php

namespace App\Models;

class TimesheetLine extends BaseModel
{
    protected function casts(): array
    {
        return ['work_date' => 'date'];
    }

    public function timesheet()
    {
        return $this->belongsTo(Timesheet::class);
    }

    public function project()
    {
        return $this->belongsTo(Project::class);
    }

    public function department()
    {
        return $this->belongsTo(Department::class);
    }

    public function costCentre()
    {
        return $this->belongsTo(CostCentre::class);
    }
}
