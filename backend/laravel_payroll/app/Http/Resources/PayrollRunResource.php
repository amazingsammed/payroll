<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class PayrollRunResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'run_number' => $this->run_number,
            'type' => $this->type,
            'status' => $this->status,
            'employee_count' => $this->employee_count,
            'exception_count' => $this->exception_count,
            'exceptions' => $this->exceptions,
            'totals' => [
                'gross' => $this->total_gross,
                'earnings' => $this->total_earnings,
                'deductions' => $this->total_deductions,
                'paye' => $this->total_paye,
                'employee_pension' => $this->total_employee_pension,
                'employer_pension' => $this->total_employer_pension,
                'net_pay' => $this->total_net_pay,
                'employer_cost' => $this->total_employer_cost,
            ],
            'period' => $this->whenLoaded('period', fn () => [
                'id' => $this->period->id,
                'code' => $this->period->code,
                'start_date' => $this->period->start_date?->toDateString(),
                'end_date' => $this->period->end_date?->toDateString(),
                'payment_date' => $this->period->payment_date?->toDateString(),
                'status' => $this->period->status,
            ]),
            'payroll_group' => $this->whenLoaded('payrollGroup', fn () => [
                'id' => $this->payrollGroup->id,
                'name' => $this->payrollGroup->name,
                'code' => $this->payrollGroup->code,
                'currency' => $this->payrollGroup->currency,
                'frequency' => $this->payrollGroup->frequency,
            ]),
            'statutory_rule_set' => $this->whenLoaded('statutoryRuleSet', fn () => $this->statutoryRuleSet ? [
                'id' => $this->statutoryRuleSet->id,
                'code' => $this->statutoryRuleSet->code,
                'name' => $this->statutoryRuleSet->name,
            ] : null),
            'workflow' => [
                'calculated_at' => $this->calculated_at?->toIso8601String(),
                'reviewed_at' => $this->reviewed_at?->toIso8601String(),
                'approved_at' => $this->approved_at?->toIso8601String(),
                'posted_at' => $this->posted_at?->toIso8601String(),
                'locked_at' => $this->locked_at?->toIso8601String(),
            ],
            'journal' => $this->whenLoaded('journal', fn () => $this->journal ? [
                'id' => $this->journal->id,
                'journal_number' => $this->journal->journal_number,
                'status' => $this->journal->status,
                'total_debit' => $this->journal->total_debit,
                'total_credit' => $this->journal->total_credit,
            ] : null),
            'notes' => $this->notes,
            'created_at' => $this->created_at?->toIso8601String(),
            'employee_results' => PayrollRunEmployeeResource::collection($this->whenLoaded('employeeResults')),
        ];
    }
}
