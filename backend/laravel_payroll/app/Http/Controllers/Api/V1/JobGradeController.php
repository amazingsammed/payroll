<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\JobGrade;
use App\Models\SalaryStep;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class JobGradeController extends ApiController
{
    public function index(): JsonResponse
    {
        return $this->ok(JobGrade::query()->with(['steps' => fn ($q) => $q->orderBy('step_number')])->orderBy('level')->orderBy('name')->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:32'],
            'name' => ['required', 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'min_salary' => ['required', 'numeric', 'min:0'],
            'max_salary' => ['required', 'numeric', 'gte:min_salary'],
            'midpoint_salary' => ['nullable', 'numeric', 'min:0'],
            'currency' => ['sometimes', 'string', 'size:3'],
            'salary_frequency' => ['sometimes', Rule::in(['monthly', 'weekly', 'daily', 'hourly', 'annual'])],
            'level' => ['nullable', 'integer', 'min:1'],
            'employee_categories' => ['nullable', 'array'],
            'effective_from' => ['required', 'date'],
            'effective_to' => ['nullable', 'date', 'after:effective_from'],
            'status' => ['sometimes', 'string', 'max:24'],
        ]);

        $data['midpoint_salary'] = $data['midpoint_salary'] ?? (($data['min_salary'] + $data['max_salary']) / 2);

        return $this->created(JobGrade::query()->create($data), 'Job grade created.');
    }

    public function show(JobGrade $jobGrade): JsonResponse
    {
        return $this->ok($jobGrade->load(['steps' => fn ($q) => $q->orderBy('step_number'), 'employees']));
    }

    public function update(Request $request, JobGrade $jobGrade): JsonResponse
    {
        $data = $request->validate([
            'name' => ['sometimes', 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'min_salary' => ['sometimes', 'numeric', 'min:0'],
            'max_salary' => ['sometimes', 'numeric', 'gte:min_salary'],
            'midpoint_salary' => ['nullable', 'numeric', 'min:0'],
            'currency' => ['sometimes', 'string', 'size:3'],
            'level' => ['nullable', 'integer', 'min:1'],
            'employee_categories' => ['nullable', 'array'],
            'effective_from' => ['sometimes', 'date'],
            'effective_to' => ['nullable', 'date'],
            'status' => ['sometimes', 'string', 'max:24'],
        ]);

        $jobGrade->update($data);

        return $this->ok($jobGrade->fresh('steps'), 'Job grade updated.');
    }

    public function destroy(JobGrade $jobGrade): JsonResponse
    {
        if ($jobGrade->employees()->exists()) {
            return $this->fail('Cannot delete a grade that is assigned to employees.', 422);
        }

        $jobGrade->delete();

        return $this->ok(null, 'Job grade archived.');
    }

    public function storeStep(Request $request, JobGrade $jobGrade): JsonResponse
    {
        $data = $request->validate([
            'step_number' => ['required', 'integer', 'min:1'],
            'code' => ['nullable', 'string', 'max:32'],
            'name' => ['nullable', 'string', 'max:96'],
            'basic_salary' => ['required', 'numeric', 'min:0'],
            'effective_from' => ['required', 'date'],
            'effective_to' => ['nullable', 'date', 'after:effective_from'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        $step = $jobGrade->steps()->create(array_merge($data, ['organization_id' => $jobGrade->organization_id]));

        return $this->created($step, 'Salary step created.');
    }

    public function updateStep(Request $request, JobGrade $jobGrade, SalaryStep $step): JsonResponse
    {
        if ($step->job_grade_id !== $jobGrade->id) {
            abort(404);
        }

        $step->update($request->validate([
            'step_number' => ['sometimes', 'integer', 'min:1'],
            'name' => ['nullable', 'string', 'max:96'],
            'basic_salary' => ['sometimes', 'numeric', 'min:0'],
            'effective_from' => ['sometimes', 'date'],
            'effective_to' => ['nullable', 'date'],
            'is_active' => ['sometimes', 'boolean'],
        ]));

        return $this->ok($step->fresh(), 'Salary step updated.');
    }

    public function destroyStep(JobGrade $jobGrade, SalaryStep $step): JsonResponse
    {
        if ($step->job_grade_id !== $jobGrade->id) {
            abort(404);
        }
        $step->delete();

        return $this->ok(null, 'Salary step deleted.');
    }
}
