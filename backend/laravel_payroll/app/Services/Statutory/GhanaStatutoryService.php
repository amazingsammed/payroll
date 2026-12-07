<?php

namespace App\Services\Statutory;

use App\Models\StatutoryRuleSet;
use App\Support\Money;
use Illuminate\Support\Facades\Cache;
use RuntimeException;

class GhanaStatutoryService
{
    public function resolveRuleSet(string $date, string $countryCode = 'GH'): StatutoryRuleSet
    {
        $ruleSet = StatutoryRuleSet::query()
            ->where('country_code', $countryCode)
            ->where('status', 'active')
            ->whereDate('effective_from', '<=', $date)
            ->where(fn ($q) => $q->whereNull('effective_to')->orWhereDate('effective_to', '>=', $date))
            ->orderByDesc('effective_from')
            ->first();

        if (! $ruleSet) {
            throw new RuntimeException("No active statutory rule set is configured for {$countryCode} on {$date}. Activate a statutory version before processing payroll.");
        }

        return $ruleSet;
    }

    /**
     * Progressive marginal PAYE computation.
     *
     * @return array{total: Money, taxable: Money, lines: array<int, array<string, mixed>>, rule_set_id: int}
     */
    public function paye(Money $chargeable, StatutoryRuleSet $ruleSet, string $category = 'all'): array
    {
        $brackets = $ruleSet->taxBrackets()
            ->where(fn ($q) => $q->where('employee_category', $category)->orWhere('employee_category', 'all'))
            ->when(
                $ruleSet->taxBrackets()->where('employee_category', $category)->exists(),
                fn ($q) => $q->where('employee_category', $category),
                fn ($q) => $q->where('employee_category', 'all')
            )
            ->orderBy('sequence')
            ->get();

        if ($brackets->isEmpty()) {
            throw new RuntimeException("No PAYE tax brackets configured in rule set {$ruleSet->code} for category [{$category}].");
        }

        $total = Money::zero();
        $lines = [];

        foreach ($brackets as $bracket) {
            $lower = Money::from($bracket->lower_bound);
            $upper = $bracket->upper_bound !== null ? Money::from($bracket->upper_bound) : null;

            if ($chargeable->greaterThan($lower) || $chargeable->equals($lower)) {
                $bandTop = $upper ? $chargeable->min($upper) : $chargeable;
                $amountInBand = $bandTop->subtract($lower);
                if ($amountInBand->isNegative()) {
                    $amountInBand = Money::zero();
                }
            } else {
                $amountInBand = Money::zero();
            }

            if ($amountInBand->isZero()) {
                continue;
            }

            $tax = $amountInBand->percentage($bracket->rate);
            $total = $total->add($tax);

            $lines[] = [
                'sequence' => $bracket->sequence,
                'bracket_from' => $lower->toDecimal(),
                'bracket_to' => $upper?->toDecimal(),
                'rate' => (string) $bracket->rate,
                'taxable_amount' => $amountInBand->toDecimal(),
                'tax_amount' => $tax->toDecimal(),
            ];
        }

        return [
            'total' => $total,
            'taxable' => $chargeable,
            'lines' => $lines,
            'rule_set_id' => $ruleSet->id,
        ];
    }

    /**
     * Compute Ghana SSNIT / three-tier pension contributions.
     *
     * @return array<string, mixed>
     */
    public function pension(Money $pensionableEarnings, StatutoryRuleSet $ruleSet): array
    {
        $rule = $ruleSet->pensionRules()->where('is_active', true)->orderByDesc('id')->first();

        if (! $rule) {
            throw new RuntimeException("No active pension rule configured in statutory rule set {$ruleSet->code}.");
        }

        $base = $pensionableEarnings;
        if (! $base->isZero()) {
            $base = $base->max(Money::from($rule->insurable_earnings_min));
            if ($rule->insurable_earnings_max !== null) {
                $base = $base->min(Money::from($rule->insurable_earnings_max));
            }
        }

        $tier1EmployeeRate = (float) ($rule->employee_tier1_rate ?? 0.5);
        $tier2EmployeeRate = (float) ($rule->employee_tier2_rate ?? 5);
        $tier1TotalRate = (float) $rule->tier1_rate;
        $employerTier1Rate = (float) $rule->employer_rate;
        $employerTier2Rate = max(0, $tier1TotalRate + (float) $rule->tier2_rate - (float) $rule->employee_rate - $employerTier1Rate);

        $employeeTier1 = $base->percentage($tier1EmployeeRate);
        $employeeTier2 = $base->percentage($tier2EmployeeRate);
        $employeeTotal = $employeeTier1->add($employeeTier2);
        $employerTier1 = $base->percentage($employerTier1Rate);
        $employerTier2 = $base->percentage($employerTier2Rate);
        $employerTotal = $employerTier1->add($employerTier2);

        return [
            'rule' => $rule,
            'base' => $base,
            'employee_tier1_rate' => $tier1EmployeeRate,
            'employee_tier2_rate' => $tier2EmployeeRate,
            'employee_rate' => (float) $rule->employee_rate,
            'employer_rate' => (float) $rule->employer_rate,
            'employee_tier1' => $employeeTier1,
            'employee_tier2' => $employeeTier2,
            'employee_total' => $employeeTotal,
            'employer_tier1' => $employerTier1,
            'employer_tier2' => $employerTier2,
            'employer_total' => $employerTotal,
            'insurable_min' => Money::from($rule->insurable_earnings_min),
            'insurable_max' => $rule->insurable_earnings_max !== null ? Money::from($rule->insurable_earnings_max) : null,
        ];
    }

