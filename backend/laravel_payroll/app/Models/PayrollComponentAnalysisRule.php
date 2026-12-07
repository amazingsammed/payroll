<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class PayrollComponentAnalysisRule extends BaseModel
{
    use BelongsToOrganization;

    public function dimension()
    {
        return $this->belongsTo(AnalysisDimension::class, 'analysis_dimension_id');
    }

    public function value()
    {
        return $this->belongsTo(AnalysisDimensionValue::class, 'analysis_dimension_value_id');
    }
}
