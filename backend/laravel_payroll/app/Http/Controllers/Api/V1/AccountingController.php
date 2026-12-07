<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Resources\JournalResource;
use App\Models\Account;
use App\Models\AnalysisDimension;
use App\Models\AnalysisDimensionValue;
use App\Models\Employee;
use App\Models\EmployeeAnalysisAllocation;
use App\Models\Journal;
use App\Models\JournalLine;
use App\Models\PayrollAccountMapping;
use App\Models\PayrollComponentAnalysisRule;
use App\Services\Accounting\JournalService;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class AccountingController extends ApiController
{
    public function __construct(private readonly JournalService $journals) {}

    public function accounts(Request $request): JsonResponse
    {
        $query = Account::query()->with('parent');
        if ($request->boolean('postable')) {
            $query->where('is_group', false)->where('is_active', true);
        }

        return $this->ok($query->orderBy('code')->get());
    }

    public function storeAccount(Request $request): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:32'],
            'name' => ['required', 'string', 'max:160'],
            'type' => ['required', Rule::in(['asset', 'liability', 'equity', 'income', 'expense'])],
            'parent_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'normal_balance' => ['sometimes', Rule::in(['debit', 'credit'])],
            'currency' => ['sometimes', 'string', 'size:3'],
            'is_group' => ['sometimes', 'boolean'],
            'is_active' => ['sometimes', 'boolean'],
            'description' => ['nullable', 'string'],
        ]);

        $data['normal_balance'] = $data['normal_balance'] ?? (in_array($data['type'], ['asset', 'expense'], true) ? 'debit' : 'credit');

        return $this->created(Account::query()->create($data), 'Account created.');
    }

    public function updateAccount(Request $request, Account $account): JsonResponse
    {
        $account->update($request->validate([
            'name' => ['sometimes', 'string', 'max:160'],
            'type' => ['sometimes', Rule::in(['asset', 'liability', 'equity', 'income', 'expense'])],
            'parent_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'normal_balance' => ['sometimes', Rule::in(['debit', 'credit'])],
            'is_group' => ['sometimes', 'boolean'],
            'is_active' => ['sometimes', 'boolean'],
            'description' => ['nullable', 'string'],
        ]));

        return $this->ok($account->fresh(), 'Account updated.');
    }

    public function destroyAccount(Account $account): JsonResponse
    {
        if (JournalLine::query()->where('account_id', $account->id)->exists()) {
            return $this->fail('This account has journal activity and cannot be deleted. Deactivate it instead.', 422);
        }
        if ($account->children()->exists()) {
            return $this->fail('This account has child accounts and cannot be deleted.', 422);
        }
        $account->delete();

        return $this->ok(null, 'Account deleted.');
    }

    public function journals(Request $request): JsonResponse
    {
        $query = Journal::query()->with(['accountingPeriod']);

        foreach (['type', 'status'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        return JournalResource::collection($query->orderByDesc('id')->paginate(25))->additional([
            'success' => true,
            'message' => 'Journals retrieved.',
        ])->response();
    }

    public function showJournal(Journal $journal): JsonResponse
    {
        return $this->ok(new JournalResource($journal->load([
            'lines.account',
            'lines.analysisAssignments.dimension',
            'lines.analysisAssignments.value',
            'accountingPeriod',
        ])));
    }

    public function storeJournal(Request $request): JsonResponse
    {
        $data = $request->validate([
            'journal_date' => ['required', 'date'],
            'description' => ['required', 'string', 'max:255'],
            'reference' => ['nullable', 'string', 'max:64'],
            'accounting_period_id' => ['nullable', 'integer', 'exists:accounting_periods,id'],
            'currency' => ['sometimes', 'string', 'size:3'],
            'lines' => ['required', 'array', 'min:2'],
            'lines.*.account_id' => ['required', 'integer', 'exists:accounts,id'],
            'lines.*.debit' => ['nullable', 'numeric', 'min:0'],
            'lines.*.credit' => ['nullable', 'numeric', 'min:0'],
            'lines.*.description' => ['required', 'string', 'max:255'],
            'lines.*.employee_id' => ['nullable', 'integer', 'exists:employees,id'],
            'lines.*.analysis' => ['nullable', 'array'],
        ]);

        $debit = collect($data['lines'])->sum(fn ($line) => (float) ($line['debit'] ?? 0));
        $credit = collect($data['lines'])->sum(fn ($line) => (float) ($line['credit'] ?? 0));

        if (round($debit, 2) !== round($credit, 2)) {
            return $this->fail("The journal does not balance. Debits {$debit} vs credits {$credit}.", 422);
        }
        if (collect($data['lines'])->contains(fn ($line) => (float) ($line['debit'] ?? 0) > 0 && (float) ($line['credit'] ?? 0) > 0)) {
            return $this->fail('A journal line cannot contain both a debit and a credit.', 422);
        }

        $journal = DB::transaction(function () use ($data, $request) {
            $journal = Journal::query()->create([
                'organization_id' => app(\App\Support\TenantContext::class)->requireId(),
                'accounting_period_id' => $data['accounting_period_id'] ?? null,
                'journal_number' => 'MAN-'.now()->format('YmdHis').'-'.random_int(100, 999),
                'type' => 'manual',
                'journal_date' => $data['journal_date'],
                'description' => $data['description'],
                'reference' => $data['reference'] ?? null,
                'currency' => $data['currency'] ?? 'GHS',
                'total_debit' => number_format($debit, 2, '.', ''),
                'total_credit' => number_format($credit, 2, '.', ''),
                'status' => 'draft',
                'created_by' => $request->user()->id,
            ]);

            foreach ($data['lines'] as $index => $line) {
                $journalLine = $journal->lines()->create([
                    'line_number' => $index + 1,
                    'account_id' => $line['account_id'],
                    'debit' => number_format((float) ($line['debit'] ?? 0), 2, '.', ''),
                    'credit' => number_format((float) ($line['credit'] ?? 0), 2, '.', ''),
                    'description' => $line['description'],
                    'employee_id' => $line['employee_id'] ?? null,
                ]);

                foreach (($line['analysis'] ?? []) as $dimensionId => $valueId) {
                    $journalLine->analysisAssignments()->create([
                        'analysis_dimension_id' => (int) $dimensionId,
                        'analysis_dimension_value_id' => (int) $valueId,
                    ]);
                }
            }

            return $journal;
        });

        return $this->created(new JournalResource($journal->load('lines.account', 'lines.analysisAssignments.dimension', 'lines.analysisAssignments.value')), 'Journal created.');
    }

    public function approveJournal(Journal $journal): JsonResponse
    {
        try {
            $journal = $this->journals->approve($journal);
        } catch (\RuntimeException $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new JournalResource($journal), 'Journal approved.');
    }

    public function postJournal(Journal $journal): JsonResponse
    {
        try {
            $journal = $this->journals->post($journal);
        } catch (\RuntimeException $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new JournalResource($journal), 'Journal posted. Posted journals are immutable.');
    }

    public function reverseJournal(Request $request, Journal $journal): JsonResponse
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:500']]);

        try {
            $reversal = $this->journals->reverse($journal, $data['reason']);
        } catch (\RuntimeException $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(new JournalResource($reversal), 'Journal reversed.');
    }

    public function trialBalance(Request $request): JsonResponse
    {
        $rows = $this->journals->trialBalance(
            app(\App\Support\TenantContext::class)->requireId(),
            $request->filled('accounting_period_id') ? $request->integer('accounting_period_id') : null
        );

        return $this->ok([
            'rows' => $rows,
            'total_debit' => collect($rows)->reduce(fn ($c, $r) => $c->add($r['debit']), Money::zero())->toDecimal(),
            'total_credit' => collect($rows)->reduce(fn ($c, $r) => $c->add($r['credit']), Money::zero())->toDecimal(),
        ]);
    }

    public function analysisDimensions(): JsonResponse
    {
        return $this->ok(AnalysisDimension::query()->with(['values' => fn ($q) => $q->orderBy('code')])->orderBy('slot_number')->get());
    }

    public function storeAnalysisDimension(Request $request): JsonResponse
    {
        $data = $request->validate([
            'slot_number' => ['required', 'integer', 'between:1,10'],
            'code' => ['required', 'string', 'max:32'],
            'name' => ['required', 'string', 'max:96'],
            'dimension_type' => ['required', 'string', 'max:32'],
            'is_active' => ['sometimes', 'boolean'],
            'is_required' => ['sometimes', 'boolean'],
        ]);

        return $this->created(AnalysisDimension::query()->create($data), 'Analysis dimension created.');
    }

    public function updateAnalysisDimension(Request $request, AnalysisDimension $dimension): JsonResponse
    {
        $dimension->update($request->validate([
            'name' => ['sometimes', 'string', 'max:96'],
            'code' => ['sometimes', 'string', 'max:32'],
            'dimension_type' => ['sometimes', 'string', 'max:32'],
            'is_active' => ['sometimes', 'boolean'],
            'is_required' => ['sometimes', 'boolean'],
        ]));

        return $this->ok($dimension->fresh('values'), 'Analysis dimension updated.');
    }

    public function storeAnalysisValue(Request $request, AnalysisDimension $dimension): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:64'],
            'name' => ['required', 'string', 'max:160'],
            'parent_id' => ['nullable', 'integer', 'exists:analysis_dimension_values,id'],
            'metadata' => ['nullable', 'array'],
        ]);

        $value = $dimension->values()->create(array_merge($data, [
            'organization_id' => $dimension->organization_id,
            'is_active' => true,
        ]));

        return $this->created($value, 'Analysis value created.');
    }

    public function updateAnalysisValue(Request $request, AnalysisDimensionValue $value): JsonResponse
    {
        $value->update($request->validate([
            'name' => ['sometimes', 'string', 'max:160'],
            'is_active' => ['sometimes', 'boolean'],
            'metadata' => ['nullable', 'array'],
        ]));

        return $this->ok($value->fresh(), 'Analysis value updated.');
    }

    public function mappings(Request $request): JsonResponse
    {
        $query = PayrollAccountMapping::query()->with(['debitAccount', 'creditAccount']);
        if ($request->filled('component_type')) {
            $query->where('component_type', $request->string('component_type'));
        }

        return $this->ok($query->orderBy('component_type')->get());
    }

    public function storeMapping(Request $request): JsonResponse
    {
        $data = $request->validate([
            'payroll_group_id' => ['nullable', 'integer', 'exists:payroll_groups,id'],
            'employee_category' => ['nullable', 'string', 'max:32'],
            'component_type' => ['required', 'string', 'max:24'],
            'component_id' => ['nullable', 'integer'],
            'debit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'credit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'priority' => ['sometimes', 'integer', 'min:1'],
        ]);

        return $this->created(PayrollAccountMapping::query()->create($data), 'Account mapping created.');
    }

    public function updateMapping(Request $request, PayrollAccountMapping $mapping): JsonResponse
    {
        $mapping->update($request->validate([
            'debit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'credit_account_id' => ['nullable', 'integer', 'exists:accounts,id'],
            'priority' => ['sometimes', 'integer', 'min:1'],
            'is_active' => ['sometimes', 'boolean'],
        ]));

        return $this->ok($mapping->fresh(), 'Account mapping updated.');
    }

    public function destroyMapping(PayrollAccountMapping $mapping): JsonResponse
    {
        $mapping->delete();

        return $this->ok(null, 'Account mapping deleted.');
    }

    public function componentAnalysisRules(Request $request): JsonResponse
    {
        return $this->ok(PayrollComponentAnalysisRule::query()->with(['dimension', 'value'])
            ->when($request->filled('component_type'), fn ($q) => $q->where('component_type', $request->string('component_type')))
            ->get());
    }

    public function storeComponentAnalysisRule(Request $request): JsonResponse
    {
        $data = $request->validate([
            'component_type' => ['required', 'string', 'max:24'],
            'component_id' => ['nullable', 'integer'],
            'analysis_dimension_id' => ['required', 'integer', 'exists:analysis_dimensions,id'],
            'analysis_dimension_value_id' => ['required', 'integer', 'exists:analysis_dimension_values,id'],
            'percentage' => ['required', 'numeric', 'between:0.01,100'],
            'priority' => ['sometimes', 'integer'],
        ]);

        return $this->created(PayrollComponentAnalysisRule::query()->create($data), 'Component analysis rule created.');
    }

    public function employeeAllocations(Employee $employee): JsonResponse
    {
        return $this->ok(EmployeeAnalysisAllocation::query()->with(['dimension', 'value'])->where('employee_id', $employee->id)->get());
    }

    public function storeEmployeeAllocation(Request $request, Employee $employee): JsonResponse
    {
        $data = $request->validate([
            'allocations' => ['required', 'array', 'min:1'],
            'allocations.*.analysis_dimension_id' => ['required', 'integer', 'exists:analysis_dimensions,id'],
            'allocations.*.analysis_dimension_value_id' => ['required', 'integer', 'exists:analysis_dimension_values,id'],
            'allocations.*.percentage' => ['required', 'numeric', 'between:0.01,100'],
        ]);

        $grouped = collect($data['allocations'])->groupBy('analysis_dimension_id');
        foreach ($grouped as $dimensionId => $allocations) {
            if ($allocations->count() > 1 && abs($allocations->sum('percentage') - 100) > 0.01) {
                return $this->fail("Allocations for dimension {$dimensionId} must total exactly 100%.", 422);
            }
        }

        DB::transaction(function () use ($employee, $data) {
            EmployeeAnalysisAllocation::query()->where('employee_id', $employee->id)->delete();
            foreach ($data['allocations'] as $allocation) {
                EmployeeAnalysisAllocation::query()->create([
                    'organization_id' => $employee->organization_id,
                    'employee_id' => $employee->id,
                    'analysis_dimension_id' => $allocation['analysis_dimension_id'],
                    'analysis_dimension_value_id' => $allocation['analysis_dimension_value_id'],
                    'percentage' => $allocation['percentage'],
                ]);
            }
        });

        return $this->ok(EmployeeAnalysisAllocation::query()->with(['dimension', 'value'])->where('employee_id', $employee->id)->get(), 'Analytic allocation rules saved.');
    }

    public function ledger(Request $request): JsonResponse
    {
        $query = JournalLine::query()
            ->with(['journal', 'account', 'analysisAssignments.dimension', 'analysisAssignments.value'])
            ->whereHas('journal', fn ($q) => $q->where('status', 'posted'));

        foreach (['account_id', 'employee_id'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }

        if ($request->filled('from')) {
            $query->whereHas('journal', fn ($q) => $q->whereDate('journal_date', '>=', $request->date('from')));
        }
        if ($request->filled('to')) {
            $query->whereHas('journal', fn ($q) => $q->whereDate('journal_date', '<=', $request->date('to')));
        }

        return $this->ok($query->orderByDesc('id')->paginate(100));
    }
}
