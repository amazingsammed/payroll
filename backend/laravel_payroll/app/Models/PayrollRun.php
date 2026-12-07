<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToOrganization;

class PayrollRun extends BaseModel
{
    use Auditable, BelongsToOrganization;

    protected function casts(): array
    {
        return [
            'exceptions' => 'array',
            'calculated_at' => 'datetime',
            'reviewed_at' => 'datetime',
            'approved_at' => 'datetime',
            'posted_at' => 'datetime',
            'locked_at' => 'datetime',
        ];
    }

    public function payrollGroup()
    {
        return $this->belongsTo(PayrollGroup::class);
    }

    public function period()
    {
        return $this->belongsTo(PayrollPeriod::class, 'payroll_period_id');
    }

    public function employeeResults()
    {
        return $this->hasMany(PayrollRunEmployee::class);
    }

    public function statutoryRuleSet()
    {
        return $this->belongsTo(StatutoryRuleSet::class);
    }

    public function journal()
    {
        return $this->morphOne(Journal::class, 'source');
    }

    public function payslips()
    {
        return $this->hasMany(Payslip::class);
    }

    public function isLocked(): bool
    {
        return $this->locked_at !== null || in_array($this->status, ['posted', 'paid', 'closed', 'reversed'], true);
    }
}
