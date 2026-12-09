<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Requests\EmployeeRequest;
use App\Http\Resources\EmployeeResource;
use App\Http\Resources\EmploymentContractResource;
use App\Models\Employee;
use App\Models\EmployeeDocument;
use App\Models\EmployeeEmploymentHistory;
use App\Models\SalaryGrade;
use App\Models\SalaryStep;
use App\Support\Money;
use App\Support\TenantContext;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;

class EmployeeController extends ApiController
{
    public function index(Request $request): JsonResponse
    {
        $query = Employee::query()->with(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'payrollGroup', 'location', 'costCentre', 'businessUnit', 'supervisor', 'salaryHistory']);

        if ($search = $request->string('search')->toString()) {
            $query->where(fn ($q) => $q->where('employee_number', 'like', "%{$search}%")
                ->orWhere('first_name', 'like', "%{$search}%")
                ->orWhere('last_name', 'like', "%{$search}%")
                ->orWhere('email', 'like', "%{$search}%")
                ->orWhere('ssnit_number', 'like', "%{$search}%"));
        }

        foreach (['department_id', 'branch_id', 'employee_category', 'employment_status', 'employment_type', 'payroll_group_id', 'job_grade_id', 'salary_grade_id', 'business_unit_id'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        $perPage = min(200, max(5, (int) $request->input('per_page', 25)));
        $employees = $query->orderBy('employee_number')->paginate($perPage)->withQueryString();

        return EmployeeResource::collection($employees)->additional([
            'success' => true,
            'message' => 'Employees retrieved.',
        ])->response();
    }

    public function store(EmployeeRequest $request): JsonResponse
    {
        $data = $request->validated();

        $employee = DB::transaction(function () use ($data, $request) {
            $salaryData = $this->extractSalary($data);

            $employee = Employee::query()->create(array_merge(
                collect($data)->except(['basic_salary', 'salary_effective_from', 'salary_reason'])->all(),
                ['organization_id' => app(TenantContext::class)->requireId(), 'created_by' => $request->user()->id]
            ));

            if ($salaryData) {
                $this->recordSalary($employee, $salaryData, 'initial');
            }

            EmployeeEmploymentHistory::query()->create([
                'organization_id' => $employee->organization_id,
                'employee_id' => $employee->id,
                'event_type' => 'hired',
                'effective_date' => $employee->employment_date,
                'to_values' => ['job_title' => $employee->job_title, 'department_id' => $employee->department_id, 'basic_salary' => $salaryData['basic_salary'] ?? null],
                'reason' => 'Employee onboarding',
                'created_by' => $request->user()->id,
            ]);

            return $employee;
        });

        return $this->created(new EmployeeResource($employee->load(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'salaryHistory'])), 'Employee created.');
    }

    public function show(Request $request, Employee $employee): JsonResponse
    {
        $user = $request->user();
        $self = $user->employee?->id === $employee->id;

        if (! $self && ! $user->hasPermission('employee.view')) {
            return $this->fail('You do not have permission to view this employee.', 403);
        }

        $employee->load(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'payrollGroup', 'location', 'costCentre', 'businessUnit', 'supervisor', 'contracts', 'salaryHistory', 'leaveBalances.leaveType', 'loans']);

