<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;

class EmployeeDocument extends BaseModel
{
    use Auditable, BelongsToBusiness;

    protected function casts(): array
    {
        return ['expires_at' => 'date', 'size_bytes' => 'integer'];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
