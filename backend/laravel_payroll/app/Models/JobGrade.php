<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;
use Illuminate\Database\Eloquent\SoftDeletes;

class JobGrade extends BaseModel
{
    use Auditable, BelongsToOrganization, SoftDeletes;

    protected function casts(): array
    {
        return [
            'employee_categories' => 'array',
            'effective_from' => 'date',
            'effective_to' => 'date',
        ];
    }

    public function steps()
    {
        return $this->hasMany(SalaryStep::class)->orderBy('step_number');
    }

    public function employees()
    {
        return $this->hasMany(Employee::class);
    }

    public function currentSteps(?string $asOf = null)
    {
        $asOf ??= now()->toDateString();

        return $this->steps()
            ->where('effective_from', '<=', $asOf)
            ->where(fn ($q) => $q->whereNull('effective_to')->orWhere('effective_to', '>=', $asOf));
    }
}
