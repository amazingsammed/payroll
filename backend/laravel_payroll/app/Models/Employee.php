<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\BelongsToBusiness;
use Illuminate\Database\Eloquent\SoftDeletes;

class Employee extends BaseModel
{
    use Auditable, BelongsToBusiness, SoftDeletes;

    protected $auditModule = 'employee';

    protected function casts(): array
    {
        return [
            'date_of_birth' => 'date',
            'employment_date' => 'date',
            'confirmation_date' => 'date',
            'probation_end_date' => 'date',
            'contract_expiry_date' => 'date',
            'exit_date' => 'date',
            'emergency_contact' => 'array',
            'next_of_kin' => 'array',
            'tax_relief_details' => 'array',
            'secondary_employment' => 'boolean',
            'tier3_monthly' => 'decimal:2',
            'number_of_children' => 'integer',
        ];
    }

    public function business()
    {
        return $this->belongsTo(Business::class, 'bus_id');
    }

    public function legalEntity()
    {
        return $this->belongsTo(LegalEntity::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function department()
    {
        return $this->belongsTo(Department::class);
    }

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function category()
    {
        return $this->belongsTo(EmployeeCategory::class, 'employee_category_id');
    }

    public function location()
    {
        return $this->belongsTo(Location::class);
    }

    public function position()
    {
        return $this->belongsTo(Position::class);
    }

    public function jobGrade()
    {
        return $this->belongsTo(JobGrade::class);
    }

    public function salaryStep()
    {
        return $this->belongsTo(SalaryStep::class);
    }

    public function salaryGrade()
    {
        return $this->belongsTo(SalaryGrade::class);
    }

    public function supervisor()
    {
        return $this->belongsTo(self::class, 'supervisor_id');
    }

    public function directReports()
    {
        return $this->hasMany(self::class, 'supervisor_id');
    }

    public function costCentre()
    {
        return $this->belongsTo(CostCentre::class);
    }

    public function businessUnit()
    {
        return $this->belongsTo(BusinessUnit::class);
    }

    public function payrollGroup()
    {
        return $this->belongsTo(PayrollGroup::class);
    }

    public function salaryHistory()
    {
        return $this->hasMany(EmployeeSalaryHistory::class)->orderByDesc('effective_from');
    }

    public function contracts()
    {
        return $this->hasMany(EmploymentContract::class);
    }

    public function earnings()
    {
        return $this->hasMany(EmployeeEarning::class);
    }

    public function deductions()
    {
        return $this->hasMany(EmployeeDeduction::class);
    }

    public function contributions()
    {
        return $this->hasMany(EmployeeContribution::class);
    }

    public function leaveBalances()
    {
        return $this->hasMany(EmployeeLeaveBalance::class);
    }

    public function loans()
    {
        return $this->hasMany(EmployeeLoan::class);
    }

    public function timesheets()
    {
        return $this->hasMany(Timesheet::class);
    }

    public function taxReliefs()
    {
        return $this->belongsToMany(TaxRelief::class, 'employee_tax_reliefs')
            ->withPivot(['amount', 'effective_from', 'effective_to'])
            ->withTimestamps();
    }

    public function getFullNameAttribute(): string
    {
        return trim(implode(' ', array_filter([$this->first_name, $this->middle_name, $this->last_name])));
    }

    public function activeSalary(?string $asOf = null): ?EmployeeSalaryHistory
    {
        $asOf ??= now()->toDateString();

        return $this->salaryHistory()
            ->where('effective_from', '<=', $asOf)
            ->where(fn ($q) => $q->whereNull('effective_to')->orWhere('effective_to', '>=', $asOf))
            ->orderByDesc('effective_from')
            ->first();
    }
}
