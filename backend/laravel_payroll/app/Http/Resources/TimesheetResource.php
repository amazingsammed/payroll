<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TimesheetResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'employee' => $this->whenLoaded('employee', fn () => [
                'id' => $this->employee->id,
                'employee_number' => $this->employee->employee_number,
                'full_name' => $this->employee->full_name,
            ]),
            'week_start' => $this->week_start?->toDateString(),
            'week_end' => $this->week_end?->toDateString(),
            'payroll_period_id' => $this->payroll_period_id,
            'status' => $this->status,
            'total_normal_hours' => $this->total_normal_hours,
            'total_overtime_hours' => $this->total_overtime_hours,
            'remarks' => $this->remarks,
            'submitted_at' => $this->submitted_at?->toIso8601String(),
            'approved_at' => $this->approved_at?->toIso8601String(),
            'lines' => $this->whenLoaded('lines', fn () => $this->lines->map(fn ($line) => [
                'id' => $line->id,
                'work_date' => $line->work_date?->toDateString(),
                'date' => $line->work_date?->toDateString(),
                'day_type' => $line->day_type ?? 'worked',
                'type' => $line->day_type ?? 'worked',
                'project_id' => $line->project_id,
                'department_id' => $line->department_id,
                'branch_id' => $line->branch_id,
                'cost_centre_id' => $line->cost_centre_id,
                'activity' => $line->activity,
                'start_time' => $line->start_time,
                'end_time' => $line->end_time,
                'entry_time' => $line->start_time,
                'exit_time' => $line->end_time,
                'break_minutes' => $line->break_minutes,
                'normal_hours' => $line->normal_hours,
                'overtime_hours' => $line->overtime_hours,
                'weekend_hours' => $line->weekend_hours,
                'holiday_hours' => $line->holiday_hours,
                'status' => $line->status,
            ])),
        ];
    }
}
