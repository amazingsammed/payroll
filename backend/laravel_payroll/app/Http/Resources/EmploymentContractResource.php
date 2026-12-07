<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class EmploymentContractResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'contract_number' => $this->contract_number,
            'type' => $this->type,
            'start_date' => $this->start_date?->toDateString(),
            'end_date' => $this->end_date?->toDateString(),
            'probation_end_date' => $this->probation_end_date?->toDateString(),
            'status' => $this->status,
            'terms' => $this->terms,
            'document_path' => $this->document_path,
            'contracted_salary' => $this->contracted_salary,
            'created_at' => $this->created_at?->toIso8601String(),
        ];
    }
}
