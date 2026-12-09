<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class EmployeeContribution extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['effective_from' => 'date', 'effective_to' => 'date', 'is_active' => 'boolean'];
    }

    public function contributionType()
    {
        return $this->belongsTo(ContributionType::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
