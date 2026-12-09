<?php

namespace App\Http\Requests;

use App\Support\TenantContext;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class EmployeeRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        $orgId = app(TenantContext::class)->id();
        $creating = $this->isMethod('post');
        $sometimes = $creating ? 'required' : 'sometimes';
        $ignoreId = $this->route('employee')?->id;

        $exists = fn (string $table) => Rule::exists($table, 'id')->where('bus_id', $orgId);

        return [
            'employee_number' => [$sometimes, 'string', 'max:32', Rule::unique('employees', 'employee_number')->where('bus_id', $orgId)->ignore($ignoreId)->whereNull('deleted_at')],
            'first_name' => [$sometimes, 'string', 'max:96'],
            'middle_name' => ['nullable', 'string', 'max:96'],
            'last_name' => [$sometimes, 'string', 'max:96'],
            'date_of_birth' => ['nullable', 'date', 'before:today'],
            'gender' => ['nullable', Rule::in(['male', 'female', 'other'])],
            'nationality' => ['nullable', 'string', 'max:64'],
            'ghana_card_number' => ['nullable', 'string', 'max:32'],
            'marital_status' => ['nullable', 'string', 'max:24'],
            'number_of_children' => ['nullable', 'integer', 'min:0', 'max:50'],
            'section' => ['nullable', 'string', 'max:64'],
            'rank_class' => ['nullable', 'string', 'max:64'],
            'residential_address' => ['nullable', 'string'],
            'phone' => ['nullable', 'string', 'max:32'],
            'email' => ['nullable', 'email', 'max:160'],
            'emergency_contact' => ['nullable', 'array'],
            'next_of_kin' => ['nullable', 'array'],
            'employment_date' => [$sometimes, 'date'],
            'confirmation_date' => ['nullable', 'date', 'after_or_equal:employment_date'],
            'employment_status' => ['sometimes', Rule::in(['active', 'probation', 'confirmed', 'suspended', 'on_leave', 'resigned', 'terminated', 'retired'])],
            'employment_type' => ['sometimes', Rule::in(['permanent', 'contract', 'temporary', 'casual', 'intern', 'consultant', 'hourly', 'daily'])],
            'contract_type' => ['sometimes', Rule::in(['indefinite', 'fixed_term', 'casual', 'consultancy'])],
            'probation_end_date' => ['nullable', 'date'],
            'contract_expiry_date' => ['nullable', 'date'],
            'job_title' => ['nullable', 'string', 'max:160'],
            'position_id' => ['nullable', $exists('positions')],
            'job_grade_id' => ['nullable', $exists('job_grades')],
            'salary_step_id' => ['nullable', $exists('salary_steps')],
            'salary_grade_id' => ['nullable', $exists('salary_grades')],
            'salary_step' => ['nullable', 'integer', 'min:1'],
            'department_id' => ['nullable', $exists('departments')],
            'branch_id' => ['nullable', $exists('branches')],
            'location_id' => ['nullable', $exists('locations')],
            'supervisor_id' => ['nullable', $exists('employees')],
            'cost_centre_id' => ['nullable', $exists('cost_centres')],
            'business_unit_id' => ['nullable', $exists('business_units')],
            'payroll_group_id' => ['nullable', $exists('payroll_groups')],
            'employee_category' => ['sometimes', 'string', 'max:32'],
            'tin' => ['nullable', 'string', 'max:32'],
            'ssnit_number' => ['nullable', 'string', 'max:32'],
            'tax_residency' => ['sometimes', Rule::in(['resident', 'non_resident'])],
            'secondary_employment' => ['sometimes', 'boolean'],
            'pension_scheme' => ['nullable', 'string', 'max:64'],
            'pension_provider' => ['nullable', 'string', 'max:128'],
            'tier3_provider' => ['nullable', 'string', 'max:128'],
            'tier3_monthly' => ['nullable', 'numeric', 'min:0'],
            'bank_name' => ['nullable', 'string', 'max:96'],
            'bank_branch' => ['nullable', 'string', 'max:96'],
            'bank_account_name' => ['nullable', 'string', 'max:160'],
            'bank_account_number' => ['nullable', 'string', 'max:48'],
            'payment_method' => ['sometimes', Rule::in(['bank', 'cash', 'mobile_money', 'cheque'])],
            'mobile_money_number' => ['nullable', 'string', 'max:32'],
            'mobile_money_provider' => ['nullable', 'string', 'max:32'],
            'legal_entity_id' => ['nullable', $exists('legal_entities')],
            'user_id' => ['nullable', 'integer', 'exists:users,id'],
            'basic_salary' => ['nullable', 'numeric', 'min:0'],
            'salary_effective_from' => ['nullable', 'date'],
            'salary_reason' => ['nullable', 'string', 'max:64'],
            'exit_date' => ['nullable', 'date'],
            'exit_reason' => ['nullable', 'string', 'max:96'],
        ];
    }
}
