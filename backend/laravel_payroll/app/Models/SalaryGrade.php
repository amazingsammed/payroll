<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;
use Illuminate\Database\Eloquent\SoftDeletes;

class SalaryGrade extends BaseModel
{
    use Auditable, BelongsToOrganization, SoftDeletes;

    protected function casts(): array
    {
        return ['steps' => 'array', 'is_active' => 'boolean'];
    }

    public function employees()
    {
        return $this->hasMany(Employee::class);
    }

    /**
     * @return list<array{number: int, monthly_basic: float|int|string}>
     */
    public function steps(): array
    {
        return $this->steps ?? [];
    }

    public function basicForStep(int $stepNumber): ?float
    {
        foreach ($this->steps() as $step) {
            if ((int) ($step['number'] ?? 0) === $stepNumber) {
                return (float) ($step['monthly_basic'] ?? 0);
            }
        }

        return null;
    }

    public function minimumBasic(): float
    {
        $salarySteps = $this->steps();

        return $salarySteps === [] ? 0.0 : min(array_map(fn ($step) => (float) $step['monthly_basic'], $salarySteps));
    }

    public function maximumBasic(): float
    {
        $salarySteps = $this->steps();

        return $salarySteps === [] ? 0.0 : max(array_map(fn ($step) => (float) $step['monthly_basic'], $salarySteps));
    }
}
