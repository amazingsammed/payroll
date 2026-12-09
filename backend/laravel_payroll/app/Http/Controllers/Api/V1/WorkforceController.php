<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\TimesheetResource;
use App\Models\AttendanceDevice;
use App\Models\AttendanceRecord;
use App\Models\Employee;
use App\Models\OvertimeRecord;
use App\Models\Shift;
use App\Models\Timesheet;
use App\Models\TimesheetApproval;
use App\Services\Workforce\TimesheetImportService;
use App\Support\TenantContext;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;

class WorkforceController extends ApiController
{
    public function __construct(private readonly TimesheetImportService $timesheetImport) {}

    public function timesheets(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = Timesheet::query()->with(['employee', 'lines']);

        if (! $user->hasPermission('timesheet.approve') && ! $user->hasPermission('attendance.manage')) {
            if (! $user->employee) {
                return $this->ok([]);
            }
            $query->where('employee_id', $user->employee->id);
        }

        foreach (['employee_id', 'status', 'payroll_period_id'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        if ($request->filled('from')) {
            $query->whereDate('week_end', '>=', $request->date('from'));
        }

        return TimesheetResource::collection($query->orderByDesc('week_start')->paginate(25))->additional([
            'success' => true,
            'message' => 'Timesheets retrieved.',
        ])->response();
    }

    public function timesheetTemplate()
    {
        $spreadsheet = $this->timesheetImport->template();

        return response()->streamDownload(function () use ($spreadsheet) {
            (new Xlsx($spreadsheet))->save('php://output');
        }, $this->timesheetImport->templateDownloadName(), [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function importTimesheets(Request $request): JsonResponse
    {
        $data = $request->validate([
            'file' => ['required', 'file', 'mimes:xlsx,xls,csv,txt', 'max:51200'],
        ]);

        $user = $request->user();
        $restrictEmployeeId = null;

        if (! $user->hasPermission('attendance.manage') && ! $user->hasPermission('timesheet.approve')) {
            $restrictEmployeeId = $user->employee?->id;
            if (! $restrictEmployeeId) {
                return $this->fail('No employee record is linked to this account.', 404);
            }
        }

        try {
            $result = $this->timesheetImport->importFile(
                $data['file']->getRealPath(),
                app(TenantContext::class)->requireId(),
                $user->id,
                $restrictEmployeeId,
            );
        } catch (\Throwable $exception) {
            return $this->fail('The timesheet file could not be imported: '.$exception->getMessage(), 422);
        }

        return $this->ok($result, 'Timesheet import processed.');
    }

    public function storeTimesheet(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'payroll_period_id' => ['nullable', 'integer', 'exists:payroll_periods,id'],
            'week_start' => ['nullable', 'date'],
            'week_end' => ['nullable', 'date', 'after_or_equal:week_start'],
            'remarks' => ['nullable', 'string'],
            'lines' => ['required', 'array', 'min:1'],
            'lines.*.work_date' => ['nullable', 'date'],
            'lines.*.date' => ['nullable', 'date'],
            'lines.*.project_id' => ['nullable', 'integer', 'exists:projects,id'],
            'lines.*.department_id' => ['nullable', 'integer', 'exists:departments,id'],
            'lines.*.branch_id' => ['nullable', 'integer', 'exists:branches,id'],
            'lines.*.cost_centre_id' => ['nullable', 'integer', 'exists:cost_centres,id'],
            'lines.*.shift_id' => ['nullable', 'integer', 'exists:shifts,id'],
            'lines.*.activity' => ['nullable', 'string', 'max:160'],
            'lines.*.entry_time' => ['nullable', 'date_format:H:i'],
            'lines.*.exit_time' => ['nullable', 'date_format:H:i'],
            'lines.*.start_time' => ['nullable', 'date_format:H:i'],
            'lines.*.end_time' => ['nullable', 'date_format:H:i'],
            'lines.*.type' => ['nullable', 'string', 'max:24'],
            'lines.*.day_type' => ['nullable', 'string', 'max:24'],
            'lines.*.break_minutes' => ['nullable', 'integer', 'min:0', 'max:600'],
            'lines.*.normal_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.overtime_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.weekend_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.holiday_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.remarks' => ['nullable', 'string'],
        ]);

        $employeeId = $data['employee_id'] ?? $request->user()->employee?->id;
        if (! $employeeId) {
            return $this->fail('An employee is required.', 422);
        }

        $user = $request->user();
        if ($employeeId !== $user->employee?->id && ! $user->hasPermission('attendance.manage') && ! $user->hasPermission('timesheet.approve')) {
            return $this->fail('You may only submit your own timesheet.', 403);
        }

        $employee = Employee::query()->findOrFail($employeeId);

        try {
            $lines = collect($data['lines'])->map(fn (array $line) => $this->timesheetImport->normaliseLine($line))->values()->all();
        } catch (\Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        $firstDate = Carbon::parse(min(array_column($lines, 'work_date')));
        $weekStart = $data['week_start'] ?? $firstDate->copy()->startOfWeek(Carbon::MONDAY)->toDateString();
        $weekEnd = $data['week_end'] ?? Carbon::parse($weekStart)->endOfWeek(Carbon::SUNDAY)->toDateString();

        $duplicate = Timesheet::query()
            ->where('employee_id', $employee->id)
            ->where('week_start', $weekStart)
            ->whereNotIn('status', ['rejected', 'cancelled'])
            ->exists();

        if ($duplicate) {
            return $this->fail('A timesheet already exists for this employee and week. Edit the existing sheet or cancel it first.', 422);
        }

        $timesheet = DB::transaction(function () use ($data, $employee, $request, $lines, $weekStart, $weekEnd) {
            $normal = collect($lines)->sum('normal_hours');
            $overtime = collect($lines)->sum(fn ($line) => (float) ($line['overtime_hours'] ?? 0));

            $timesheet = Timesheet::query()->create([
                'bus_id' => $employee->bus_id,
                'employee_id' => $employee->id,
                'payroll_period_id' => $data['payroll_period_id'] ?? null,
                'week_start' => $weekStart,
                'week_end' => $weekEnd,
                'status' => 'draft',
                'total_normal_hours' => $normal,
                'total_overtime_hours' => $overtime,
                'remarks' => $data['remarks'] ?? null,
                'created_by' => $request->user()->id,
            ]);

            $this->replaceLines($timesheet, $lines);

            return $timesheet;
        });

        return $this->created(new TimesheetResource($timesheet->load('lines', 'employee')), 'Timesheet created.');
    }

    public function updateTimesheet(Request $request, Timesheet $timesheet): JsonResponse
    {
        if (! in_array($timesheet->status, ['draft', 'rejected'], true)) {
            return $this->fail('Only draft or rejected timesheets can be edited.', 422);
        }

        $data = $request->validate([
            'remarks' => ['nullable', 'string'],
            'lines' => ['required', 'array', 'min:1'],
            'lines.*.work_date' => ['nullable', 'date'],
            'lines.*.date' => ['nullable', 'date'],
            'lines.*.normal_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.overtime_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.weekend_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.holiday_hours' => ['nullable', 'numeric', 'min:0', 'max:24'],
            'lines.*.entry_time' => ['nullable', 'date_format:H:i'],
            'lines.*.exit_time' => ['nullable', 'date_format:H:i'],
            'lines.*.start_time' => ['nullable', 'date_format:H:i'],
            'lines.*.end_time' => ['nullable', 'date_format:H:i'],
            'lines.*.type' => ['nullable', 'string', 'max:24'],
            'lines.*.day_type' => ['nullable', 'string', 'max:24'],
            'lines.*.project_id' => ['nullable', 'integer'],
            'lines.*.cost_centre_id' => ['nullable', 'integer'],
            'lines.*.department_id' => ['nullable', 'integer'],
            'lines.*.activity' => ['nullable', 'string', 'max:160'],
            'lines.*.break_minutes' => ['nullable', 'integer', 'min:0'],
            'lines.*.remarks' => ['nullable', 'string'],
        ]);

        try {
            $lines = collect($data['lines'])->map(fn (array $line) => $this->timesheetImport->normaliseLine($line))->values()->all();
        } catch (\Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        DB::transaction(function () use ($timesheet, $data, $lines) {
            $timesheet->lines()->delete();
            $this->replaceLines($timesheet, $lines);
            $timesheet->forceFill([
                'remarks' => $data['remarks'] ?? $timesheet->remarks,
                'total_normal_hours' => collect($lines)->sum('normal_hours'),
                'total_overtime_hours' => collect($lines)->sum(fn ($line) => (float) ($line['overtime_hours'] ?? 0)),
            ])->save();
        });

        return $this->ok(new TimesheetResource($timesheet->fresh(['lines', 'employee'])), 'Timesheet updated.');
    }

    public function showTimesheet(Timesheet $timesheet): JsonResponse
    {
        return $this->ok(new TimesheetResource($timesheet->load(['employee', 'lines.project', 'lines.department', 'lines.costCentre', 'approvals'])));
    }

    public function submitTimesheet(Request $request, Timesheet $timesheet): JsonResponse
    {
        if (! in_array($timesheet->status, ['draft', 'rejected'], true)) {
            return $this->fail('This timesheet cannot be submitted in its current status.', 422);
        }

        DB::transaction(function () use ($timesheet, $request) {
            $timesheet->forceFill(['status' => 'submitted', 'submitted_by' => $request->user()->id, 'submitted_at' => now()])->save();
            $timesheet->lines()->update(['status' => 'submitted']);
            TimesheetApproval::query()->create([
                'timesheet_id' => $timesheet->id,
                'level' => 1,
                'stage' => 'supervisor',
                'status' => 'pending',
            ]);
        });

        return $this->ok(new TimesheetResource($timesheet->fresh(['lines', 'employee'])), 'Timesheet submitted for approval.');
    }

    public function approveTimesheet(Request $request, Timesheet $timesheet): JsonResponse
    {
        if (! in_array($timesheet->status, ['submitted', 'review'], true)) {
            return $this->fail('Only submitted timesheets can be approved.', 422);
        }

        DB::transaction(function () use ($timesheet, $request) {
            $timesheet->forceFill(['status' => 'approved', 'approved_by' => $request->user()->id, 'approved_at' => now()])->save();
            $timesheet->lines()->update(['status' => 'approved']);
            TimesheetApproval::query()->create([
                'timesheet_id' => $timesheet->id,
                'level' => 1,
                'stage' => 'supervisor',
                'actor_id' => $request->user()->id,
                'status' => 'approved',
                'comments' => $request->input('comments'),
                'acted_at' => now(),
            ]);
        });

        return $this->ok(new TimesheetResource($timesheet->fresh(['lines', 'employee'])), 'Timesheet approved and available to payroll.');
    }

    public function rejectTimesheet(Request $request, Timesheet $timesheet): JsonResponse
    {
        $data = $request->validate(['comments' => ['required', 'string', 'max:500']]);

        $timesheet->forceFill(['status' => 'rejected'])->save();
        TimesheetApproval::query()->create([
            'timesheet_id' => $timesheet->id,
            'level' => 1,
            'stage' => 'supervisor',
            'actor_id' => $request->user()->id,
            'status' => 'rejected',
            'comments' => $data['comments'],
            'acted_at' => now(),
        ]);

        return $this->ok(new TimesheetResource($timesheet->fresh(['lines', 'employee'])), 'Timesheet rejected.');
    }

    public function attendance(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = AttendanceRecord::query()->with(['employee.department', 'shift']);

        if (! $user->hasPermission('attendance.manage') && ! $user->hasPermission('timesheet.approve')) {
            if (! $user->employee) {
                return $this->ok([]);
            }
            $query->where('employee_id', $user->employee->id);
        }

        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->integer('employee_id'));
        }
        if ($request->filled('from')) {
            $query->whereDate('attendance_date', '>=', $request->date('from'));
        }
        if ($request->filled('to')) {
            $query->whereDate('attendance_date', '<=', $request->date('to'));
        }

        return $this->ok($query->orderByDesc('attendance_date')->paginate(50));
    }

    public function storeAttendance(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['required', 'integer', 'exists:employees,id'],
            'attendance_date' => ['required', 'date'],
            'clock_in' => ['nullable', 'date'],
            'clock_out' => ['nullable', 'date', 'after:clock_in'],
            'break_minutes' => ['nullable', 'integer', 'min:0'],
            'status' => ['sometimes', Rule::in(['present', 'absent', 'late', 'half_day', 'leave', 'holiday', 'remote', 'field'])],
            'source' => ['sometimes', Rule::in(['manual', 'biometric', 'mobile', 'qr', 'import', 'api'])],
            'shift_id' => ['nullable', 'integer', 'exists:shifts,id'],
            'latitude' => ['nullable', 'numeric', 'between:-90,90'],
            'longitude' => ['nullable', 'numeric', 'between:-180,180'],
            'work_mode' => ['sometimes', Rule::in(['office', 'remote', 'field'])],
            'notes' => ['nullable', 'string'],
        ]);

        $employee = Employee::query()->findOrFail($data['employee_id']);
        $data['bus_id'] = $employee->bus_id;
        $data['approved_by'] = $request->user()->id;

        $record = AttendanceRecord::query()->create($data);

        return $this->created($record, 'Attendance recorded.');
    }

    public function clockIn(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'latitude' => ['nullable', 'numeric', 'between:-90,90'],
            'longitude' => ['nullable', 'numeric', 'between:-180,180'],
            'work_mode' => ['sometimes', Rule::in(['office', 'remote', 'field'])],
            'shift_id' => ['nullable', 'integer', 'exists:shifts,id'],
        ]);

