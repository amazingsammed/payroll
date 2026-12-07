<?php

namespace App\Jobs;

use App\Models\PayrollRun;
use App\Models\User;
use App\Services\Payroll\PayrollCalculationService;
use App\Support\TenantContext;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;
use Throwable;

class CalculatePayrollRun implements ShouldQueue
{
    use Queueable;

    public int $tries = 3;

    public int $timeout = 1800;

    public function __construct(public int $payrollRunId, public ?int $userId = null) {}

    public function handle(PayrollCalculationService $calculator): void
    {
        $run = PayrollRun::query()->withoutGlobalScopes()->findOrFail($this->payrollRunId);

        app(TenantContext::class)->set($run->organization_id);

        if ($this->userId) {
            auth()->setUser(User::query()->withoutGlobalScopes()->find($this->userId));
        }

        $calculator->calculate($run);

        Log::info('Payroll run calculated in background', ['run_id' => $run->id, 'employees' => $run->employee_count]);
    }

    public function failed(Throwable $exception): void
    {
        Log::error('Payroll calculation job failed', [
            'run_id' => $this->payrollRunId,
            'message' => $exception->getMessage(),
        ]);
    }
}
