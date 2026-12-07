<?php

use App\Models\StatutoryRuleSet;
use App\Services\Statutory\GhanaStatutoryService;
use App\Support\Money;

beforeEach(function () {
    $this->seed(\Database\Seeders\StatutorySeeder::class);
    $this->statutory = app(GhanaStatutoryService::class);
});

it('applies the 2026 progressive PAYE bands correctly', function () {
    $ruleSet = $this->statutory->resolveRuleSet('2026-12-31');

    expect($ruleSet->code)->toBe('GH-PAYE-2026-09');

    $cases = [
        '0' => '0.00',
        '588' => '0.00',
        '600' => '0.60',
        '668' => '4.00',
        '768' => '14.00',
        '3668' => '521.50',
        '19668' => '4521.50',
        '50000' => '13621.10',
        '51000' => '13971.10',
    ];

    foreach ($cases as $income => $expected) {
        $result = $this->statutory->paye(Money::from($income), $ruleSet);
        expect($result['total']->toDecimal())->toBe($expected, "PAYE for {$income} should be {$expected}");
    }
});

it('uses the historical schedule for periods before September 2026', function () {
    $old = $this->statutory->resolveRuleSet('2026-06-30');
    $new = $this->statutory->resolveRuleSet('2026-09-01');

    expect($old->code)->toBe('GH-PAYE-2025')
        ->and($new->code)->toBe('GH-PAYE-2026-09')
        ->and($old->effective_to->toDateString())->toBe('2026-08-31');
});

it('calculates three tier SSNIT contributions with insurable limits', function () {
    $ruleSet = $this->statutory->resolveRuleSet('2026-12-31');

    $normal = $this->statutory->pension(Money::from(1000), $ruleSet);
    expect($normal['employee_tier1']->toDecimal())->toBe('5.00')
        ->and($normal['employee_tier2']->toDecimal())->toBe('50.00')
        ->and($normal['employee_total']->toDecimal())->toBe('55.00')
        ->and($normal['employer_tier1']->toDecimal())->toBe('130.00')
        ->and($normal['employer_total']->toDecimal())->toBe('130.00');

    $belowMinimum = $this->statutory->pension(Money::from(500), $ruleSet);
    expect($belowMinimum['base']->toDecimal())->toBe('587.80')
        ->and($belowMinimum['employee_total']->toDecimal())->toBe('32.33');

    $aboveMaximum = $this->statutory->pension(Money::from(80000), $ruleSet);
    expect($aboveMaximum['base']->toDecimal())->toBe('69000.00')
        ->and($aboveMaximum['employee_total']->toDecimal())->toBe('3795.00')
        ->and($aboveMaximum['employer_total']->toDecimal())->toBe('8970.00');
});

it('splits qualifying bonus using annual basic and year to date bonus', function () {
    $ruleSet = $this->statutory->resolveRuleSet('2026-12-31');
    $annualBasic = Money::from(120000);

    $first = $this->statutory->bonusSplit(Money::from(10000), $annualBasic, Money::zero(), $ruleSet);
    expect($first['qualifying']->toDecimal())->toBe('10000.00')
        ->and($first['qualifying_tax']->toDecimal())->toBe('500.00')
        ->and($first['excess']->toDecimal())->toBe('0.00');

    $later = $this->statutory->bonusSplit(Money::from(10000), $annualBasic, Money::from(15000), $ruleSet);
    expect($later['qualifying']->toDecimal())->toBe('3000.00')
        ->and($later['qualifying_tax']->toDecimal())->toBe('150.00')
        ->and($later['excess']->toDecimal())->toBe('7000.00');
});

it('validates statutory rule set connectivity and completeness', function () {
    $ruleSet = StatutoryRuleSet::query()->where('code', 'GH-PAYE-2026-09')->firstOrFail();

    expect($this->statutory->validateRuleSet($ruleSet))->toBe([]);
});
