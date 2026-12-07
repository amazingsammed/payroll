<?php

namespace App\Models;

class AnalysisAssignment extends BaseModel
{
    public function dimension()
    {
        return $this->belongsTo(AnalysisDimension::class, 'analysis_dimension_id');
    }

    public function value()
    {
        return $this->belongsTo(AnalysisDimensionValue::class, 'analysis_dimension_value_id');
    }
}
