<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\Employee;
use App\Models\EmployeeCategory;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class EmployeeCategoryController extends ApiController
{
    public function index(): JsonResponse
    {
        return $this->ok(EmployeeCategory::query()->orderBy('sort_order')->orderBy('name')->get());
    }

    public function store(Request $request): JsonResponse
    {
        $orgId = app(TenantContext::class)->requireId();
        $category = EmployeeCategory::query()->create($request->validate($this->rules($orgId)) + ['bus_id' => $orgId]);

        return $this->created($category, 'Employee category created.');
    }

    public function update(Request $request, EmployeeCategory $employeeCategory): JsonResponse
    {
        $orgId = app(TenantContext::class)->requireId();
        $employeeCategory->update($request->validate($this->rules($orgId, $employeeCategory->id)));

        return $this->ok($employeeCategory->fresh(), 'Employee category updated.');
    }

    public function destroy(EmployeeCategory $employeeCategory): JsonResponse
    {
        if (Employee::query()->where('employee_category_id', $employeeCategory->id)->exists()) {
            return $this->fail('This category is assigned to employees. Deactivate it instead.', 422);
        }

        $employeeCategory->delete();

        return $this->ok(null, 'Employee category deleted.');
    }

    /**
     * @return array<string, array<int, mixed>>
     */
    private function rules(int $orgId, ?int $ignoreId = null): array
    {
        $code = $ignoreId ? 'sometimes' : 'required';

        return [
            'code' => [$code, 'string', 'max:32', Rule::unique('employee_categories', 'code')->where('bus_id', $orgId)->ignore($ignoreId)],
            'name' => ['required', 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'is_timesheet_based' => ['sometimes', 'boolean'],
            'is_active' => ['sometimes', 'boolean'],
            'sort_order' => ['sometimes', 'integer', 'min:0'],
        ];
    }
}
