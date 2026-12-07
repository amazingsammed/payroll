<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;
use Illuminate\Database\Eloquent\SoftDeletes;

class PayrollGroup extends BaseModel
{
    use Auditable, BelongsToOrganization, SoftDeletes;

    protected function casts(): array
    {
        return ['selection_filters' => 'array'];
    }

    public function organization()
    {
        return $this->belongsTo(Organization::class);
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
