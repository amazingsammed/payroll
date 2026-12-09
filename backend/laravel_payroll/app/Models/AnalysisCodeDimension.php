<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class AnalysisCodeDimension extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return ['is_active' => 'boolean', 'metadata' => 'array'];
    }

    public function analysisCode()
    {
        return $this->belongsTo(AnalysisCode::class, 'analysis_code_id');
    }
}
