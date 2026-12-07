<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class OvertimeRecord extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['overtime_date' => 'date'];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
