<?php

namespace App\Models;

class JournalLine extends BaseModel
{
    protected function casts(): array
    {
        return ['metadata' => 'array'];
    }

    public function journal()
    {
        return $this->belongsTo(Journal::class);
    }

    public function account()
    {
        return $this->belongsTo(Account::class);
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }

    public function analysisAssignments()
    {
        return $this->hasMany(AnalysisAssignment::class);
    }
}
