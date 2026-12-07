<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\StatutoryRuleSet;
use App\Models\StatutorySettingAudit;
use App\Services\Statutory\GhanaStatutoryService;
use App\Support\Money;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class StatutoryController extends ApiController
{
    public function __construct(private readonly GhanaStatutoryService $statutory) {}

    public function index(): JsonResponse
    {
        return $this->ok(StatutoryRuleSet::query()
            ->with(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule'])
            ->orderByDesc('effective_from')
            ->get());
    }

    public function show(StatutoryRuleSet $ruleSet): JsonResponse
    {
        return $this->ok($ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule']));
    }

    public function store(Request $request): JsonResponse
    {
        $data = $this->validatePayload($request);

        $ruleSet = DB::transaction(function () use ($data, $request) {
            $ruleSet = StatutoryRuleSet::query()->create([
                'country_code' => $data['country_code'] ?? 'GH',
                'name' => $data['name'],
                'code' => $data['code'],
                'effective_from' => $data['effective_from'],
                'effective_to' => $data['effective_to'] ?? null,
                'status' => 'draft',
                'is_default' => false,
                'description' => $data['description'] ?? null,
                'created_by' => $request->user()->id,
            ]);

            $this->syncRules($ruleSet, $data);

            StatutorySettingAudit::query()->create([
                'statutory_rule_set_id' => $ruleSet->id,
                'user_id' => $request->user()->id,
                'action' => 'created',
                'new_values' => $data,
                'reason' => 'New statutory version created',
            ]);

            return $ruleSet;
        });

        return $this->created($ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule']), 'Statutory version created as draft.');
    }

    public function update(Request $request, StatutoryRuleSet $ruleSet): JsonResponse
    {
        if ($ruleSet->status === 'active') {
            return $this->fail('Active statutory versions are immutable to preserve historical payroll reproducibility. Clone this version and create a new draft.', 422);
        }

        $data = $this->validatePayload($request, partial: true);
        $old = $ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule'])->toArray();

        DB::transaction(function () use ($ruleSet, $data, $old, $request) {
            $ruleSet->update(collect($data)->only(['name', 'effective_from', 'effective_to', 'description', 'country_code'])->all());
            $this->syncRules($ruleSet, $data);

            StatutorySettingAudit::query()->create([
                'statutory_rule_set_id' => $ruleSet->id,
                'user_id' => $request->user()->id,
                'action' => 'updated',
                'old_values' => $old,
                'new_values' => $data,
                'reason' => $request->input('reason', 'Statutory draft updated'),
            ]);
        });

        return $this->ok($ruleSet->fresh(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule']), 'Statutory draft updated.');
    }

    public function validateRuleSet(StatutoryRuleSet $ruleSet): JsonResponse
    {
        $errors = $this->statutory->validateRuleSet($ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules']));

        return $this->ok(['valid' => $errors === [], 'errors' => $errors]);
    }

    public function activate(Request $request, StatutoryRuleSet $ruleSet): JsonResponse
    {
        $errors = $this->statutory->validateRuleSet($ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules']));
        if ($errors !== []) {
            return $this->fail('The statutory version is not valid and cannot be activated.', 422, $errors);
        }

        $overlap = StatutoryRuleSet::query()
            ->where('id', '!=', $ruleSet->id)
            ->where('country_code', $ruleSet->country_code)
            ->where('status', 'active')
            ->whereDate('effective_from', '<=', $ruleSet->effective_to ?? '9999-12-31')
            ->where(fn ($q) => $q->whereNull('effective_to')->orWhereDate('effective_to', '>=', $ruleSet->effective_from))
            ->exists();

        if ($overlap && ! $request->boolean('override_overlap')) {
            return $this->fail('This statutory version overlaps an active version. Confirm the override or adjust the effective dates.', 422);
        }

        DB::transaction(function () use ($ruleSet, $request) {
            if ($ruleSet->is_default) {
                StatutoryRuleSet::query()->where('id', '!=', $ruleSet->id)->update(['is_default' => false]);
            }

            $ruleSet->forceFill([
                'status' => 'active',
                'is_default' => true,
                'activated_by' => $request->user()->id,
                'activated_at' => now(),
            ])->save();

            StatutorySettingAudit::query()->create([
                'statutory_rule_set_id' => $ruleSet->id,
                'user_id' => $request->user()->id,
                'action' => 'activated',
                'new_values' => ['status' => 'active', 'effective_from' => $ruleSet->effective_from->toDateString()],
                'reason' => $request->input('reason', 'Statutory version activated'),
            ]);
        });

        return $this->ok($ruleSet->fresh(), 'Statutory version activated.');
    }

    public function duplicate(Request $request, StatutoryRuleSet $ruleSet): JsonResponse
    {
        $data = $request->validate([
            'code' => ['required', 'string', 'max:48', 'unique:statutory_rule_sets,code'],
            'name' => ['required', 'string', 'max:160'],
            'effective_from' => ['required', 'date'],
            'effective_to' => ['nullable', 'date', 'after:effective_from'],
        ]);

        $copy = DB::transaction(function () use ($ruleSet, $data, $request) {
            $ruleSet->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule']);

            $copy = StatutoryRuleSet::query()->create([
                'country_code' => $ruleSet->country_code,
                'name' => $data['name'],
                'code' => $data['code'],
                'effective_from' => $data['effective_from'],
                'effective_to' => $data['effective_to'] ?? null,
                'status' => 'draft',
                'is_default' => false,
                'description' => 'Cloned from '.$ruleSet->code,
                'created_by' => $request->user()->id,
            ]);

            foreach ($ruleSet->taxBrackets as $bracket) {
                $copy->taxBrackets()->create($bracket->only(['sequence', 'lower_bound', 'upper_bound', 'rate', 'description', 'employee_category']));
            }
            foreach ($ruleSet->pensionRules as $pension) {
                $copy->pensionRules()->create($pension->only(['name', 'scheme_code', 'employee_rate', 'employer_rate', 'tier1_rate', 'tier2_rate', 'tier3_max_rate', 'insurable_earnings_min', 'insurable_earnings_max', 'employee_tier1_rate', 'employee_tier2_rate', 'is_active']));
            }
            if ($ruleSet->bonusRule) {
                $copy->bonusRule()->create($ruleSet->bonusRule->only(['qualifying_percent_of_annual_basic', 'bonus_tax_rate', 'excess_treatment', 'is_active']));
            }
            foreach ($ruleSet->overtimeRules as $overtime) {
                $copy->overtimeRules()->create($overtime->only(['category', 'name', 'multiplier', 'tax_treatment', 'special_tax_rate', 'income_threshold', 'is_active']));
            }
            if ($ruleSet->casualWorkerRule) {
                $copy->casualWorkerRule()->create($ruleSet->casualWorkerRule->only(['name', 'withholding_rate', 'daily_threshold', 'is_final_tax', 'is_active']));
            }

            StatutorySettingAudit::query()->create([
                'statutory_rule_set_id' => $copy->id,
                'user_id' => $request->user()->id,
                'action' => 'cloned',
                'old_values' => ['source_rule_set_id' => $ruleSet->id, 'source_code' => $ruleSet->code],
                'new_values' => $data,
                'reason' => 'Statutory version cloned',
            ]);

            return $copy;
        });

        return $this->created($copy->load(['taxBrackets', 'pensionRules', 'bonusRule', 'overtimeRules', 'casualWorkerRule']), 'Statutory version cloned.');
    }

    public function test(Request $request): JsonResponse
    {
        $data = $request->validate([
            'gross_income' => ['required', 'numeric', 'min:0'],
            'pensionable_earnings' => ['nullable', 'numeric', 'min:0'],
            'category' => ['nullable', 'string', 'max:32'],
            'date' => ['nullable', 'date'],
            'statutory_rule_set_id' => ['nullable', 'integer', 'exists:statutory_rule_sets,id'],
        ]);

        $ruleSet = ! empty($data['statutory_rule_set_id'])
            ? StatutoryRuleSet::query()->findOrFail($data['statutory_rule_set_id'])
            : $this->statutory->resolveRuleSet($data['date'] ?? now()->toDateString());

        $pensionable = Money::from($data['pensionable_earnings'] ?? $data['gross_income']);
        $pension = $this->statutory->pension($pensionable, $ruleSet);
        $chargeable = Money::from($data['gross_income'])->subtract($pension['employee_tier2']->add($pension['employee_tier1']));
        $chargeable = $chargeable->max(Money::zero());
        $paye = $this->statutory->paye($chargeable, $ruleSet, $data['category'] ?? 'all');

        return $this->ok([
            'rule_set' => ['id' => $ruleSet->id, 'code' => $ruleSet->code, 'name' => $ruleSet->name],
            'gross' => Money::from($data['gross_income'])->toDecimal(),
            'employee_pension' => $pension['employee_total']->toDecimal(),
            'employer_pension' => $pension['employer_total']->toDecimal(),
            'chargeable_income' => $chargeable->toDecimal(),
            'paye' => $paye['total']->toDecimal(),
            'effective_rate' => $chargeable->isPositive() ? round($paye['total']->toFloat() / $chargeable->toFloat() * 100, 2) : 0,
            'bands' => $paye['lines'],
            'net_after_tax_and_pension' => Money::from($data['gross_income'])->subtract($paye['total'])->subtract($pension['employee_total'])->toDecimal(),
        ]);
    }

    public function coverage(Request $request): JsonResponse
    {
        $data = $request->validate(['date' => ['required', 'date']]);

        try {
            $ruleSet = $this->statutory->resolveRuleSet($data['date']);

            return $this->ok([
                'covered' => true,
                'rule_set' => $ruleSet->only(['id', 'code', 'name', 'effective_from', 'effective_to', 'status']),
                'warning' => $ruleSet->effective_to && $ruleSet->effective_to->diffInDays(now()) < 31
                    ? 'The active statutory schedule expires within 31 days. Prepare and activate a new version.'
                    : null,
            ]);
        } catch (\RuntimeException $exception) {
            return $this->ok(['covered' => false, 'rule_set' => null, 'warning' => $exception->getMessage()]);
        }
    }

    public function audits(StatutoryRuleSet $ruleSet): JsonResponse
    {
        return $this->ok(StatutorySettingAudit::query()->with('user:id,name')->where('statutory_rule_set_id', $ruleSet->id)->orderByDesc('id')->get());
    }

    private function validatePayload(Request $request, bool $partial = false): array
    {
        $required = $partial ? 'sometimes' : 'required';

        return $request->validate([
            'country_code' => ['sometimes', 'string', 'size:2'],
            'name' => [$required, 'string', 'max:160'],
            'code' => [$required, 'string', 'max:48', Rule::unique('statutory_rule_sets', 'code')->ignore($request->route('ruleSet')?->id)],
            'effective_from' => [$required, 'date'],
            'effective_to' => ['nullable', 'date', 'after:effective_from'],
            'description' => ['nullable', 'string'],
            'reason' => ['nullable', 'string'],
            'brackets' => ['sometimes', 'array', 'min:1'],
            'brackets.*.sequence' => ['required_with:brackets', 'integer', 'min:1'],
            'brackets.*.lower_bound' => ['required_with:brackets', 'numeric', 'min:0'],
            'brackets.*.upper_bound' => ['nullable', 'numeric', 'gt:brackets.*.lower_bound'],
            'brackets.*.rate' => ['required_with:brackets', 'numeric', 'between:0,100'],
            'brackets.*.employee_category' => ['nullable', 'string', 'max:32'],
            'brackets.*.description' => ['nullable', 'string'],
            'pension' => ['sometimes', 'array'],
            'pension.employee_rate' => ['required_with:pension', 'numeric', 'between:0,100'],
            'pension.employer_rate' => ['required_with:pension', 'numeric', 'between:0,100'],
            'pension.tier1_rate' => ['nullable', 'numeric'],
            'pension.tier2_rate' => ['nullable', 'numeric'],
            'pension.tier3_max_rate' => ['nullable', 'numeric'],
            'pension.insurable_earnings_min' => ['required_with:pension', 'numeric', 'min:0'],
            'pension.insurable_earnings_max' => ['nullable', 'numeric', 'gte:pension.insurable_earnings_min'],
            'pension.employee_tier1_rate' => ['nullable', 'numeric'],
            'pension.employee_tier2_rate' => ['nullable', 'numeric'],
            'bonus' => ['sometimes', 'array'],
            'bonus.qualifying_percent_of_annual_basic' => ['required_with:bonus', 'numeric', 'between:0,100'],
            'bonus.bonus_tax_rate' => ['required_with:bonus', 'numeric', 'between:0,100'],
            'bonus.excess_treatment' => ['nullable', Rule::in(['marginal', 'special'])],
            'overtime' => ['sometimes', 'array'],
            'overtime.*.category' => ['required_with:overtime', 'string', 'max:32'],
            'overtime.*.name' => ['required_with:overtime', 'string', 'max:96'],
            'overtime.*.multiplier' => ['required_with:overtime', 'numeric', 'min:1'],
            'overtime.*.tax_treatment' => ['required_with:overtime', Rule::in(['special', 'marginal', 'exempt'])],
            'overtime.*.special_tax_rate' => ['nullable', 'numeric', 'between:0,100'],
            'overtime.*.income_threshold' => ['nullable', 'numeric', 'min:0'],
            'casual' => ['sometimes', 'array'],
            'casual.name' => ['required_with:casual', 'string', 'max:96'],
            'casual.withholding_rate' => ['required_with:casual', 'numeric', 'between:0,100'],
            'casual.daily_threshold' => ['nullable', 'numeric', 'min:0'],
            'casual.is_final_tax' => ['sometimes', 'boolean'],
        ]);
    }

    private function syncRules(StatutoryRuleSet $ruleSet, array $data): void
    {
        if (! empty($data['brackets'])) {
            $ruleSet->taxBrackets()->delete();
            foreach ($data['brackets'] as $bracket) {
                $ruleSet->taxBrackets()->create([
                    'sequence' => $bracket['sequence'],
                    'lower_bound' => $bracket['lower_bound'],
                    'upper_bound' => $bracket['upper_bound'] ?? null,
                    'rate' => $bracket['rate'],
                    'description' => $bracket['description'] ?? null,
                    'employee_category' => $bracket['employee_category'] ?? 'all',
                ]);
            }
        }

        if (! empty($data['pension'])) {
            $ruleSet->pensionRules()->delete();
            $ruleSet->pensionRules()->create($data['pension'] + [
                'name' => 'SSNIT three-tier pension',
                'scheme_code' => 'SSNIT',
                'tier1_rate' => 13.5,
                'tier2_rate' => 5,
                'employee_tier1_rate' => 0.5,
                'employee_tier2_rate' => 5,
                'is_active' => true,
            ]);
        }

        if (! empty($data['bonus'])) {
            $ruleSet->bonusRule()->delete();
            $ruleSet->bonusRule()->create($data['bonus'] + ['is_active' => true]);
        }

        if (! empty($data['overtime'])) {
            $ruleSet->overtimeRules()->delete();
            foreach ($data['overtime'] as $overtime) {
                $ruleSet->overtimeRules()->create($overtime + ['is_active' => true]);
            }
        }

        if (! empty($data['casual'])) {
            $ruleSet->casualWorkerRule()->delete();
            $ruleSet->casualWorkerRule()->create($data['casual'] + ['is_active' => true]);
        }
    }
}
