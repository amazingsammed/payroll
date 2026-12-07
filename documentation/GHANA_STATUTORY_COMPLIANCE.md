# Ghana Statutory Compliance

> This document describes the configuration implemented in the system. Statutory rates must be validated against
> current GRA, SSNIT, NPRA and Ministry of Employment guidance before production use. The application is designed
> so rates can be corrected by activating a new effective-dated version without changing code.

## Effective-dated versioning

`statutory_rule_sets` hold a code, name, effective from/to, status and default flag. Only active versions are
resolved. The run stores its `statutory_rule_set_id`, so historical payroll always uses the schedule applicable to
that period.

Active versions are immutable in the API. The controlled change process is:

1. Clone the active version into a draft.
2. Edit brackets, pension, bonus, overtime and casual rules.
3. Run `POST /statutory/rule-sets/{id}/validate`.
4. Activate with an explicit audit reason.
5. Existing historical runs are unaffected.

Seeded versions:

- `GH-PAYE-2025` effective 2025-01-01 to 2026-08-31 (historical reproducibility)
- `GH-PAYE-2026-09` effective 2026-09-01, default

## PAYE (resident monthly)

2026 schedule effective 1 September 2026, stored as sequential marginal bands:

| Chargeable income (GHS) | Rate |
|---|---:|
| First 588 | 0% |
| Next 80 (588–668) | 5% |
| Next 100 (668–768) | 10% |
| Next 2,900 (768–3,668) | 17.5% |
| Next 16,000 (3,668–19,668) | 25% |
| Next 30,332 (19,668–50,000) | 30% |
| Above 50,000 | 35% |

The engine computes each band independently:

`tax = Σ max(0, min(chargeable, band_upper) − band_lower) × rate`

Chargeable income is taxable earnings less employee tier 1/2 pension contributions. Tax reliefs are modelled as
effective-dated relief records; payroll currently reduces chargeable income via configured pension treatment.

Non-resident individuals use a configured flat 20% band. Secondary employment and prior-employer data are captured
on the employee record; annual reconciliation support is represented by YTD fields and should be extended with a
dedicated annual return before production filing.

## Pension / SSNIT (three tier)

Baseline:

| Component | Employee | Employer | Total |
|---|---:|---:|---:|
| Tier 1 (SSNIT) | 0.5% | 13.0% | 13.5% |
| Tier 2 (occupational) | 5.0% | 0% | 5.0% |
| **Total** | **5.5%** | **13.0%** | **18.5%** |

Insurable earnings are clamped to the configured minimum and maximum. Seeded 2026 limits: minimum GHS 587.80,
maximum GHS 69,000.00. Tier 3 voluntary contributions are tracked separately per employee.

Payroll stores per employee: pensionable base, employee tier 1, tier 2, tier 3, employer tier 1, tier 2, employee
total, employer total, and provider details.

## Qualifying bonus

- Qualifying bonus is limited to 15% of annual basic salary.
- The qualifying amount is taxed at 5%.
- Amounts above the limit are added to chargeable income and taxed at marginal rates.
- The engine tracks year-to-date bonus from prior finalized runs, so a December bonus is not treated as the first
  bonus of the year.

## Overtime

GRA treatment varies by employee category. The engine supports:

- `special`: configured rate (5% for junior staff seeded), removed from the marginal PAYE base.
- `marginal`: included in chargeable income and taxed progressively.
- `exempt`: removed from the taxable base.

Multipliers are configurable per category and overtime type (normal, weekend, public holiday, night, shift,
emergency). The default multiplier is 1.5. The engine does not assume all overtime is ordinary salary.

## Casual workers

Casual payments use a separate withholding rule (5% seeded, final tax flag) and bypass progressive PAYE and SSNIT
enrolment. Employee category `casual` or employment type `casual` triggers this path.

## Labour Act controls

The system provides configurable leave types, working-day proration, overtime eligibility and approval, public
holiday hours, shift definitions, notice/termination lifecycle and final settlement payroll types. Leave defaults
(annual, sick, maternity, paternity) are demo configuration, not legal advice. Review against the Labour Act, 2003
(Act 651) and current amendments before production.

## Filing and remittance

- PAYE schedule endpoint: `/reports/paye-schedule?payroll_run_id=`
- SSNIT schedule endpoint: `/reports/ssnit-schedule?payroll_run_id=`
- Export centre supports CSV/XLSX/JSON.
- Pension payment status and remittance references are represented by payroll pension details; a dedicated
  remittance confirmation module can be added without changing the calculation engine.

## Controls and warnings

- A payroll period without an effective statutory schedule cannot be calculated.
- The dashboard and `/statutory/coverage` warn when coverage is missing or expires within 31 days.
- Every statutory create/update/activate/clone writes a `statutory_setting_audits` record and an application audit
  log.
- Test calculations can be run without persisting payroll.
- Changes to an active version are rejected; a new version is required.

## Compliance test coverage

- All 2026 bands and boundaries.
- Historical schedule selection (June 2026 uses the 2025 version, September 2026 uses 2026).
- Insurable minimum and maximum.
- Tier 1/2 split.
- Bonus qualifying headroom and excess.
- Overtime special treatment in payroll.
- Rule set contiguity and completeness validation.
