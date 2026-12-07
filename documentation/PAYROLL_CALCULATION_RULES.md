# Payroll Calculation Rules

## Principles

1. The Laravel backend is the only payroll calculator. Flutter and Next.js display results; they never compute tax.
2. All money arithmetic uses `App\Support\Money` on integer minor units. No binary floating point is used for
   balances, deductions or journals.
3. Payroll is reproducible: the statutory rule set is stored on the run, and historical periods resolve the
   schedule effective on the period end date.
4. Results are relational. The JSON `breakdown` is an explainability copy, not the accounting source of truth.
5. A posted run is immutable. Corrections use reversal and a new adjustment/off-cycle run.

## Pipeline

`POST /payroll-runs/{id}/calculate` invokes `PayrollCalculationService::calculate`.

1. Guard: only `draft`, `calculated`, `validated` or `review` runs can be recalculated.
2. Resolve period, group and statutory rule set. The rule set must be effective on the period end date.
3. Select eligible employees by payroll group, active employment status, employment date and exit date. Optional
   group filters: department, branch, category, employment type, explicit employee IDs.
4. For each employee:
   1. Resolve effective salary history (fallback to salary step, warning if missing).
   2. Compute eligible working days, approved unpaid leave and absences.
   3. Prorate basic pay.
   4. Evaluate recurring earnings, approved one-time inputs and approved overtime.
   5. Compute gross, taxable and pensionable earnings.
   6. Compute employee/employer three-tier pension.
   7. Compute taxable income and PAYE (including bonus and overtime treatments).
   8. Evaluate recurring and one-time deductions and active loan instalments.
   9. Apply statutory deductions first, then non-statutory deductions by priority with net-pay protection.
   10. Compute net pay and employer cost.
   11. Compute year-to-date totals from prior approved/posted/paid runs in the same calendar year.
   12. Persist the result, earnings, deductions, tax bands and pension tiers.
5. Update run totals and exception list in one database transaction.

## Working days and proration

- Working days are Monday–Friday between period start and end (weekends excluded; public holidays can be
  represented through unpaid leave/attendance adjustments in V1).
- Eligible days respect a mid-period hire or exit.
- `payable days = min(eligible days, period working days − approved unpaid leave days − absent attendance days)`.
- `proration factor = payable days / period working days` capped at 1.
- `prorated basic = monthly basic × proration factor`.
- Hourly/daily/casual employees use approved timesheet hours (or payable days) with a derived hourly/daily rate.

Example: monthly basic 7,200; 23 working days; 2 approved unpaid leave days → payable 21 →
`7,200 × 21 / 23 = 6,573.91`.

## Earnings engine

Every earning is configured in `earning_types`, never hardcoded. Supported calculation methods:

| Method | Calculation |
|---|---|
| `fixed` | employee assignment amount or type amount |
| `percentage_basic` | prorated basic × percentage |
| `percentage_of` | another earning line × percentage |
| `formula` | safe arithmetic evaluator with variables `basic`, `prorated_basic`, `monthly_basic`, `payable_days`, `period_days`, `gross` |
| `hourly` | approved normal/overtime hours × rate |
| `daily` | payable days × rate |
| `manual` / `performance` | approved payroll input only |
| `piece_rate` | reserved for configuration extension |

Each type controls taxable, pensionable, tier-3 treatment, gross inclusion, leave inclusion, overtime inclusion,
approval requirement, employee categories, employment types, accounting accounts and effective dates.

One-time earnings/deductions are `payroll_inputs` attached to a period; only `approved` rows enter calculation.

## Deductions engine

`deduction_types` support fixed, percentage-of-basic, percentage-of-gross, formula and manual methods, with minimum,
maximum, start/end dates, priority, recurring flag and accounting mapping.

Order of application:

1. Statutory: employee pension and PAYE (mandatory).
2. Non-statutory in ascending numeric priority (lower number is more important), including loans.
3. Net-pay protection: a deduction is reduced to the remaining available net pay. Any shortfall is recorded in
   `unapplied_deductions` and a warning. Net pay is never allowed to become negative.
4. If statutory deductions alone exceed gross pay, net pay is floored at zero and the journal builder posts a
   balancing control line; the run carries a warning for approved recovery.

## Loans

- Active loan balance and installment from `employee_loans`.
- Deduction is `min(installment, balance)`.
- On payroll posting, a `loan_repayments` row is created with an interest portion using the reducing monthly rate
  and a principal portion. The loan balance is reduced and the loan is marked completed at zero.
- Reversing payroll restores the principal portion and marks the repayment reversed.
- Loan deductions participate in net-pay protection.

## PAYE

- Chargeable income = taxable earnings − employee tier 1/2 pension.
- Progressive marginal bands from the applicable `tax_brackets`, per category (`all` resident, `non_resident`).
- Non-resident: configured flat band (20% in the seeded 2026 schedule).
- Bonus: qualifying portion (up to 15% of annual basic, year-to-date aware) is taxed at the configured bonus rate
  (5%); excess is taxed at marginal rates as part of chargeable income.
- Overtime: junior category can use the configured special 5% treatment; senior/default is marginal or exempt based
  on `overtime_rules`. The special amount is removed from the marginal base to avoid double taxation.
- Casual workers: flat withholding on gross (5% seeded), separate from ordinary PAYE, no SSNIT by default.

## Pension

- Pensionable base = earnings flagged `is_pensionable` (basic and configured allowances).
- Clamped to insurable minimum/maximum from the active rule set.
- Employee 5.5% (tier 1 0.5%, tier 2 5%), employer 13% (tier 1), total 18.5%.
- Tier 3 voluntary contribution from employee master data is added to employee pension and tracked separately.

## Year to date

YTD sums prior results whose run status is `approved`, `posted`, `paid` or `closed`, for periods starting in the
same calendar year and before the current period. Current-period amounts are added to the displayed YTD.

## Idempotency and locking

- Recalculation deletes and regenerates employee results only while the run is not locked.
- Posting locks the run, builds and posts the journal, applies loan repayments, publishes payslips and blocks a
  second posting.
- Posted payroll cannot be recalculated; reversal is required.
- Each result stores a calculation hash of salary, earnings, deductions, rule set version, YTD and bonus values.

## Reconciliation guarantees

- Sum of `payroll_earnings.amount` equals `gross_earnings` for each result.
- `net_pay = gross_earnings − total_deductions` unless statutory shortfall floors net at zero.
- Employer cost = gross + employer pension.
- Journal debits equal credits; a control line is used only for a documented shortfall.
- Statutory schedules reconcile to payroll result fields (`paye`, `tier1_employee`, `tier2_employee`,
  `tier1_employer`, etc.).
