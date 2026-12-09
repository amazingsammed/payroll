<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class AnalysisCode extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }

    public function dimensions()
    {
        return $this->hasMany(AnalysisCodeDimension::class)->orderBy('sort_order')->orderBy('name');
    }
}
