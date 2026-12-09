<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class SalaryStep extends BaseModel
{
    use Auditable, BelongsToBusiness;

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