        $employee = $this->resolveEmployee($request, $data['employee_id'] ?? null);
        if (! $employee) {
            return $this->fail('No employee record is linked to this account.', 404);
        }

        $today = now()->toDateString();
        $existing = AttendanceRecord::query()->where('employee_id', $employee->id)->where('attendance_date', $today)->first();
        if ($existing && $existing->clock_in) {
            return $this->fail('You have already clocked in today.', 422);
        }

        $record = AttendanceRecord::query()->create([
            'bus_id' => $employee->bus_id,
            'employee_id' => $employee->id,
            'shift_id' => $data['shift_id'] ?? null,
            'attendance_date' => $today,
            'clock_in' => now(),
            'status' => 'present',
            'source' => 'mobile',
            'latitude' => $data['latitude'] ?? null,
            'longitude' => $data['longitude'] ?? null,
            'work_mode' => $data['work_mode'] ?? 'office',
        ]);

        return $this->created($record, 'Clocked in.');
    }

    public function clockOut(Request $request): JsonResponse
    {
        $data = $request->validate(['employee_id' => ['nullable', 'integer', 'exists:employees,id']]);
        $employee = $this->resolveEmployee($request, $data['employee_id'] ?? null);

        $record = AttendanceRecord::query()
            ->where('employee_id', $employee?->id)
            ->where('attendance_date', now()->toDateString())
            ->whereNull('clock_out')
            ->latest('clock_in')
            ->first();

        if (! $record) {
            return $this->fail('No open clock-in found for today.', 422);
        }

        $record->forceFill(['clock_out' => now()])->save();

        return $this->ok($record, 'Clocked out.');
    }

    public function overtime(Request $request): JsonResponse
    {
        $query = OvertimeRecord::query()->with('employee');
        $user = $request->user();

        if (! $user->hasPermission('overtime.approve') && ! $user->hasPermission('attendance.manage')) {
            $query->where('employee_id', $user->employee?->id ?? 0);
        }
        if ($request->filled('status')) {
            $query->where('status', $request->string('status'));
        }

        return $this->ok($query->orderByDesc('overtime_date')->paginate(50));
    }

    public function storeOvertime(Request $request): JsonResponse
    {
        $data = $request->validate([
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'payroll_period_id' => ['nullable', 'integer', 'exists:payroll_periods,id'],
            'overtime_date' => ['required', 'date'],
            'type' => ['required', Rule::in(['normal', 'weekend', 'public_holiday', 'night', 'shift', 'emergency'])],
            'hours' => ['required', 'numeric', 'min:0.25', 'max:24'],
            'multiplier' => ['nullable', 'numeric', 'min:1', 'max:5'],
            'hourly_rate' => ['nullable', 'numeric', 'min:0'],
            'amount' => ['nullable', 'numeric', 'min:0'],
        ]);

        $employee = $this->resolveEmployee($request, $data['employee_id'] ?? null);
        if (! $employee) {
            return $this->fail('No employee record found.', 422);
        }

        $data['bus_id'] = $employee->bus_id;
        $data['employee_id'] = $employee->id;
        $data['status'] = 'pending';

        return $this->created(OvertimeRecord::query()->create($data), 'Overtime submitted for approval.');
    }

    public function approveOvertime(Request $request, OvertimeRecord $overtime): JsonResponse
    {
        $overtime->forceFill(['status' => 'approved', 'approved_by' => $request->user()->id])->save();

        return $this->ok($overtime, 'Overtime approved.');
    }

    public function rejectOvertime(Request $request, OvertimeRecord $overtime): JsonResponse
    {
        $overtime->forceFill(['status' => 'rejected', 'approved_by' => $request->user()->id])->save();

        return $this->ok($overtime, 'Overtime rejected.');
    }

    public function shifts(): JsonResponse
    {
        return $this->ok(Shift::query()->orderBy('name')->get());
    }

    public function devices(): JsonResponse
    {
        return $this->ok(AttendanceDevice::query()->with('branch')->orderBy('name')->get());
    }

    public function storeDevice(Request $request): JsonResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:96'],
            'serial_number' => ['required', 'string', 'max:96', 'unique:attendance_devices,serial_number'],
            'device_type' => ['sometimes', Rule::in(['biometric', 'qr', 'gps', 'mobile', 'api'])],
            'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
            'ip_address' => ['nullable', 'ip'],
        ]);

        $apiKey = bin2hex(random_bytes(24));
        $device = AttendanceDevice::query()->create(array_merge($data, [
            'api_key_hash' => hash('sha256', $apiKey),
            'status' => 'active',
        ]));

        return $this->created(['device' => $device, 'api_key' => $apiKey], 'Device registered. Store the API key securely; it is shown only once.');
    }

    public function syncDevice(Request $request, AttendanceDevice $device): JsonResponse
    {
        $data = $request->validate([
            'records' => ['required', 'array', 'min:1'],
            'records.*.employee_number' => ['required', 'string'],
            'records.*.attendance_date' => ['required', 'date'],
            'records.*.clock_in' => ['nullable', 'date'],
            'records.*.clock_out' => ['nullable', 'date'],
            'records.*.status' => ['nullable', 'string', 'max:24'],
        ]);

        $imported = 0;
        $errors = [];

        foreach ($data['records'] as $index => $record) {
            $employee = Employee::query()->where('employee_number', $record['employee_number'])->first();
            if (! $employee) {
                $errors[] = 'Record '.($index + 1).': unknown employee '.$record['employee_number'];

                continue;
            }

            AttendanceRecord::query()->updateOrCreate(
                [
                    'employee_id' => $employee->id,
                    'attendance_date' => $record['attendance_date'],
                    'clock_in' => $record['clock_in'] ?? null,
                ],
                [
                    'bus_id' => $employee->bus_id,
                    'clock_out' => $record['clock_out'] ?? null,
                    'status' => $record['status'] ?? 'present',
                    'source' => 'biometric',
                    'device_id' => $device->serial_number,
                ]
            );
            $imported++;
        }

        $device->forceFill(['last_sync_at' => now()])->save();

        return $this->ok(['imported' => $imported, 'failed' => count($errors), 'errors' => $errors], 'Biometric attendance synchronized.');
    }

    public function storeShift(Request $request): JsonResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:96'],
            'code' => ['required', 'string', 'max:32'],
            'start_time' => ['required', 'date_format:H:i'],
            'end_time' => ['required', 'date_format:H:i'],
            'break_minutes' => ['nullable', 'integer', 'min:0'],
            'is_night_shift' => ['sometimes', 'boolean'],
            'days_of_week' => ['nullable', 'array'],
        ]);

        return $this->created(Shift::query()->create(array_merge($data, ['is_active' => true])), 'Shift created.');
    }

    private function replaceLines(Timesheet $timesheet, array $lines): void
    {
        foreach ($lines as $line) {
            $timesheet->lines()->create([
                'work_date' => $line['work_date'],
                'day_type' => $line['day_type'] ?? 'worked',
                'project_id' => $line['project_id'] ?? null,
                'department_id' => $line['department_id'] ?? null,
                'branch_id' => $line['branch_id'] ?? null,
                'cost_centre_id' => $line['cost_centre_id'] ?? null,
                'shift_id' => $line['shift_id'] ?? null,
                'activity' => $line['activity'] ?? null,
                'start_time' => $line['start_time'] ?? null,
                'end_time' => $line['end_time'] ?? null,
                'break_minutes' => $line['break_minutes'] ?? 0,
                'normal_hours' => $line['normal_hours'],
                'overtime_hours' => $line['overtime_hours'] ?? 0,
                'weekend_hours' => $line['weekend_hours'] ?? 0,
                'holiday_hours' => $line['holiday_hours'] ?? 0,
                'remarks' => $line['remarks'] ?? null,
                'status' => 'draft',
            ]);
        }
    }

    private function resolveEmployee(Request $request, ?int $employeeId): ?Employee
    {
        if ($employeeId && ($request->user()->hasPermission('attendance.manage') || $request->user()->employee?->id === $employeeId)) {
            return Employee::query()->find($employeeId);
        }

        return $request->user()->employee;
    }
}
