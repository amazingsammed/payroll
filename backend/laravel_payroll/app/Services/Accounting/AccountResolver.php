<?php

namespace App\Services\Accounting;

use App\Models\Account;
use App\Models\ContributionType;
use App\Models\DeductionType;
use App\Models\EarningType;
use App\Models\Employee;
use App\Models\PayrollAccountMapping;
use App\Models\PayrollRun;

class AccountResolver
{
    /** @var array<int, array<string, Account>> */
    private array $cache = [];

    public function resolve(PayrollRun $run, Employee $employee, string $componentType, ?int $componentId, string $side, ?Account $explicit = null): Account
    {
        if ($explicit) {
            return $explicit;
        }

        $mapping = PayrollAccountMapping::query()
            ->where('organization_id', $run->organization_id)
            ->where('component_type', $componentType)
            ->where('is_active', true)
            ->where(fn ($q) => $q->whereNull('component_id')->orWhere('component_id', $componentId))
            ->where(fn ($q) => $q->whereNull('payroll_group_id')->orWhere('payroll_group_id', $run->payroll_group_id))
            ->where(fn ($q) => $q->whereNull('employee_category')->orWhere('employee_category', $employee->employee_category))
            ->orderByRaw('CASE WHEN component_id IS NULL THEN 1 ELSE 0 END')
            ->orderBy('priority')
            ->first();

        if ($mapping) {
            $accountId = $side === 'debit' ? $mapping->debit_account_id : $mapping->credit_account_id;
            if ($accountId) {
                $account = $this->find($run->organization_id, (int) $accountId);
                if ($account) {
                    return $account;
                }
            }
        }

        if ($componentType === 'earning' && $componentId) {
            $type = EarningType::find($componentId);
            $accountId = $type?->account_id ?? ($side === 'debit' ? $type?->debit_account_id : $type?->credit_account_id);
            if ($accountId && ($account = $this->find($run->organization_id, (int) $accountId))) {
                return $account;
            }
            if ($type?->is_overtime) {
                return $this->byCode($run->organization_id, '5400');
            }
            if ($type?->is_bonus) {
                return $this->byCode($run->organization_id, '5500');
            }

            return $this->byCode($run->organization_id, '5100');
        }

        if ($componentType === 'deduction' && $componentId) {
            $type = DeductionType::find($componentId);
            $accountId = $type?->account_id ?? ($side === 'debit' ? $type?->debit_account_id : $type?->credit_account_id);
            if ($accountId && ($account = $this->find($run->organization_id, (int) $accountId))) {
                return $account;
            }

            return $this->byCode($run->organization_id, '2180');
        }

        if ($componentType === 'contribution' && $componentId) {
            $type = ContributionType::find($componentId);
            $accountId = $type?->account_id ?? ($side === 'debit' ? $type?->debit_account_id : $type?->credit_account_id);
            if ($accountId && ($account = $this->find($run->organization_id, (int) $accountId))) {
                return $account;
            }

            return $this->byCode($run->organization_id, '2180');
        }

        $defaults = [
            'employer_pension' => '5600',
            'paye' => '2110',
            'pension_tier1_employee' => '2120',
            'pension_tier1_employer' => '2130',
            'pension_tier2' => '2140',
            'pension_tier3' => '2150',
            'net_pay' => '2160',
            'loan' => '1140',
            'rounding' => '5999',
        ];

        return $this->byCode($run->organization_id, $defaults[$componentType] ?? '2180');
    }

    public function byCode(int $organizationId, string $code): Account
    {
        $accounts = $this->cache[$organizationId] ??= Account::query()
            ->where('organization_id', $organizationId)
            ->get()
            ->keyBy('code')
            ->all();

        $account = $accounts[$code] ?? null;
        if (! $account) {
            // Fallback: first active posting account so payroll never silently drops a line.
            $account = collect($accounts)->first(fn (Account $a) => ! $a->is_group && $a->is_active);
        }

        if (! $account) {
            throw new \RuntimeException("Chart of accounts for organization {$organizationId} has no usable account for code [{$code}].");
        }

        return $account;
    }

    private function find(int $organizationId, int $id): ?Account
    {
        $this->byCode($organizationId, '___warm');

        return collect($this->cache[$organizationId] ?? [])->first(fn (Account $a) => $a->id === $id);
    }

    public function flush(): void
    {
        $this->cache = [];
    }
}
