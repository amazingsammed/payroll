<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class SalaryStep extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'effective_from' => 'date',
            'effective_to' => 'date',
            'is_active' => 'boolean',
        ];
    }

    public function jobGrade()
    {
        return $this->belongsTo(JobGrade::class);
    }
}
