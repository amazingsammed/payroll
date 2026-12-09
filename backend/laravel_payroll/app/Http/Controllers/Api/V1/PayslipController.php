<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\PayslipResource;
use App\Models\PayrollRun;
use App\Models\Payslip;
use App\Services\Payroll\PayrollLifecycleService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PayslipController extends ApiController
{
    public function __construct(private readonly PayrollLifecycleService $lifecycle) {}

    public function index(Request $request): JsonResponse
    {
        $user = $request->user();
        $query = Payslip::query()->with('employee');

        if (! $user->hasPermission('payslip.view') || $request->boolean('mine')) {
            if (! $user->employee) {
                return $this->ok([]);
            }
            $query->where('employee_id', $user->employee->id);
        }

        foreach (['employee_id', 'period_code'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        $query->whereNotNull('published_at');

        return PayslipResource::collection($query->orderByDesc('id')->paginate(25))->additional([
            'success' => true,
            'message' => 'Payslips retrieved.',
        ])->response();
    }

    public function show(Request $request, Payslip $payslip): JsonResponse
    {
        if (! $this->canAccess($request, $payslip)) {
            return $this->fail('You do not have access to this payslip.', 403);
        }

        return $this->ok(new PayslipResource($payslip->load('employee')));
    }

    public function pdf(Request $request, Payslip $payslip)
    {
        if (! $this->canAccess($request, $payslip)) {
            abort(403);
        }

        $payslip->load(['employee.organization', 'employee.department', 'employee.branch', 'employee.salaryGrade', 'employee.jobGrade', 'employee.salaryStep', 'employee.payrollGroup']);
        $data = $payslip->snapshot ?? [];
        $employee = $payslip->employee;
        $organization = $employee->organization;

        return Pdf::loadView('payslips.pdf', compact('payslip', 'employee', 'organization', 'data'))
            ->setPaper('a4')
            ->download($payslip->payslip_number.'.pdf');
    }

    public function publish(Request $request, Payslip $payslip): JsonResponse
    {
        $payslip->forceFill(['published_at' => $payslip->published_at ?? now()])->save();

        return $this->ok(new PayslipResource($payslip), 'Payslip published.');
    }

    public function publishRun(Request $request, PayrollRun $run): JsonResponse
    {
        $count = $this->lifecycle->publishPayslips($run);

        return $this->ok(['published' => $count], 'Payslips published.');
    }

    private function canAccess(Request $request, Payslip $payslip): bool
    {
        $user = $request->user();

        return ($user->employee && $user->employee->id === $payslip->employee_id)
            || $user->hasPermission('payslip.view');
    }
}
