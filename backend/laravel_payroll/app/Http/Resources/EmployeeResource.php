<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class EmployeeResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $user = $request->user();
        $isSelf = $user?->employee?->id === $this->id;
        $canViewSalary = $isSelf || $user?->hasPermission('employee.salary.view');
        $canViewBank = $isSelf || $user?->hasPermission('employee.bank.view');

        return [
            'id' => $this->id,
            'employee_number' => $this->employee_number,
            'employee_code' => $this->employee_number,
            'first_name' => $this->first_name,
            'middle_name' => $this->middle_name,
            'last_name' => $this->last_name,
            'full_name' => $this->full_name,
            'date_of_birth' => $this->date_of_birth?->toDateString(),
            'gender' => $this->gender,
            'nationality' => $this->nationality,
            'ghana_card_number' => $canViewSalary ? $this->ghana_card_number : null,
            'photo_path' => $this->photo_path,
            'marital_status' => $this->marital_status,
            'number_of_children' => $this->number_of_children,
            'section' => $this->section,
            'rank_class' => $this->rank_class,
            'trade_union' => $this->trade_union,
            'residential_address' => $this->residential_address,
            'phone' => $this->phone,
            'email' => $this->email,
            'emergency_contact' => $this->emergency_contact,
            'next_of_kin' => $this->next_of_kin,
            'employment' => [
                'date' => $this->employment_date?->toDateString(),
                'date_engaged' => $this->employment_date?->toDateString(),
                'date_confirmed' => $this->confirmation_date?->toDateString(),
                'date_terminated' => $this->exit_date?->toDateString(),
                'confirmation_date' => $this->confirmation_date?->toDateString(),
                'status' => $this->employment_status,
                'type' => $this->employment_type,
                'contract_type' => $this->contract_type,
                'probation_end_date' => $this->probation_end_date?->toDateString(),
                'contract_expiry_date' => $this->contract_expiry_date?->toDateString(),
                'job_title' => $this->job_title,
                'position' => $this->whenLoaded('position', fn () => ['id' => $this->position?->id, 'title' => $this->position?->title, 'code' => $this->position?->code]),
                'grade' => $this->salaryGrade
                    ? ['id' => $this->salaryGrade->id, 'code' => $this->salaryGrade->code, 'name' => $this->salaryGrade->name]
                    : ($this->jobGrade ? ['id' => $this->jobGrade->id, 'code' => $this->jobGrade->code, 'name' => $this->jobGrade->name] : null),
                'step' => $this->salary_step
                    ? ['id' => null, 'step_number' => $this->salary_step]
                    : ($this->salaryStep ? ['id' => $this->salaryStep->id, 'step_number' => $this->salaryStep->step_number] : null),
                'department' => $this->whenLoaded('department', fn () => ['id' => $this->department?->id, 'name' => $this->department?->name, 'code' => $this->department?->code]),
                'branch' => $this->whenLoaded('branch', fn () => ['id' => $this->branch?->id, 'name' => $this->branch?->name, 'code' => $this->branch?->code]),
                'location' => $this->whenLoaded('location', fn () => ['id' => $this->location?->id, 'name' => $this->location?->name]),
                'supervisor' => $this->whenLoaded('supervisor', fn () => $this->supervisor ? ['id' => $this->supervisor->id, 'name' => $this->supervisor->full_name] : null),
                'cost_centre' => $this->whenLoaded('costCentre', fn () => ['id' => $this->costCentre?->id, 'name' => $this->costCentre?->name, 'code' => $this->costCentre?->code]),
                'business_unit' => $this->whenLoaded('businessUnit', fn () => ['id' => $this->businessUnit?->id, 'name' => $this->businessUnit?->name]),
                'payroll_group' => $this->whenLoaded('payrollGroup', fn () => ['id' => $this->payrollGroup?->id, 'name' => $this->payrollGroup?->name, 'code' => $this->payrollGroup?->code]),
                'employee_category' => $this->employee_category,
                'employee_category_id' => $this->employee_category_id,
                'employee_category_name' => $this->whenLoaded('category', fn () => $this->category?->name),
                'is_timesheet_based' => $this->whenLoaded('category', fn () => $this->category?->is_timesheet_based),
            ],
            'statutory' => $canViewSalary ? [
                'tin' => $this->tin,
                'ssnit_number' => $this->ssnit_number,
                'tax_residency' => $this->tax_residency,
                'secondary_employment' => $this->secondary_employment,
                'pension_scheme' => $this->pension_scheme,
                'pension_provider' => $this->pension_provider,
                'tier3_provider' => $this->tier3_provider,
                'tier3_monthly' => $this->tier3_monthly,
            ] : null,
            'banking' => $canViewBank ? [
                'bank' => $this->bank_name,
                'bank_name' => $this->bank_name,
                'bank_branch' => $this->bank_branch,
                'bank_account_name' => $this->bank_account_name,
                'bank_account_number' => $this->bank_account_number,
                'payment_method' => $this->payment_method,
                'mobile_money_number' => $this->mobile_money_number,
                'mobile_money_provider' => $this->mobile_money_provider,
            ] : null,
            'current_salary' => $canViewSalary ? $this->whenLoaded('salaryHistory', function () {
                $salary = $this->salaryHistory->first();

                return $salary ? [
                    'basic_salary' => $salary->basic_salary,
                    'currency' => $salary->currency,
                    'effective_from' => $salary->effective_from?->toDateString(),
                    'grade_id' => $salary->salary_grade_id ?? $salary->job_grade_id,
                    'step_id' => $salary->salary_step_id,
                    'step_number' => $salary->salary_step,
                ] : null;
            }) : null,
            'contracts' => EmploymentContractResource::collection($this->whenLoaded('contracts')),
            'created_at' => $this->created_at?->toIso8601String(),
        ];
    }
}
