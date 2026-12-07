<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class AttendanceDevice extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['last_sync_at' => 'datetime'];
    }

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }
}
