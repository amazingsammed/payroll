<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class PayrollRunEmployeeResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'employee' => $this->whenLoaded('employee', fn () => [
                'id' => $this->employee->id,
                'employee_number' => $this->employee->employee_number,
                'full_name' => $this->employee->full_name,
                'department' => $this->employee->department?->name,
                'branch' => $this->employee->branch?->name,
                'grade' => $this->employee->salaryGrade?->name ?? $this->employee->jobGrade?->name,
            ]),
            'basic_salary' => $this->basic_salary,
            'prorated_basic' => $this->prorated_basic,
            'payable_days' => $this->payable_days,
            'period_days' => $this->period_days,
            'unpaid_leave_days' => $this->unpaid_leave_days,
            'gross_earnings' => $this->gross_earnings,
            'taxable_earnings' => $this->taxable_earnings,
            'pensionable_earnings' => $this->pensionable_earnings,
            'employee_pension' => $this->employee_pension,
            'employer_pension' => $this->employer_pension,
            'tier1_employee' => $this->tier1_employee,
            'tier2_employee' => $this->tier2_employee,
            'tier3_employee' => $this->tier3_employee,
            'tier1_employer' => $this->tier1_employer,
            'tier2_employer' => $this->tier2_employer,
            'paye' => $this->paye,
            'bonus_tax' => $this->bonus_tax,
            'overtime_tax' => $this->overtime_tax,
            'total_deductions' => $this->total_deductions,
            'net_pay' => $this->net_pay,
            'employer_cost' => $this->employer_cost,
            'unapplied_deductions' => $this->unapplied_deductions,
            'ytd' => [
                'gross' => $this->ytd_gross,
                'taxable' => $this->ytd_taxable,
                'paye' => $this->ytd_paye,
                'pension' => $this->ytd_pension,
                'bonus' => $this->ytd_bonus,
            ],
            'status' => $this->status,
            'warnings' => $this->warnings,
            'breakdown' => $this->breakdown,
            'earnings' => $this->whenLoaded('earnings', fn () => $this->earnings->map(fn ($earning) => [
                'id' => $earning->id,
                'code' => $earning->code,
                'name' => $earning->name,
                'amount' => $earning->amount,
                'quantity' => $earning->quantity,
                'is_taxable' => $earning->is_taxable,
                'is_pensionable' => $earning->is_pensionable,
            ])),
            'deductions' => $this->whenLoaded('deductions', fn () => $this->deductions->map(fn ($deduction) => [
                'id' => $deduction->id,
                'code' => $deduction->code,
                'name' => $deduction->name,
                'amount' => $deduction->amount,
                'is_statutory' => $deduction->is_statutory,
                'is_loan_repayment' => $deduction->is_loan_repayment,
            ])),
            'tax_details' => $this->whenLoaded('taxDetails', fn () => $this->taxDetails),
            'pension_details' => $this->whenLoaded('pensionDetails', fn () => $this->pensionDetails),
        ];
    }
}
