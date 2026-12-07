<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\EmployeeDeduction;
use App\Models\EmployeeEarning;
use App\Models\PayrollInput;
use App\Models\PayrollPeriod;
use App\Models\TaxRelief;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class CompensationAssignmentController extends ApiController
{
    public function employeeEarnings(Employee $employee): JsonResponse
    {
        return $this->ok($employee->earnings()->with('earningType')->get());
    }

    public function storeEmployeeEarning(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'earning_type_id' => ['required', 'integer', 'exists:earning_types,id'],
            'amount' => ['nullable', 'numeric', 'min:0'],
            'percentage' => ['nullable', 'numeric', 'between:0,100'],
            'effective_from' => ['required', 'date'],
            'effective_to' => ['nullable', 'date', 'after_or_equal:effective_from'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        $data['organization_id'] = $employee->organization_id;
        $data['status'] = 'approved';
        $data['approved_by'] = $request->user()->id;

        $assignment = $employee->earnings()->create($data);

        return $this->created($assignment->load('earningType'), 'Employee earning assigned.');
    }

    public function destroyEmployeeEarning(Employee $employee, EmployeeEarning $earning): JsonResponse
    {
        if ($earning->employee_id !== $employee->id) {
            abort(404);
        }
        $earning->delete();

        return $this->ok(null, 'Employee earning removed.');
    }

    public function employeeDeductions(Employee $employee): JsonResponse
    {
        return $this->ok($employee->deductions()->with('deductionType')->get());
    }

    public function storeEmployeeDeduction(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'deduction_type_id' => ['required', 'integer', 'exists:deduction_types,id'],
            'amount' => ['nullable', 'numeric', 'min:0'],
            'percentage' => ['nullable', 'numeric', 'between:0,100'],
            'balance' => ['nullable', 'numeric', 'min:0'],
            'remaining_balance' => ['nullable', 'numeric', 'min:0'],
            'start_date' => ['required', 'date'],
            'end_date' => ['nullable', 'date', 'after_or_equal:start_date'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        $data['organization_id'] = $employee->organization_id;
        $data['status'] = 'approved';
        $data['approved_by'] = $request->user()->id;

        $assignment = $employee->deductions()->create($data);

        return $this->created($assignment->load('deductionType'), 'Employee deduction assigned.');
    }

    public function destroyEmployeeDeduction(Employee $employee, EmployeeDeduction $deduction): JsonResponse
    {
        if ($deduction->employee_id !== $employee->id) {
            abort(404);
        }
        $deduction->delete();

        return $this->ok(null, 'Employee deduction removed.');
    }

    public function payrollInputs(Request $request): JsonResponse
    {
        $query = PayrollInput::query()->with(['employee', 'period']);

        if ($request->filled('payroll_period_id')) {
            $query->where('payroll_period_id', $request->integer('payroll_period_id'));
        }
        if ($request->filled('employee_id')) {
            $query->where('employee_id', $request->integer('employee_id'));
        }
        if ($request->filled('status')) {
            $query->where('status', $request->string('status'));
        }
        if ($request->filled('component_type')) {
            $query->where('component_type', $request->string('component_type'));
        }

        return $this->ok($query->orderByDesc('id')->paginate(50));
    }

    public function storePayrollInput(Request $request): JsonResponse
    {
        $data = $request->validate([
            'payroll_period_id' => ['required', 'integer', 'exists:payroll_periods,id'],
            'employee_id' => ['required', 'integer', 'exists:employees,id'],
            'component_type' => ['required', Rule::in(['earning', 'deduction'])],
            'component_id' => ['required', 'integer'],
            'amount' => ['required', 'numeric'],
            'quantity' => ['nullable', 'numeric'],
            'rate' => ['nullable', 'numeric'],
            'description' => ['nullable', 'string', 'max:255'],
            'source' => ['sometimes', Rule::in(['manual', 'import', 'api'])],
            'approve' => ['sometimes', 'boolean'],
        ]);

        $component = $data['component_type'] === 'earning'
            ? EarningType::query()->find($data['component_id'])
            : DeductionType::query()->find($data['component_id']);

        if (! $component) {
            return $this->fail('The selected pay component does not exist.', 422);
        }
        if ($component->organization_id !== app(\App\Support\TenantContext::class)->requireId()) {
            return $this->fail('The selected pay component belongs to another organization.', 422);
        }

        $period = PayrollPeriod::query()->findOrFail($data['payroll_period_id']);
        if (in_array($period->status, ['closed'], true)) {
            return $this->fail('Payroll inputs cannot be added to a closed period.', 422);
        }

        $data['organization_id'] = $period->organization_id;
        $data['status'] = ! empty($data['approve']) && $request->user()->hasPermission('payroll.approve') ? 'approved' : 'pending';
        $data['submitted_by'] = $request->user()->id;
        $data['approved_by'] = $data['status'] === 'approved' ? $request->user()->id : null;
        unset($data['approve']);

        $input = PayrollInput::query()->create($data);

        return $this->created($input->load(['employee', 'period']), 'Payroll input submitted.');
    }

    public function approvePayrollInput(PayrollInput $input): JsonResponse
    {
        $input->forceFill(['status' => 'approved', 'approved_by' => auth()->id()])->save();

        return $this->ok($input->fresh(), 'Payroll input approved.');
    }

    public function destroyPayrollInput(PayrollInput $input): JsonResponse
    {
        if ($input->status === 'approved' && $input->period?->status === 'closed') {
            return $this->fail('Payroll inputs for a closed period cannot be removed.', 422);
        }
        $input->delete();

        return $this->ok(null, 'Payroll input removed.');
    }

    public function taxReliefs(): JsonResponse
    {
        return $this->ok(TaxRelief::query()->orderBy('code')->get());
    }

    public function storeTaxRelief(Request $request): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:32'],
            'name' => ['required', 'string', 'max:160'],
            'monthly_amount' => ['required', 'numeric', 'min:0'],
            'calculation_method' => ['sometimes', Rule::in(['fixed', 'percentage'])],
            'percentage' => ['nullable', 'numeric', 'between:0,100'],
            'effective_from' => ['required', 'date'],
            'effective_to' => ['nullable', 'date', 'after_or_equal:effective_from'],
        ]);

        return $this->created(TaxRelief::query()->create($data), 'Tax relief created.');
    }
}
