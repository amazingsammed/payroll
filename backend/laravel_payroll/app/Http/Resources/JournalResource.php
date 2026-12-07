<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class JournalResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'journal_number' => $this->journal_number,
            'type' => $this->type,
            'status' => $this->status,
            'journal_date' => $this->journal_date?->toDateString(),
            'description' => $this->description,
            'reference' => $this->reference,
            'currency' => $this->currency,
            'total_debit' => $this->total_debit,
            'total_credit' => $this->total_credit,
            'balanced' => $this->isBalanced(),
            'accounting_period' => $this->whenLoaded('accountingPeriod', fn () => $this->accountingPeriod ? [
                'id' => $this->accountingPeriod->id,
                'name' => $this->accountingPeriod->name,
                'code' => $this->accountingPeriod->code,
            ] : null),
            'posted_at' => $this->posted_at?->toIso8601String(),
            'lines' => $this->whenLoaded('lines', fn () => $this->lines->map(fn ($line) => [
                'id' => $line->id,
                'line_number' => $line->line_number,
                'account' => [
                    'id' => $line->account?->id,
                    'code' => $line->account?->code,
                    'name' => $line->account?->name,
                    'type' => $line->account?->type,
                ],
                'debit' => $line->debit,
                'credit' => $line->credit,
                'description' => $line->description,
                'employee_id' => $line->employee_id,
                'allocation_percentage' => $line->allocation_percentage,
                'analysis' => $line->analysisAssignments->map(fn ($assignment) => [
                    'dimension_id' => $assignment->analysis_dimension_id,
                    'dimension' => $assignment->dimension?->name,
                    'slot' => $assignment->dimension?->slot_number,
                    'value_id' => $assignment->analysis_dimension_value_id,
                    'value' => $assignment->value?->name,
                    'code' => $assignment->value?->code,
                ])->values(),
            ])),
            'created_at' => $this->created_at?->toIso8601String(),
        ];
    }
}
