<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\SalaryGrade;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class SalaryGradeController extends ApiController
{
    public function index(): JsonResponse
    {
        $grades = SalaryGrade::query()->orderBy('name')->get()->map(fn (SalaryGrade $grade) => $this->payload($grade));

        return $this->ok($grades);
    }

    public function store(Request $request): JsonResponse
    {
        $data = $this->validated($request);

        $grade = SalaryGrade::query()->create([
            'organization_id' => app(TenantContext::class)->requireId(),
            'code' => $data['code'],
            'name' => $data['name'],
            'steps' => $this->normaliseSteps($data['steps']),
            'is_active' => $data['is_active'] ?? true,
        ]);

        return $this->created($this->payload($grade), 'Salary grade created.');
    }

    public function show(SalaryGrade $salaryGrade): JsonResponse
    {
        return $this->ok($this->payload($salaryGrade));
    }

    public function update(Request $request, SalaryGrade $salaryGrade): JsonResponse
    {
        $data = $this->validated($request, $salaryGrade);

        if (isset($data['steps'])) {
            $data['steps'] = $this->normaliseSteps($data['steps']);
        }

        $salaryGrade->update($data);

        return $this->ok($this->payload($salaryGrade->fresh()), 'Salary grade updated.');
    }

    public function destroy(SalaryGrade $salaryGrade): JsonResponse
    {
        if ($salaryGrade->employees()->exists()) {
            return $this->fail('Cannot delete a salary grade that is assigned to employees.', 422);
        }

        $salaryGrade->delete();

        return $this->ok(null, 'Salary grade archived.');
    }

    /**
     * @return array<string, mixed>
     */
    private function validated(Request $request, ?SalaryGrade $grade = null): array
    {
        $creating = $grade === null;

        return $request->validate([
            'code' => [
                $creating ? 'required' : 'sometimes',
                'string',
                'max:32',
                Rule::unique('salary_grades', 'code')
                    ->where('organization_id', app(TenantContext::class)->requireId())
                    ->ignore($grade?->id),
            ],
            'name' => [$creating ? 'required' : 'sometimes', 'string', 'max:160'],
            'steps' => [$creating ? 'required' : 'sometimes', 'array', 'min:1'],
            'steps.*.number' => ['required', 'integer', 'min:1', 'distinct'],
            'steps.*.monthly_basic' => ['required', 'numeric', 'min:0'],
            'is_active' => ['sometimes', 'boolean'],
        ]);
    }

    /**
     * @param  list<array{number: int|string, monthly_basic: float|int|string}>  $steps
     * @return list<array{number: int, monthly_basic: float}>
     */
    private function normaliseSteps(array $steps): array
    {
        return collect($steps)
            ->map(fn (array $step) => [
                'number' => (int) $step['number'],
                'monthly_basic' => (float) $step['monthly_basic'],
            ])
            ->sortBy('number')
            ->values()
            ->all();
    }

    /**
     * @return array<string, mixed>
     */
    private function payload(SalaryGrade $grade): array
    {
        return [
            'id' => $grade->id,
            'code' => $grade->code,
            'name' => $grade->name,
            'steps' => $grade->steps(),
            'step_count' => count($grade->steps()),
            'minimum_basic' => $grade->minimumBasic(),
            'maximum_basic' => $grade->maximumBasic(),
            'is_active' => $grade->is_active,
        ];
    }
}
