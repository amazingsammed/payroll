<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\AttendanceRecord;
use App\Models\EmployeeLeaveBalance;
use App\Models\EmployeeLoan;
use App\Models\LeaveApplication;
use App\Models\Payslip;
use App\Models\Timesheet;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class EssController extends ApiController
{
    public function dashboard(Request $request): JsonResponse
    {
        $user = $request->user();
        $employee = $user->employee;

        if (! $employee) {
            return $this->fail('This account is not linked to an employee record.', 404);
        }

        $employee->load(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'payrollGroup']);

        $latestPayslip = Payslip::query()->where('employee_id', $employee->id)->whereNotNull('published_at')->orderByDesc('id')->first();

        return $this->ok([
            'employee' => [
                'id' => $employee->id,
                'number' => $employee->employee_number,
                'name' => $employee->full_name,
                'job_title' => $employee->job_title,
                'department' => $employee->department?->name,
                'branch' => $employee->branch?->name,
                'grade' => $employee->salaryGrade?->name ?? $employee->jobGrade?->name,
                'step' => $employee->salary_step ?? $employee->salaryStep?->step_number,
                'employment_status' => $employee->employment_status,
            ],
            'latest_payslip' => $latestPayslip ? [
                'id' => $latestPayslip->id,
                'period' => $latestPayslip->period_code,
                'gross' => $latestPayslip->gross_pay,
                'net' => $latestPayslip->net_pay,
                'published_at' => $latestPayslip->published_at?->toIso8601String(),
            ] : null,
            'leave_balances' => EmployeeLeaveBalance::query()->with('leaveType:id,name,code')->where('employee_id', $employee->id)->where('year', now()->year)->get(),
            'pending_leave' => LeaveApplication::query()->with('leaveType:id,name')->where('employee_id', $employee->id)->where('status', 'pending')->get(),
            'loans' => EmployeeLoan::query()->where('employee_id', $employee->id)->whereIn('status', ['active', 'approved'])->get(['id', 'loan_number', 'type', 'principal', 'balance', 'installment_amount', 'status']),
            'attendance_this_month' => [
                'present' => AttendanceRecord::query()->where('employee_id', $employee->id)->whereMonth('attendance_date', now()->month)->where('status', 'present')->count(),
                'absent' => AttendanceRecord::query()->where('employee_id', $employee->id)->whereMonth('attendance_date', now()->month)->where('status', 'absent')->count(),
                'open_clock_in' => AttendanceRecord::query()->where('employee_id', $employee->id)->whereDate('attendance_date', now()->toDateString())->whereNotNull('clock_in')->whereNull('clock_out')->exists(),
            ],
            'recent_timesheets' => Timesheet::query()->where('employee_id', $employee->id)->orderByDesc('week_start')->limit(5)->get(['id', 'week_start', 'week_end', 'status', 'total_normal_hours', 'total_overtime_hours']),
            'unread_notifications' => $user->unreadNotifications()->count(),
        ]);
    }

    public function notifications(Request $request): JsonResponse
    {
        $notifications = $request->user()->notifications()->paginate(25)->through(fn ($notification) => [
            'id' => $notification->id,
            'type' => $notification->data['type'] ?? null,
            'title' => $notification->data['title'] ?? null,
            'message' => $notification->data['message'] ?? null,
            'url' => $notification->data['url'] ?? null,
            'read_at' => $notification->read_at?->toIso8601String(),
            'created_at' => $notification->created_at?->toIso8601String(),
        ]);

        return $this->ok($notifications);
    }

    public function markRead(Request $request, string $notification): JsonResponse
    {
        $record = $request->user()->notifications()->whereKey($notification)->first();

        if (! $record) {
            return $this->fail('Notification not found.', 404);
        }

        $record->markAsRead();

        return $this->ok(null, 'Notification marked as read.');
    }
}