    /**
     * Split a bonus into the qualifying (concessional 5%) portion and the excess.
     *
     * @return array{qualifying: Money, excess: Money, qualifying_rate: float, qualifying_tax: Money, annual_basic: Money, headroom: Money}
     */
    public function bonusSplit(Money $bonus, Money $annualBasic, Money $priorYtdBonus, StatutoryRuleSet $ruleSet): array
    {
        $rule = $ruleSet->bonusRule;

        if (! $rule) {
            return [
                'qualifying' => $bonus,
                'excess' => Money::zero(),
                'qualifying_rate' => 0.0,
                'qualifying_tax' => Money::zero(),
                'annual_basic' => $annualBasic,
                'headroom' => Money::zero(),
            ];
        }

        $headroom = $annualBasic->percentage($rule->qualifying_percent_of_annual_basic)->subtract($priorYtdBonus)->max(Money::zero());
        $qualifying = $bonus->min($headroom);
        $excess = $bonus->subtract($qualifying);
        $qualifyingRate = (float) $rule->bonus_tax_rate;

        return [
            'qualifying' => $qualifying,
            'excess' => $excess,
            'qualifying_rate' => $qualifyingRate,
            'qualifying_tax' => $qualifying->percentage($qualifyingRate),
            'annual_basic' => $annualBasic,
            'headroom' => $headroom,
        ];
    }

    /**
     * Determine the overtime tax treatment for an employee category.
     *
     * @return array{multiplier: float, tax_treatment: string, special_tax_rate: ?float, income_threshold: ?Money}
     */
    public function overtimeRule(StatutoryRuleSet $ruleSet, string $employeeCategory, string $overtimeType = 'normal'): array
    {
        $rules = $ruleSet->overtimeRules()->where('is_active', true)->orderByDesc('id')->get();

        $rule = $rules->first(fn ($r) => $r->category === $employeeCategory)
            ?? $rules->first(fn ($r) => $r->category === 'all')
            ?? $rules->first();

        if (! $rule) {
            return [
                'multiplier' => 1.5,
                'tax_treatment' => 'marginal',
                'special_tax_rate' => null,
                'income_threshold' => null,
            ];
        }

        return [
            'multiplier' => (float) $rule->multiplier,
            'tax_treatment' => $rule->tax_treatment,
            'special_tax_rate' => $rule->special_tax_rate !== null ? (float) $rule->special_tax_rate : null,
            'income_threshold' => $rule->income_threshold !== null ? Money::from($rule->income_threshold) : null,
        ];
    }

    public function casualWorkerRate(StatutoryRuleSet $ruleSet): float
    {
        return (float) ($ruleSet->casualWorkerRule?->withholding_rate ?? 5);
    }

    public function taxYearStart(string $date): string
    {
        return substr($date, 0, 4).'-01-01';
    }

    /**
     * Verify a rule set is fully configured before activation.
     *
     * @return array<int, string>
     */
    public function validateRuleSet(StatutoryRuleSet $ruleSet): array
    {
        $errors = [];

        if ($ruleSet->taxBrackets()->where('employee_category', 'all')->count() === 0) {
            $errors[] = 'At least one resident PAYE tax bracket is required.';
        }
        if (! $ruleSet->pensionRules()->where('is_active', true)->exists()) {
            $errors[] = 'An active pension rule is required.';
        }
        if (! $ruleSet->bonusRule) {
            $errors[] = 'A bonus rule is required.';
        }
        if ($ruleSet->overtimeRules()->count() === 0) {
            $errors[] = 'At least one overtime rule is required.';
        }

        $brackets = $ruleSet->taxBrackets()->where('employee_category', 'all')->orderBy('sequence')->get();
        $expectedLower = Money::zero();
        foreach ($brackets as $bracket) {
            if (! Money::from($bracket->lower_bound)->equals($expectedLower)) {
                $errors[] = "Tax bracket {$bracket->sequence} is not contiguous with the previous band.";
            }
            if ($bracket->upper_bound !== null) {
                $expectedLower = Money::from($bracket->upper_bound);
            }
            if ((float) $bracket->rate < 0 || (float) $bracket->rate > 100) {
                $errors[] = "Tax bracket {$bracket->sequence} has an invalid rate.";
            }
        }

        return $errors;
    }
}
