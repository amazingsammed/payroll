<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\LeaveApplicationResource;
use App\Models\Employee;
use App\Models\EmployeeLeaveBalance;
use App\Models\LeaveAdjustment;
use App\Models\LeaveApplication;
use App\Models\LeaveType;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class LeaveController extends ApiController
{
    public function types(): JsonResponse
    {
        return $this->ok(LeaveType::query()->orderBy('name')->get());
    }

    public function storeType(Request $request): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:32'],
            'name' => ['required', 'string', 'max:96'],
            'days_per_year' => ['required', 'numeric', 'min:0'],
            'accrual_method' => ['sometimes', Rule::in(['annual', 'monthly', 'none'])],
            'carry_forward_max' => ['sometimes', 'numeric', 'min:0'],
            'is_paid' => ['sometimes', 'boolean'],
            'requires_approval' => ['sometimes', 'boolean'],
            'gender_restriction' => ['nullable', Rule::in(['male', 'female'])],
        ]);

        return $this->created(LeaveType::query()->create(array_merge($data, ['is_active' => true])), 'Leave type created.');
    }

    public function balances(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = EmployeeLeaveBalance::query()->with(['employee', 'leaveType']);

        if (! $user->hasPermission('leave.approve') && ! $user->hasPermission('employee.view')) {
            $query->where('employee_id', $user->employee?->id ?? 0);
        } elseif ($request->filled('employee_id')) {
            $query->where('employee_id', $request->integer('employee_id'));
        }

        if ($request->filled('year')) {
            $query->where('year', $request->integer('year'));
        }

        return $this->ok($query->orderByDesc('year')->get());
    }

    public function applications(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = LeaveApplication::query()->with(['employee', 'leaveType']);

        $isApprover = $user->hasPermission('leave.approve');
        if (! $isApprover) {
            $query->where('employee_id', $user->employee?->id ?? 0);
        }

        foreach (['status', 'employee_id', 'leave_type_id'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        return LeaveApplicationResource::collection($query->orderByDesc('start_date')->paginate(25))->additional([
            'success' => true,
            'message' => 'Leave applications retrieved.',
        ])->response();
    }

    public function storeApplication(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'leave_type_id' => ['required', 'integer', 'exists:leave_types,id'],
            'start_date' => ['required', 'date'],
            'end_date' => ['required', 'date', 'after_or_equal:start_date'],
            'days' => ['nullable', 'numeric', 'min:0.5'],
            'reason' => ['nullable', 'string', 'max:1000'],
            'handover_to_employee_id' => ['nullable', 'integer', 'exists:employees,id'],
        ]);

        $user = $request->user();
        $employeeId = $data['employee_id'] ?? $user->employee?->id;

        if (! $employeeId) {
            return $this->fail('No employee record is linked to this account.', 422);
        }
        if ($employeeId !== $user->employee?->id && ! $user->hasPermission('leave.approve') && ! $user->hasPermission('employee.update')) {
            return $this->fail('You may only apply for your own leave.', 403);
        }

        $employee = Employee::query()->findOrFail($employeeId);
        $leaveType = LeaveType::query()->findOrFail($data['leave_type_id']);

        if ($leaveType->gender_restriction && $employee->gender !== $leaveType->gender_restriction) {
            return $this->fail('This leave type does not apply to the employee gender.', 422);
        }

        $days = $data['days'] ?? $this->workingDays($data['start_date'], $data['end_date']);
        if ($days <= 0) {
            return $this->fail('The selected dates contain no working days.', 422);
        }

        $balance = EmployeeLeaveBalance::query()
            ->where('employee_id', $employee->id)
            ->where('leave_type_id', $leaveType->id)
            ->where('year', date('Y', strtotime($data['start_date'])))
            ->first();

        if ($balance && (float) $balance->balance_days < $days && $leaveType->code !== 'UNPAID') {
            return $this->fail("Insufficient leave balance. Requested {$days} day(s), available {$balance->balance_days}.", 422);
        }

        $application = LeaveApplication::query()->create([
            'organization_id' => $employee->organization_id,
            'employee_id' => $employee->id,
            'leave_type_id' => $leaveType->id,
            'start_date' => $data['start_date'],
            'end_date' => $data['end_date'],
            'days' => $days,
            'reason' => $data['reason'] ?? null,
            'status' => $leaveType->requires_approval ? 'pending' : 'approved',
            'applied_at' => now(),
            'approved_at' => $leaveType->requires_approval ? null : now(),
            'handover_to_employee_id' => $data['handover_to_employee_id'] ?? null,
        ]);

        if (! $leaveType->requires_approval) {
            $this->applyBalance($application);
        }

        return $this->created(new LeaveApplicationResource($application->load(['employee', 'leaveType'])), 'Leave application submitted.');
    }

    public function approve(Request $request, LeaveApplication $application): JsonResponse
    {
        if ($application->status !== 'pending') {
            return $this->fail('Only pending leave applications can be approved.', 422);
        }

        DB::transaction(function () use ($application, $request) {
            $application->forceFill([
                'status' => 'approved',
                'approved_by' => $request->user()->id,
                'approved_at' => now(),
            ])->save();

            $this->applyBalance($application);
        });

        return $this->ok(new LeaveApplicationResource($application->fresh(['employee', 'leaveType'])), 'Leave approved.');
    }

    public function reject(Request $request, LeaveApplication $application): JsonResponse
    {
        $data = $request->validate(['rejection_reason' => ['required', 'string', 'max:500']]);

        if ($application->status !== 'pending') {
            return $this->fail('Only pending leave applications can be rejected.', 422);
        }

        $application->forceFill([
            'status' => 'rejected',
            'rejection_reason' => $data['rejection_reason'],
            'approved_by' => $request->user()->id,
            'approved_at' => now(),
        ])->save();

        return $this->ok(new LeaveApplicationResource($application->fresh(['employee', 'leaveType'])), 'Leave rejected.');
    }

    public function cancel(Request $request, LeaveApplication $application): JsonResponse
    {
        if (! in_array($application->status, ['pending', 'approved'], true)) {
            return $this->fail('This leave application cannot be cancelled.', 422);
        }

        $wasApproved = $application->status === 'approved';

        DB::transaction(function () use ($application, $wasApproved) {
            if ($wasApproved) {
                $this->reverseBalance($application);
            }
            $application->forceFill(['status' => 'cancelled'])->save();
        });

        return $this->ok(new LeaveApplicationResource($application->fresh(['employee', 'leaveType'])), 'Leave application cancelled.');
    }

    public function adjust(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['required', 'integer', 'exists:employees,id'],
            'leave_type_id' => ['required', 'integer', 'exists:leave_types,id'],
            'year' => ['required', 'integer', 'min:2000', 'max:2100'],
            'days' => ['required', 'numeric'],
            'reason' => ['required', 'string', 'max:255'],
        ]);

        $employee = Employee::query()->findOrFail($data['employee_id']);

        DB::transaction(function () use ($data, $employee, $request) {
            LeaveAdjustment::query()->create([
                'organization_id' => $employee->organization_id,
                'employee_id' => $employee->id,
                'leave_type_id' => $data['leave_type_id'],
                'year' => $data['year'],
                'days' => $data['days'],
                'reason' => $data['reason'],
                'approved_by' => $request->user()->id,
            ]);

            $balance = EmployeeLeaveBalance::query()->firstOrCreate(
                ['employee_id' => $employee->id, 'leave_type_id' => $data['leave_type_id'], 'year' => $data['year']],
                ['organization_id' => $employee->organization_id]
            );

            $balance->forceFill([
                'adjustment_days' => (float) $balance->adjustment_days + (float) $data['days'],
                'balance_days' => (float) $balance->balance_days + (float) $data['days'],
            ])->save();
        });

        return $this->ok(['adjusted' => true], 'Leave balance adjusted.');
    }

    private function applyBalance(LeaveApplication $application): void
    {
        $year = (int) $application->start_date->format('Y');
        $balance = EmployeeLeaveBalance::query()->firstOrCreate(
            ['employee_id' => $application->employee_id, 'leave_type_id' => $application->leave_type_id, 'year' => $year],
            ['organization_id' => $application->organization_id, 'entitled_days' => 0, 'accrued_days' => 0]
        );

        $balance->forceFill([
            'used_days' => (float) $balance->used_days + (float) $application->days,
            'balance_days' => (float) $balance->balance_days - (float) $application->days,
        ])->save();
    }

    private function reverseBalance(LeaveApplication $application): void
    {
        $year = (int) $application->start_date->format('Y');
        $balance = EmployeeLeaveBalance::query()
            ->where('employee_id', $application->employee_id)
            ->where('leave_type_id', $application->leave_type_id)
            ->where('year', $year)
            ->first();

        if (! $balance) {
            return;
        }

        $balance->forceFill([
            'used_days' => max(0, (float) $balance->used_days - (float) $application->days),
            'balance_days' => (float) $balance->balance_days + (float) $application->days,
        ])->save();
    }

    private function workingDays(string $start, string $end): int
    {
        $cursor = \Carbon\Carbon::parse($start);
        $last = \Carbon\Carbon::parse($end);
        $days = 0;

        while ($cursor->lte($last)) {
            if (! $cursor->isWeekend()) {
                $days++;
            }
            $cursor = $cursor->addDay();
        }

        return $days;
    }
}
