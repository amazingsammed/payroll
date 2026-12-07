<?php

namespace App\Models;

class TimesheetApproval extends BaseModel
{
    protected function casts(): array
    {
        return ['acted_at' => 'datetime'];
    }
}
