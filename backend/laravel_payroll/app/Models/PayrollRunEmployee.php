<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class PayrollRunEmployee extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['breakdown' => 'array', 'warnings' => 'array'];
    }

    public function run()
    {
        return $this->belongsTo(PayrollRun::class, 'payroll_run_id');
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }

    public function earnings()
    {
        return $this->hasMany(PayrollEarning::class);
    }

    public function deductions()
    {
        return $this->hasMany(PayrollDeduction::class);
    }

    public function taxDetails()
    {
        return $this->hasMany(PayrollTaxDetail::class)->orderBy('sequence');
    }

    public function pensionDetails()
    {
        return $this->hasMany(PayrollPensionDetail::class);
    }

    public function payslip()
    {
        return $this->hasOne(Payslip::class);
    }
}
