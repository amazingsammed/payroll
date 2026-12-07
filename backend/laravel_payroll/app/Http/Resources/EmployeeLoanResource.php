<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class EmployeeLoanResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'loan_number' => $this->loan_number,
            'type' => $this->type,
            'employee' => $this->whenLoaded('employee', fn () => [
                'id' => $this->employee->id,
                'employee_number' => $this->employee->employee_number,
                'full_name' => $this->employee->full_name,
            ]),
            'principal' => $this->principal,
            'interest_rate' => $this->interest_rate,
            'term_months' => $this->term_months,
            'installment_amount' => $this->installment_amount,
            'total_repayable' => $this->total_repayable,
            'balance' => $this->balance,
            'start_date' => $this->start_date?->toDateString(),
            'first_due_date' => $this->first_due_date?->toDateString(),
            'purpose' => $this->purpose,
            'status' => $this->status,
            'repayments' => $this->whenLoaded('repayments', fn () => $this->repayments->map(fn ($repayment) => [
                'id' => $repayment->id,
                'installment_number' => $repayment->installment_number,
                'due_date' => $repayment->due_date?->toDateString(),
                'amount' => $repayment->amount,
                'principal_portion' => $repayment->principal_portion,
                'interest_portion' => $repayment->interest_portion,
                'balance_after' => $repayment->balance_after,
                'status' => $repayment->status,
            ])),
        ];
    }
}
