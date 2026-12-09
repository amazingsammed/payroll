<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\PayrollGroup;
use App\Models\PayrollPeriod;
use App\Support\TenantContext;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class PayrollPeriodController extends ApiController
{
    public function index(): JsonResponse
    {
        return $this->ok(
            PayrollPeriod::query()
                ->with('payrollGroup')
                ->orderByDesc('start_date')
                ->get()
        );
    }

    public function store(Request $request): JsonResponse
    {
        $data = $this->validated($request);

        $data['payroll_group_id'] = $data['payroll_group_id']
            ?? PayrollGroup::query()->orderBy('id')->value('id')
            ?? PayrollGroup::query()->create([
                'organization_id' => app(TenantContext::class)->requireId(),
                'name' => 'Default Monthly',
                'code' => 'DEFAULT',
                'frequency' => 'monthly',
                'currency' => 'GHS',
                'status' => 'active',
            ])->id;

        $data['name'] = $data['name'] ?? $data['code'];
        $data['payment_date'] = $data['payment_date'] ?? $data['end_date'];
        $data['working_days'] = $data['working_days'] ?? $this->workingDays($data['start_date'], $data['end_date']);

        return $this->created(PayrollPeriod::query()->create($data), 'Payroll period created.');
    }

    public function update(Request $request, PayrollPeriod $payrollPeriod): JsonResponse
    {
        $data = $this->validated($request, $payrollPeriod);

        if (isset($data['start_date']) || isset($data['end_date'])) {
            $data['working_days'] = $this->workingDays(
                $data['start_date'] ?? $payrollPeriod->start_date->toDateString(),
                $data['end_date'] ?? $payrollPeriod->end_date->toDateString(),
            );
        }

        $payrollPeriod->update($data);

        return $this->ok($payrollPeriod->fresh('payrollGroup'), 'Payroll period updated.');
    }

    public function destroy(PayrollPeriod $payrollPeriod): JsonResponse
    {
        if ($payrollPeriod->runs()->exists()) {
            return $this->fail('Cannot delete a payroll period that has payroll runs.', 422);
        }

        $payrollPeriod->delete();

        return $this->ok(null, 'Payroll period deleted.');
    }

    /**
     * @return array<string, mixed>
     */
    private function validated(Request $request, ?PayrollPeriod $period = null): array
    {
        $creating = $period === null;

        return $request->validate([
            'code' => [$creating ? 'required' : 'sometimes', 'string', 'max:48'],
            'name' => ['nullable', 'string', 'max:96'],
            'payroll_group_id' => ['nullable', 'integer', 'exists:payroll_groups,id'],
            'accounting_period_id' => ['nullable', 'integer', 'exists:accounting_periods,id'],
            'start_date' => [$creating ? 'required' : 'sometimes', 'date'],
            'end_date' => [$creating ? 'required' : 'sometimes', 'date', 'after_or_equal:start_date'],
            'payment_date' => ['nullable', 'date'],
            'status' => ['sometimes', Rule::in(['open', 'data_collection', 'calculated', 'closed'])],
            'working_days' => ['sometimes', 'integer', 'min:0', 'max:31'],
            'settings' => ['nullable', 'array'],
        ]);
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
}