        return $this->ok(new EmployeeResource($employee));
    }

    public function me(Request $request): JsonResponse
    {
        $employee = $request->user()->employee;

        if (! $employee) {
            return $this->fail('This user account is not linked to an employee record.', 404);
        }

        $employee->load(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'payrollGroup', 'location', 'costCentre', 'businessUnit', 'salaryHistory', 'leaveBalances.leaveType', 'loans']);

        return $this->ok(new EmployeeResource($employee));
    }

    public function update(EmployeeRequest $request, Employee $employee): JsonResponse
    {
        $data = $request->validated();
        $data = collect($data)->except(['basic_salary', 'salary_effective_from', 'salary_reason'])->all();

        if (! $request->user()->hasPermission('employee.update')) {
            $allowed = ['phone', 'email', 'residential_address', 'emergency_contact', 'next_of_kin'];
            $data = collect($data)->only($allowed)->all();
        }

        $employee->update($data);

        return $this->ok(new EmployeeResource($employee->fresh(['department', 'branch', 'salaryGrade', 'jobGrade', 'salaryStep', 'position', 'salaryHistory'])), 'Employee updated.');
    }

    public function destroy(Employee $employee): JsonResponse
    {
        $employee->delete();

        return $this->ok(null, 'Employee archived.');
    }

    public function salaryHistory(Employee $employee): JsonResponse
    {
        $rows = $employee->salaryHistory()
            ->with(['salaryGrade', 'jobGrade', 'salaryStep'])
            ->orderByDesc('effective_from')
            ->get()
            ->map(fn (EmployeeSalaryHistory $salary) => [
                'id' => $salary->id,
                'basic_salary' => $salary->basic_salary,
                'currency' => $salary->currency,
                'effective_from' => $salary->effective_from?->toDateString(),
                'effective_to' => $salary->effective_to?->toDateString(),
                'reason' => $salary->reason,
                'adjustment_percentage' => $salary->adjustment_percentage,
                'salary_grade' => $salary->salaryGrade ? [
                    'id' => $salary->salaryGrade->id,
                    'code' => $salary->salaryGrade->code,
                    'name' => $salary->salaryGrade->name,
                ] : null,
                'salary_step' => $salary->salary_step,
                'job_grade' => $salary->jobGrade ? ['name' => $salary->jobGrade->name] : null,
                'legacy_salary_step' => $salary->salaryStep ? ['step_number' => $salary->salaryStep->step_number] : null,
            ]);

        return $this->ok($rows);
    }

    public function adjustSalary(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'salary_grade_id' => ['nullable', 'integer', 'exists:salary_grades,id'],
            'salary_step' => ['nullable', 'integer', 'min:1'],
            'job_grade_id' => ['nullable', 'integer', 'exists:job_grades,id'],
            'salary_step_id' => ['nullable', 'integer', 'exists:salary_steps,id'],
            'basic_salary' => ['nullable', 'numeric', 'min:0'],
            'effective_from' => ['required', 'date'],
            'reason' => ['required', 'string', 'max:64'],
            'notes' => ['nullable', 'string'],
        ]);

        $effectiveFrom = $data['effective_from'];
        $grade = ! empty($data['salary_grade_id']) ? SalaryGrade::query()->find($data['salary_grade_id']) : null;
        $gradeBasic = $grade && ! empty($data['salary_step']) ? $grade->basicForStep((int) $data['salary_step']) : null;
        $step = ! empty($data['salary_step_id']) ? SalaryStep::find($data['salary_step_id']) : null;
        $basic = $data['basic_salary'] ?? $gradeBasic ?? $step?->basic_salary;

        if ($basic === null) {
            return $this->fail('A basic salary, salary grade step, or salary step is required.', 422);
        }

        $history = DB::transaction(function () use ($employee, $data, $basic, $effectiveFrom, $grade, $request) {
            $previous = $employee->salaryHistory()
                ->where('effective_from', '<', $effectiveFrom)
                ->orderByDesc('effective_from')
                ->first();

            if ($previous && ($previous->effective_to === null || $previous->effective_to->toDateString() >= $effectiveFrom)) {
                $previous->forceFill(['effective_to' => Carbon::parse($effectiveFrom)->subDay()->toDateString()])->save();
            }

            $history = $employee->salaryHistory()->create([
                'organization_id' => $employee->organization_id,
                'salary_grade_id' => $grade?->id ?? $employee->salary_grade_id,
                'salary_step' => $data['salary_step'] ?? $employee->salary_step,
                'job_grade_id' => $data['job_grade_id'] ?? $employee->job_grade_id,
                'salary_step_id' => $data['salary_step_id'] ?? $employee->salary_step_id,
                'basic_salary' => $basic,
                'currency' => $employee->payrollGroup?->currency ?? 'GHS',
                'previous_salary' => $previous?->basic_salary,
                'previous_job_grade_id' => $employee->job_grade_id,
                'previous_salary_step_id' => $employee->salary_step_id,
                'adjustment_percentage' => $previous && Money::from($previous->basic_salary)->isPositive()
                    ? round((Money::from($basic)->toFloat() - Money::from($previous->basic_salary)->toFloat()) / Money::from($previous->basic_salary)->toFloat() * 100, 4)
                    : null,
                'effective_from' => $effectiveFrom,
                'reason' => $data['reason'],
                'notes' => $data['notes'] ?? null,
                'approved_by' => $request->user()->id,
                'created_by' => $request->user()->id,
            ]);

            $employee->forceFill([
                'salary_grade_id' => $grade?->id ?? $employee->salary_grade_id,
                'salary_step' => $data['salary_step'] ?? $employee->salary_step,
                'job_grade_id' => $data['job_grade_id'] ?? $employee->job_grade_id,
                'salary_step_id' => $data['salary_step_id'] ?? $employee->salary_step_id,
            ])->save();

            EmployeeEmploymentHistory::query()->create([
                'organization_id' => $employee->organization_id,
                'employee_id' => $employee->id,
                'event_type' => 'salary_adjustment',
                'effective_date' => $effectiveFrom,
                'from_values' => ['basic_salary' => $previous?->basic_salary, 'job_grade_id' => $previous?->job_grade_id],
                'to_values' => ['basic_salary' => $basic, 'salary_grade_id' => $grade?->id ?? $employee->salary_grade_id, 'salary_step' => $data['salary_step'] ?? $employee->salary_step, 'job_grade_id' => $data['job_grade_id'] ?? $employee->job_grade_id, 'salary_step_id' => $data['salary_step_id'] ?? null],
                'reason' => $data['reason'],
                'approved_by' => $request->user()->id,
                'created_by' => $request->user()->id,
            ]);

            return $history;
        });

        return $this->created($history, 'Salary change recorded and effective-dated.');
    }

    public function contracts(Employee $employee): JsonResponse
    {
        return $this->ok(EmploymentContractResource::collection($employee->contracts()->orderByDesc('start_date')->get()));
    }

    public function storeContract(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'contract_number' => ['required', 'string', 'max:48'],
            'type' => ['required', Rule::in(['indefinite', 'fixed_term', 'casual', 'consultancy'])],
            'start_date' => ['required', 'date'],
            'end_date' => ['nullable', 'date', 'after_or_equal:start_date'],
            'probation_end_date' => ['nullable', 'date'],
            'terms' => ['nullable', 'string'],
            'contracted_salary' => ['nullable', 'numeric', 'min:0'],
            'document' => ['nullable', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:10240'],
        ]);

        if ($request->hasFile('document')) {
            $data['document_path'] = $request->file('document')->store('employees/'.$employee->id.'/contracts', 'local');
        }
        unset($data['document']);

        $contract = $employee->contracts()->create(array_merge($data, [
            'organization_id' => $employee->organization_id,
            'status' => 'active',
            'approved_by' => $request->user()->id,
        ]));

        return $this->created(new EmploymentContractResource($contract), 'Contract created.');
    }

    public function lifecycle(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'event_type' => ['required', Rule::in(['confirmation', 'promotion', 'transfer', 'suspension', 'resignation', 'termination', 'retirement', 'reengagement', 'probation'])],
            'effective_date' => ['required', 'date'],
            'reason' => ['nullable', 'string'],
            'department_id' => ['nullable', 'integer', 'exists:departments,id'],
            'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
            'position_id' => ['nullable', 'integer', 'exists:positions,id'],
            'salary_grade_id' => ['nullable', 'integer', 'exists:salary_grades,id'],
            'salary_step' => ['nullable', 'integer', 'min:1'],
            'job_grade_id' => ['nullable', 'integer', 'exists:job_grades,id'],
            'salary_step_id' => ['nullable', 'integer', 'exists:salary_steps,id'],
            'job_title' => ['nullable', 'string', 'max:160'],
            'exit_date' => ['nullable', 'date'],
            'exit_reason' => ['nullable', 'string', 'max:96'],
        ]);

        $before = $employee->only(['employment_status', 'department_id', 'branch_id', 'position_id', 'salary_grade_id', 'salary_step', 'job_grade_id', 'salary_step_id', 'job_title']);

        $updates = match ($data['event_type']) {
            'confirmation' => ['employment_status' => 'confirmed', 'confirmation_date' => $data['effective_date']],
            'probation' => ['employment_status' => 'probation', 'probation_end_date' => $data['effective_date']],
            'suspension' => ['employment_status' => 'suspended'],
            'resignation' => ['employment_status' => 'resigned', 'exit_date' => $data['exit_date'] ?? $data['effective_date'], 'exit_reason' => $data['reason'] ?? 'Resignation'],
            'termination' => ['employment_status' => 'terminated', 'exit_date' => $data['exit_date'] ?? $data['effective_date'], 'exit_reason' => $data['reason'] ?? 'Termination'],
            'retirement' => ['employment_status' => 'retired', 'exit_date' => $data['exit_date'] ?? $data['effective_date'], 'exit_reason' => $data['reason'] ?? 'Retirement'],
            'reengagement' => ['employment_status' => 'active', 'exit_date' => null, 'exit_reason' => null],
            default => [],
        };

        foreach (['department_id', 'branch_id', 'position_id', 'salary_grade_id', 'salary_step', 'job_grade_id', 'salary_step_id', 'job_title'] as $field) {
            if (! empty($data[$field])) {
                $updates[$field] = $data[$field];
            }
        }

        DB::transaction(function () use ($employee, $data, $before, $updates, $request) {
            $employee->update($updates);

            EmployeeEmploymentHistory::query()->create([
                'organization_id' => $employee->organization_id,
                'employee_id' => $employee->id,
                'event_type' => $data['event_type'],
                'effective_date' => $data['effective_date'],
                'from_values' => $before,
                'to_values' => $employee->only(array_keys($before)),
                'reason' => $data['reason'] ?? null,
                'approved_by' => $request->user()->id,
                'created_by' => $request->user()->id,
            ]);
        });

        return $this->ok(new EmployeeResource($employee->fresh()), 'Employment lifecycle event recorded.');
    }

    public function employmentHistory(Employee $employee): JsonResponse
    {
        return $this->ok($employee->hasMany(EmployeeEmploymentHistory::class)->orderByDesc('effective_date')->get());
    }

    public function documents(Employee $employee): JsonResponse
    {
        return $this->ok($employee->hasMany(EmployeeDocument::class)->orderByDesc('created_at')->get());
    }

    public function storeDocument(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'document_type' => ['required', 'string', 'max:48'],
            'name' => ['required', 'string', 'max:160'],
            'file' => ['required', 'file', 'max:20480'],
            'expires_at' => ['nullable', 'date'],
        ]);

        $file = $request->file('file');
        $path = $file->store('employees/'.$employee->id.'/documents', 'local');

        $document = EmployeeDocument::query()->create([
            'organization_id' => $employee->organization_id,
            'employee_id' => $employee->id,
            'document_type' => $data['document_type'],
            'name' => $data['name'],
            'file_path' => $path,
            'mime_type' => $file->getClientMimeType(),
            'size_bytes' => $file->getSize(),
            'expires_at' => $data['expires_at'] ?? null,
            'uploaded_by' => $request->user()->id,
        ]);

        return $this->created($document, 'Document uploaded.');
    }

    public function downloadDocument(Request $request, Employee $employee, EmployeeDocument $document)
    {
        if ($document->employee_id !== $employee->id) {
            abort(404);
        }

        $isSelf = $request->user()->employee?->id === $employee->id;
        if (! $isSelf && ! $request->user()->hasPermission('employee.view')) {
            abort(403);
        }

        if (! Storage::disk('local')->exists($document->file_path)) {
            abort(404, 'Document file is missing.');
        }

        return Storage::disk('local')->download($document->file_path, $document->name);
    }

    private function extractSalary(array $data): ?array
    {
        $grade = ! empty($data['salary_grade_id']) ? SalaryGrade::query()->find($data['salary_grade_id']) : null;
        $stepNumber = ! empty($data['salary_step']) ? (int) $data['salary_step'] : null;
        $gradeBasic = $grade && $stepNumber ? $grade->basicForStep($stepNumber) : null;

        $step = ! empty($data['salary_step_id']) ? SalaryStep::find($data['salary_step_id']) : null;
        $basic = $data['basic_salary'] ?? $gradeBasic ?? $step?->basic_salary;

        if ($basic === null) {
            return null;
        }

        return [
            'basic_salary' => $basic,
            'salary_grade_id' => $grade?->id ?? ($data['salary_grade_id'] ?? null),
            'salary_step' => $stepNumber,
            'job_grade_id' => $data['job_grade_id'] ?? $step?->job_grade_id,
            'salary_step_id' => $data['salary_step_id'] ?? null,
            'effective_from' => $data['salary_effective_from'] ?? $data['employment_date'] ?? now()->toDateString(),
            'reason' => $data['salary_reason'] ?? 'initial',
        ];
    }

    private function recordSalary(Employee $employee, array $salary, string $defaultReason): void
    {
        $employee->salaryHistory()->create([
            'organization_id' => $employee->organization_id,
            'salary_grade_id' => $salary['salary_grade_id'] ?? null,
            'salary_step' => $salary['salary_step'] ?? null,
            'job_grade_id' => $salary['job_grade_id'] ?? null,
            'salary_step_id' => $salary['salary_step_id'] ?? null,
            'basic_salary' => $salary['basic_salary'],
            'currency' => $employee->payrollGroup?->currency ?? 'GHS',
            'effective_from' => $salary['effective_from'],
            'reason' => $salary['reason'] ?? $defaultReason,
            'created_by' => auth()->id(),
        ]);
    }
}
