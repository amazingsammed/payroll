<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\AccountingPeriod;
use App\Models\AnalysisCode;
use App\Models\Branch;
use App\Models\Business;
use App\Models\BusinessUnit;
use App\Models\CostCentre;
use App\Models\Currency;
use App\Models\Department;
use App\Models\Employee;
use App\Models\EmployeeCategory;
use App\Models\JobGrade;
use App\Models\LegalEntity;
use App\Models\Location;
use App\Models\PayrollGroup;
use App\Models\PayrollPeriod;
use App\Models\Project;
use App\Models\SalaryGrade;
use App\Support\TenantContext;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class BusinessController extends ApiController
{
    private const TYPES = [
        'legal-entities' => LegalEntity::class,
        'branches' => Branch::class,
        'departments' => Department::class,
        'cost-centres' => CostCentre::class,
        'projects' => Project::class,
        'business-units' => BusinessUnit::class,
        'locations' => Location::class,
        'payroll-groups' => PayrollGroup::class,
        'accounting-periods' => AccountingPeriod::class,
        'currencies' => Currency::class,
        'payroll-periods' => PayrollPeriod::class,
    ];

    public function show(Request $request): JsonResponse
    {
        $org = Business::query()->with(['legalEntities', 'branches'])->findOrFail(app(TenantContext::class)->requireId());

        return $this->ok($org);
    }

    public function update(Request $request): JsonResponse
    {
        $org = Business::query()->findOrFail(app(TenantContext::class)->requireId());
        $data = $request->validate([
            'name' => ['sometimes', 'string', 'max:160'],
            'base_currency' => ['sometimes', 'string', 'size:3'],
            'timezone' => ['sometimes', 'string', 'max:64'],
            'settings' => ['nullable', 'array'],
            'logo_path' => ['nullable', 'string'],
        ]);

        $org->update($data);

        return $this->ok($org->fresh(), 'Business updated.');
    }

    public function meta(Request $request): JsonResponse
    {
        $orgId = app(TenantContext::class)->requireId();

        return $this->ok([
            'business' => Business::query()->findOrFail($orgId),
            'legal_entities' => LegalEntity::query()->orderBy('name')->get(),
            'branches' => Branch::query()->orderBy('name')->get(),
            'departments' => Department::query()->with('parent')->orderBy('name')->get(),
            'employee_categories' => EmployeeCategory::query()->where('is_active', true)->orderBy('sort_order')->orderBy('name')->get(),
            'job_grades' => JobGrade::query()->orderBy('name')->get(),
            'salary_grades' => SalaryGrade::query()->where('is_active', true)->orderBy('name')->get(),
            'analysis_codes' => AnalysisCode::query()->with('dimensions')->orderBy('name')->get(),
            'cost_centres' => CostCentre::query()->orderBy('name')->get(),
            'projects' => Project::query()->orderBy('name')->get(),
            'business_units' => BusinessUnit::query()->orderBy('name')->get(),
            'locations' => Location::query()->orderBy('name')->get(),
            'payroll_groups' => PayrollGroup::query()->orderBy('name')->get(),
            'accounting_periods' => AccountingPeriod::query()->orderByDesc('start_date')->get(),
            'payroll_periods' => PayrollPeriod::query()->with('payrollGroup')->orderByDesc('start_date')->get(),
            'currencies' => Currency::query()->where('is_active', true)->orderBy('code')->get(),
        ]);
    }

    public function index(Request $request, string $type): JsonResponse
    {
        $model = $this->model($type);
        $query = $model::query();

        if ($type === 'payroll-periods' && $request->filled('payroll_group_id')) {
            $query->where('payroll_group_id', $request->integer('payroll_group_id'));
        }

        return $this->ok($query->orderBy('id')->get());
    }

    public function store(Request $request, string $type): JsonResponse
    {
        $model = $this->model($type);
        $data = $request->validate($this->rules($type, true));

        if ($type === 'payroll-periods') {
            $data = $this->preparePayrollPeriod($data);
        }

        $record = $model::query()->create($data);

        return $this->created($record, 'Record created.');
    }

    public function updateRecord(Request $request, string $type, int $id): JsonResponse
    {
        $model = $this->model($type);
        $record = $model::query()->findOrFail($id);
        $record->update($request->validate($this->rules($type, false)));

        return $this->ok($record->fresh(), 'Record updated.');
    }

    public function destroy(string $type, int $id): JsonResponse
    {
        $model = $this->model($type);
        $record = $model::query()->findOrFail($id);

        if ($type === 'departments' && Employee::query()->where('department_id', $id)->exists()) {
            return $this->fail('Cannot delete a department that has employees assigned.', 422);
        }
        if ($type === 'branches' && Employee::query()->where('branch_id', $id)->exists()) {
            return $this->fail('Cannot delete a branch that has employees assigned.', 422);
        }
        if ($type === 'payroll-periods' && $record->runs()->exists()) {
            return $this->fail('Cannot delete a payroll period that has payroll runs.', 422);
        }

        $record->delete();

        return $this->ok(null, 'Record deleted.');
    }

    /**
     * @param  array<string, mixed>  $data
     * @return array<string, mixed>
     */
    private function preparePayrollPeriod(array $data): array
    {
        $data['payroll_group_id'] ??= PayrollGroup::query()->orderBy('id')->value('id')
            ?? PayrollGroup::query()->create([
                'bus_id' => app(TenantContext::class)->requireId(),
                'name' => 'Default Monthly',
                'code' => 'DEFAULT',
                'frequency' => 'monthly',
                'currency' => 'GHS',
                'status' => 'active',
            ])->id;

        $data['payment_date'] = $data['payment_date'] ?? $data['end_date'];
        $data['name'] = $data['name'] ?? $data['code'];

        if (empty($data['working_days'])) {
            $data['working_days'] = $this->workingDays($data['start_date'], $data['end_date']);
        }

        return $data;
    }

    private function workingDays(string $start, string $end): int
    {
        $count = 0;
        $cursor = Carbon::parse($start);
        $last = Carbon::parse($end);

        while ($cursor->lessThanOrEqualTo($last)) {
            if ($cursor->isWeekday()) {
                $count++;
            }
            $cursor->addDay();
        }

        return $count;
    }

    private function model(string $type): string
    {
        if (! isset(self::TYPES[$type])) {
            abort(404, "Unknown business resource [{$type}].");
        }

        return self::TYPES[$type];
    }

    private function rules(string $type, bool $creating): array
    {
        $required = $creating ? 'required' : 'sometimes';

        return match ($type) {
            'legal-entities' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32', Rule::unique('legal_entities', 'code')->where('bus_id', app(TenantContext::class)->id())->ignore(request()->route('id'))],
                'tin' => ['nullable', 'string', 'max:32'],
                'ssnit_employer_number' => ['nullable', 'string', 'max:32'],
                'address' => ['nullable', 'string'],
                'city' => ['nullable', 'string'],
                'phone' => ['nullable', 'string'],
                'email' => ['nullable', 'email'],
                'currency' => ['sometimes', 'string', 'size:3'],
                'fiscal_year_start_month' => ['sometimes', 'integer', 'min:1', 'max:12'],
                'status' => ['sometimes', 'string', 'max:24'],
            ],
            'branches' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'legal_entity_id' => ['nullable', 'integer', 'exists:legal_entities,id'],
                'city' => ['nullable', 'string'],
                'region' => ['nullable', 'string'],
                'address' => ['nullable', 'string'],
                'phone' => ['nullable', 'string'],
                'is_head_office' => ['sometimes', 'boolean'],
                'status' => ['sometimes', 'string', 'max:24'],
            ],
            'departments' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
                'parent_id' => ['nullable', 'integer', 'exists:departments,id'],
                'manager_employee_id' => ['nullable', 'integer', 'exists:employees,id'],
                'status' => ['sometimes', 'string', 'max:24'],
            ],
            'cost-centres' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
                'department_id' => ['nullable', 'integer', 'exists:departments,id'],
                'is_active' => ['sometimes', 'boolean'],
            ],
            'projects' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
                'start_date' => ['nullable', 'date'],
                'end_date' => ['nullable', 'date', 'after_or_equal:start_date'],
                'status' => ['sometimes', 'string', 'max:24'],
            ],
            'business-units' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'is_active' => ['sometimes', 'boolean'],
            ],
            'locations' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
                'address' => ['nullable', 'string'],
                'country_code' => ['sometimes', 'string', 'size:2'],
                'is_active' => ['sometimes', 'boolean'],
            ],
            'payroll-groups' => [
                'name' => [$required, 'string', 'max:160'],
                'code' => [$required, 'string', 'max:32'],
                'legal_entity_id' => ['nullable', 'integer', 'exists:legal_entities,id'],
                'branch_id' => ['nullable', 'integer', 'exists:branches,id'],
                'frequency' => ['sometimes', Rule::in(['monthly', 'weekly', 'biweekly', 'daily', 'hourly', 'contract'])],
                'currency' => ['sometimes', 'string', 'size:3'],
                'payment_day' => ['sometimes', 'integer', 'min:1', 'max:31'],
                'employee_selection_rule' => ['sometimes', Rule::in(['all', 'filters'])],
                'selection_filters' => ['nullable', 'array'],
                'status' => ['sometimes', 'string', 'max:24'],
            ],
            'accounting-periods' => [
                'name' => [$required, 'string', 'max:96'],
                'code' => [$required, 'string', 'max:16'],
                'legal_entity_id' => ['nullable', 'integer', 'exists:legal_entities,id'],
                'start_date' => [$required, 'date'],
                'end_date' => [$required, 'date', 'after_or_equal:start_date'],
                'status' => ['sometimes', 'string', 'max:24'],
                'is_locked' => ['sometimes', 'boolean'],
            ],
            'payroll-periods' => [
                'payroll_group_id' => ['nullable', 'integer', 'exists:payroll_groups,id'],
                'accounting_period_id' => ['nullable', 'integer', 'exists:accounting_periods,id'],
                'code' => [$required, 'string', 'max:48'],
                'name' => ['nullable', 'string', 'max:96'],
                'start_date' => [$required, 'date'],
                'end_date' => [$required, 'date', 'after_or_equal:start_date'],
                'payment_date' => ['nullable', 'date'],
                'status' => ['sometimes', Rule::in(['open', 'data_collection', 'calculated', 'closed'])],
                'working_days' => ['sometimes', 'integer', 'min:0', 'max:31'],
                'settings' => ['nullable', 'array'],
            ],
            'currencies' => [
                'code' => [$required, 'string', 'size:3'],
                'name' => [$required, 'string', 'max:64'],
                'symbol' => ['nullable', 'string', 'max:8'],
                'decimal_places' => ['sometimes', 'integer', 'min:0', 'max:4'],
                'is_active' => ['sometimes', 'boolean'],
            ],
            default => [],
        };
    }
}
