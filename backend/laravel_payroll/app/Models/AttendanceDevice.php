<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class AttendanceDevice extends BaseModel
{
    use BelongsToBusiness;

    protected function casts(): array
    {
        return ['last_sync_at' => 'datetime'];
    }

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }
}
