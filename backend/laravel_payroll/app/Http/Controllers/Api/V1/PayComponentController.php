<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\ContributionType;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\EmployeeContribution;
use App\Models\EmployeeDeduction;
use App\Models\EmployeeEarning;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class PayComponentController extends ApiController
{
    public function index(Request $request, string $type): JsonResponse
    {
        $model = $this->model($type);
        $query = $model::query()->with('account');

        if ($request->boolean('active_only')) {
            $query->where('is_active', true);
        }
        if ($search = $request->string('search')->toString()) {
            $query->where(fn ($q) => $q->where('code', 'like', "%{$search}%")->orWhere('name', 'like', "%{$search}%"));
        }

        return $this->ok($query->orderBy('code')->get());
    }

    public function store(Request $request, string $type): JsonResponse
    {
        $model = $this->model($type);
        $data = $request->validate($this->rules($type, true));
        $record = $model::query()->create($data);

        return $this->created($record, 'Pay component created.');
    }

    public function update(Request $request, string $type, int $id): JsonResponse
    {
        $model = $this->model($type);
        $record = $model::query()->findOrFail($id);
        $record->update($request->validate($this->rules($type, false)));

        return $this->ok($record->fresh(), 'Pay component updated.');
    }

    public function destroy(string $type, int $id): JsonResponse
    {
        $model = $this->model($type);
        $record = $model::query()->findOrFail($id);

        if ($type === 'earning-types' && EmployeeEarning::query()->where('earning_type_id', $id)->where('is_active', true)->exists()) {
            return $this->fail('This earning type is assigned to employees and cannot be deleted. Deactivate it instead.', 422);
        }
        if ($type === 'deduction-types' && EmployeeDeduction::query()->where('deduction_type_id', $id)->where('is_active', true)->exists()) {
            return $this->fail('This deduction type is assigned to employees and cannot be deleted. Deactivate it instead.', 422);
        }
        if ($type === 'contribution-types' && EmployeeContribution::query()->where('contribution_type_id', $id)->where('is_active', true)->exists()) {
            return $this->fail('This contribution type is assigned to employees and cannot be deleted. Deactivate it instead.', 422);
        }

        $record->delete();

        return $this->ok(null, 'Pay component deleted.');
    }

    private function model(string $type): string
    {
        return match ($type) {
            'earning-types' => EarningType::class,
            'deduction-types' => DeductionType::class,
            'contribution-types' => ContributionType::class,
            default => abort(404, 'Unknown pay component type.'),
        };
    }

    private function rules(string $type, bool $creating): array
    {
        $r = $creating ? 'required' : 'sometimes';
        $common = [
            'code' => [$r, 'string', 'max:32'],
            'name' => [$r, 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'calculation_method' => ['sometimes', Rule::in(['fixed', 'percentage_basic', 'percent_basic', 'percentage_gross', 'percent_gross', 'percentage_of', 'percent_of', 'formula', 'hourly', 'daily', 'manual', 'performance', 'piece_rate'])],
            'amount' => ['sometimes', 'numeric'],
            'percentage' => ['nullable', 'numeric', 'between:0,100'],
            'formula' => ['nullable', 'string', 'max:500'],
            'frequency' => ['sometimes', Rule::in(['monthly', 'weekly', 'biweekly', 'daily', 'hourly', 'one_time'])],
            'employee_categories' => ['nullable', 'array'],
            'effective_from' => [$r, 'date'],
            'effective_to' => ['nullable', 'date', 'after_or_equal:effective_from'],
            'is_infinite' => ['sometimes', 'boolean'],
            'is_active' => ['sometimes', 'boolean'],
            'account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'debit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'credit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
        ];

        if ($type === 'contribution-types') {
            return array_merge($common, [
                'is_statutory' => ['sometimes', 'boolean'],
                'is_pensionable' => ['sometimes', 'boolean'],
                'priority' => ['sometimes', 'integer', 'min:1', 'max:999'],
            ]);
        }

        if ($type === 'earning-types') {
            return array_merge($common, [
                'base_earning_type_id' => ['nullable', 'integer', 'exists:earning_types,id'],
                'is_taxable' => ['sometimes', 'boolean'],
                'is_pensionable' => ['sometimes', 'boolean'],
                'is_tier3_pensionable' => ['sometimes', 'boolean'],
                'include_in_gross' => ['sometimes', 'boolean'],
                'include_in_leave' => ['sometimes', 'boolean'],
                'include_in_overtime' => ['sometimes', 'boolean'],
                'is_basic' => ['sometimes', 'boolean'],
                'is_bonus' => ['sometimes', 'boolean'],
                'is_overtime' => ['sometimes', 'boolean'],
                'is_commission' => ['sometimes', 'boolean'],
                'is_casual' => ['sometimes', 'boolean'],
                'tax_treatment' => ['sometimes', 'string', 'max:24'],
                'requires_approval' => ['sometimes', 'boolean'],
                'employment_types' => ['nullable', 'array'],
                'sort_order' => ['sometimes', 'integer', 'min:0'],
            ]);
        }

        $rules = array_merge($common, [
            'max_amount' => ['nullable', 'numeric', 'min:0'],
            'min_amount' => ['nullable', 'numeric', 'min:0'],
            'start_date' => ['nullable', 'date'],
            'end_date' => ['nullable', 'date', 'after_or_equal:start_date'],
            'priority' => ['sometimes', 'integer', 'min:1', 'max:999'],
            'is_taxable' => ['sometimes', 'boolean'],
            'is_pensionable' => ['sometimes', 'boolean'],
            'is_statutory' => ['sometimes', 'boolean'],
            'is_recurring' => ['sometimes', 'boolean'],
            'affects_net_pay' => ['sometimes', 'boolean'],
        ]);

        // Deduction types do not store a pay frequency; it is a monthly deduction by design.
        unset($rules['frequency']);

        return $rules;
    }
}
