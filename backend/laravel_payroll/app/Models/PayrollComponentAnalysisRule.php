<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class PayrollComponentAnalysisRule extends BaseModel
{
    use BelongsToBusiness;

    public function dimension()
    {
        return $this->belongsTo(AnalysisDimension::class, 'analysis_dimension_id');
    }

    public function value()
    {
        return $this->belongsTo(AnalysisDimensionValue::class, 'analysis_dimension_value_id');
    }
}
