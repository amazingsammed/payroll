<?php

namespace App\Services\Accounting;

use App\Models\AnalysisDimension;
use App\Models\AnalysisDimensionValue;
use App\Models\Employee;
use App\Models\EmployeeAnalysisAllocation;
use App\Models\PayrollComponentAnalysisRule;
use Illuminate\Support\Collection;
use RuntimeException;

class AnalysisResolver
{
    /** @var array<string, mixed> */
    private array $dimensionCache = [];

    /** @var array<string, AnalysisDimensionValue|null> */
    private array $valueCache = [];

    /**
     * @return Collection<int, AnalysisDimension>
     */
    public function dimensions(int $organizationId): Collection
    {
        return $this->dimensionCache[$organizationId] ??= AnalysisDimension::query()
            ->where('organization_id', $organizationId)
            ->where('is_active', true)
            ->orderBy('slot_number')
            ->get();
    }

    /**
     * Resolve the split allocation percentages for a line.
     *
     * @return array<int, array{dimension_id: int, value_id: int, percentage: float}>|null
     */
    public function splitAllocations(Employee $employee, string $componentType, ?int $componentId): ?array
    {
        $dimensions = $this->dimensions($employee->organization_id);

        // Component-specific allocation rules take precedence.
        $componentRules = PayrollComponentAnalysisRule::query()
            ->where('organization_id', $employee->organization_id)
            ->where('component_type', $componentType)
            ->when($componentId, fn ($q) => $q->where('component_id', $componentId), fn ($q) => $q->whereNull('component_id'))
            ->orderBy('priority')
            ->get()
            ->groupBy('analysis_dimension_id');

        foreach ($componentRules as $dimensionId => $rules) {
            if ($rules->count() > 1) {
                $sum = (float) $rules->sum('percentage');
                if (abs($sum - 100) > 0.01) {
                    throw new RuntimeException("Analysis allocation rules for dimension {$dimensionId} total {$sum}%, expected 100%.");
                }

                return $rules->map(fn ($rule) => [
                    'dimension_id' => (int) $dimensionId,
                    'value_id' => (int) $rule->analysis_dimension_value_id,
                    'percentage' => (float) $rule->percentage,
                ])->values()->all();
            }
        }

        $employeeAllocations = EmployeeAnalysisAllocation::query()
            ->where('organization_id', $employee->organization_id)
            ->where('employee_id', $employee->id)
            ->orderBy('priority')
            ->get()
            ->groupBy('analysis_dimension_id');

        foreach ($employeeAllocations as $dimensionId => $allocations) {
            if ($allocations->count() > 1) {
                $sum = (float) $allocations->sum('percentage');
                if (abs($sum - 100) > 0.01) {
                    throw new RuntimeException("Employee analysis allocations for dimension {$dimensionId} total {$sum}%, expected 100%.");
                }

                return $allocations->map(fn ($allocation) => [
                    'dimension_id' => (int) $dimensionId,
                    'value_id' => (int) $allocation->analysis_dimension_value_id,
                    'percentage' => (float) $allocation->percentage,
                ])->values()->all();
            }
        }

        return null;
    }

    /**
     * Resolve up to ten dimension assignments for a journal line.
     *
     * @return array<int, int> dimension_id => value_id
     */
    public function assignments(Employee $employee, string $componentType, ?int $componentId): array
    {
        $dimensions = $this->dimensions($employee->organization_id);
        $assignments = [];

        foreach ($dimensions as $dimension) {
            $override = PayrollComponentAnalysisRule::query()
                ->where('organization_id', $employee->organization_id)
                ->where('component_type', $componentType)
                ->when($componentId, fn ($q) => $q->where('component_id', $componentId), fn ($q) => $q->whereNull('component_id'))
                ->where('analysis_dimension_id', $dimension->id)
                ->orderBy('priority')
                ->first();

            if ($override) {
                $assignments[$dimension->id] = (int) $override->analysis_dimension_value_id;
                continue;
            }

            $employeeAllocation = EmployeeAnalysisAllocation::query()
                ->where('organization_id', $employee->organization_id)
                ->where('employee_id', $employee->id)
                ->where('analysis_dimension_id', $dimension->id)
                ->first();

            if ($employeeAllocation) {
                $assignments[$dimension->id] = (int) $employeeAllocation->analysis_dimension_value_id;
                continue;
            }

            $value = $this->defaultValue($dimension, $employee);
            if ($value) {
                $assignments[$dimension->id] = $value->id;
            } elseif ($dimension->is_required) {
                throw new RuntimeException("Required analysis dimension [{$dimension->name}] has no value for employee {$employee->employee_number}.");
            }
        }

        return $assignments;
    }

    private function defaultValue(AnalysisDimension $dimension, Employee $employee): ?AnalysisDimensionValue
    {
        [$code, $name] = match ($dimension->dimension_type) {
            'organization' => [$employee->organization?->code ?? null, $employee->organization?->name],
            'legal_entity' => [$employee->legalEntity?->code, $employee->legalEntity?->name],
            'branch' => [$employee->branch?->code, $employee->branch?->name],
            'department' => [$employee->department?->code, $employee->department?->name],
            'cost_centre' => [$employee->costCentre?->code, $employee->costCentre?->name],
            'employee' => [$employee->employee_number, $employee->full_name],
            'position' => [$employee->position?->code, $employee->position?->title],
            'payroll_group' => [$employee->payrollGroup?->code, $employee->payrollGroup?->name],
            'business_unit' => [$employee->businessUnit?->code, $employee->businessUnit?->name],
            default => [null, null],
        };

        if (! $code) {
            return null;
        }

        $cacheKey = $dimension->id.'|'.$code;

        if (array_key_exists($cacheKey, $this->valueCache)) {
            return $this->valueCache[$cacheKey];
        }

        $value = AnalysisDimensionValue::query()
            ->where('analysis_dimension_id', $dimension->id)
            ->where('code', $code)
            ->first();

        if (! $value) {
            $value = AnalysisDimensionValue::query()->create([
                'organization_id' => $employee->organization_id,
                'analysis_dimension_id' => $dimension->id,
                'code' => $code,
                'name' => $name ?? $code,
                'is_active' => true,
                'metadata' => ['auto_created' => true],
            ]);
        }

        return $this->valueCache[$cacheKey] = $value;
    }

    public function flush(): void
    {
        $this->dimensionCache = [];
        $this->valueCache = [];
    }
}
