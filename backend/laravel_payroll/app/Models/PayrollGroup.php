<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;
use Illuminate\Database\Eloquent\SoftDeletes;

class PayrollGroup extends BaseModel
{
    use Auditable, BelongsToBusiness, SoftDeletes;

    protected function casts(): array
    {
        return ['selection_filters' => 'array'];
    }

    public function business()
    {
        return $this->belongsTo(Business::class, 'bus_id');
    }

    public function periods()
    {
        return $this->hasMany(PayrollPeriod::class);
    }

    public function employees()
    {
        return $this->hasMany(Employee::class);
    }
}
