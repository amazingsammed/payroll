# Development Progress

Last updated: 7 December 2026

## Phase 0 — Project inspection

**Complete.** Existing projects were preserved:

- Laravel 13.45 / PHP 8.4 starter at `backend/laravel_payroll` (Fortify, Livewire starter kit, SQLite).
- Next.js 16.5 App Router at `frontend/nextjs_payroll`.
- Flutter 3.47 GetX app at `frontend/flutter_payroll` with legacy generated protobuf models.

No existing frontend configuration was destroyed. The Laravel web starter remains available; the ERP is exposed
through the versioned API.

## Phase 1 — Foundation

**Complete.**

- Organization, legal entity, branch, department, location, cost centre, project, business unit, payroll group,
  accounting period and currency schema.
- Sanctum authentication, login history, token revocation.
- Roles, permissions, permission middleware, super-admin bypass, multi-organization membership and tenant scope.
- Audit log trait and audit API.
- Generic approval tables.
- Shared protobuf contracts and generated Dart/TypeScript/PHP bindings.
- API envelope, validation, rate limiting, CORS and API v1 routing.

## Phase 2 — Human resources

**Complete for the core operating model.**

- Employee profiles with personal, employment, statutory, pension and banking data.
- Effective-dated salary history, grade/step assignment, adjustment percentage and approval.
- Employment lifecycle events (hire, confirmation, promotion, transfer, suspension, exit, re-engagement).
- Contracts with document upload, employee documents with authorized download.
- Job grades, salary steps, positions (seeded; position CRUD is available through organization metadata only),
  tax reliefs.
- Employee register with filters, pagination and permission-aware salary/bank visibility.
- Next.js employee list, create form and profile tabs.

## Phase 3 — Payroll configuration and calculation

**Complete.**

- Configurable earning and deduction types with calculation methods, tax/pension treatment, accounts, categories
  and effective dates.
- Employee recurring earnings/deductions, one-time payroll inputs with approval, tax reliefs.
- Effective-dated statutory rule sets, tax brackets, pension, bonus, overtime and casual rules.
- Integer-minor-unit money engine, safe formula evaluator.
- Gross-to-net engine: eligibility, proration, unpaid leave, absences, earnings, allowances, overtime, bonuses,
  pension, PAYE, deductions, loans, net-pay protection, employer cost, YTD, explainability snapshot.
- Recalculation, locked posting, reversal, optional queued calculation.
- PAYE/pension/bonus/special-overtime tests, historical schedule test, proration and net-pay guard.

## Phase 4 — Timesheets, attendance, leave

**Complete for core processing.**

- Timesheets with daily lines, projects, cost centres, overtime/weekend/holiday hours, submission, duplicate-week
  rejection and supervisor approval.
- Manual attendance, mobile clock-in/out, source/work mode fields, GPS fields, shift readiness.
- Overtime records and approval.
- Leave types, balances, applications, approval/rejection/cancellation, adjustments, unpaid-leave payroll proration.
- Import validation for timesheets and attendance, original file retention.
- Flutter offline timesheet draft queue and retry.
- Biometric ingestion API is implemented on `attendance-devices`; device API-key authentication for machine-to-machine
  calls is a remaining hardening step.
- Payroll adjustment records (earning/recovery) are included in calculation after approval.

## Phase 5 — Payroll processing

**Complete for the monthly/off-cycle lifecycle.**

- Payroll runs, periods, duplicate prevention, dashboard, exceptions.
- Validate → review → approve → post → paid workflow with separate permissions.
- Payslip generation and secure PDF.
- Employee results, tax bands, pension tiers and journal preview.
- Payment batches, bank CSV export and separate payment confirmation.
- Notifications on payslip publication (database channel).

## Phase 6 — Accounting and ten dimensions

**Complete.**

- Chart of accounts, account mapping rules, journals, journal lines, trial balance, ledger.
- Balanced payroll journal generation with source drill-down.
- Up to ten configurable dimensions, normalized assignments, component and employee allocation rules, split
  allocations with 100% validation.
- Journal approval, posting, immutability and balanced reversal.
- Loan receivable and payroll liability accounting.
- Tests for balance, reversal, ten-dimension assignment and 40/60 project split.

## Phase 7 — Import/export

**Complete for core datasets.**

- CSV, XLSX, JSON parsing with column mapping and preview.
- Types: employees, bank details, salary structures, timesheets, attendance, leave balances, payroll inputs, loans,
  journal entries.
- Row validation, duplicate detection, error history, chunked commit, original file retention.
- CSV/XLSX/JSON exports for payroll, PAYE, SSNIT, employees, journal lines, trial balance, dimension analysis,
  loans and budget variance.
- Scheduled export persistence is present; scheduler wiring is a remaining task.

## Phase 8 — Reporting and budgeting

**Core complete.**

- Payroll register, summary, PAYE, SSNIT, cost by dimension, headcount, turnover, leave balances, overtime, loan
  balances, budget variance, payroll history, exceptions, drill-down.
- Budget records/lines, approval, scenario forecasting and comparison.
- Saved/pivot report UI and scheduled report delivery remain partial.

## Phase 9 — Frontends

### Next.js

**Functional console complete for the main workflows.**

- Secure cookie/BFF authentication and organization switcher with permission-filtered navigation.
- Dashboard, employee register/profile/create, payroll runs/detail/lifecycle/journal preview, payslips, timesheets,
  leave, loans, accounting/trial balance/chart of accounts, analytic dimensions, statutory console with test
  calculator, reports, budgets, payroll inputs, import/export centre, audit trail, users/roles.
- Production build and TypeScript checks pass.

Remaining UI work: full organization structure CRUD screens, chart-of-accounts create/edit, approval-workflow
configuration, saved report builder, and broader end-to-end browser tests.

### Flutter

**Functional ESS and supervisor app.**

- Secure login and session, org-aware API client.
- ESS dashboard, payslip list/detail, leave balances/applications/apply, weekly timesheet capture with offline
  queue, clock-in/out, supervisor approvals, profile/loans/notifications.
- `flutter analyze` clean for the new feature set; `flutter build web` succeeds; widget/format tests pass.

Remaining mobile work: authenticated payslip PDF download/share, biometric/device registration, push notifications,
and richer offline conflict UI.

## Phase 10 — Hardening

**In progress.**

Completed:

- 58 backend tests / 777 assertions, including statutory, payroll, accounting, API, import and tenant isolation.
- 2 Flutter tests.
- Next.js production build and TypeScript validation.
- Input validation, tenant isolation, rate limiting, audit, immutability, duplicate-posting prevention.
- Documentation set.

Remaining before production:

- External Ghana statutory/legal validation and sign-off.
- MySQL/Redis integration and load test at tens of thousands of employees.
- Browser E2E suite and mobile integration tests.
- Machine-authenticated biometric ingestion, annual PAYE reconciliation, public-holiday calendar.
- Backup/restore drill, monitoring, penetration test and deployment hardening.

## Test commands

```bash
cd backend/laravel_payroll
php artisan test

cd frontend/nextjs_payroll
npm run build

cd frontend/flutter_payroll
flutter analyze lib/features/ess lib/core lib/main.dart
flutter test
flutter build web --release
```

## Demo credentials

| Role | Email | Password |
|---|---|---|
| Super administrator | admin@samtech.com | Password@123 |
| Payroll administrator | payroll@samtech.com | Password@123 |
| HR manager | hr@samtech.com | Password@123 |
| Finance manager | finance@samtech.com | Password@123 |
| Employee | ama.mensah@samtech.com | Password@123 |

The demo organization is “Sammed Tech” with 10 employees, a December 2026 payroll run, modern statutory
schedule, chart of accounts, ten analytic dimensions, loans, leave and timesheets.

## Module acceptance matrix

| Module | Database | Backend | API | Proto | Next.js | Flutter | Tests |
|---|---|---|---|---|---|---|---|
| Organization / tenancy | ✅ | ✅ | ✅ | ✅ | Partial | — | ✅ |
| Employees / contracts | ✅ | ✅ | ✅ | ✅ | ✅ | Partial | ✅ |
| Grades / steps / salary | ✅ | ✅ | ✅ | ✅ | Partial | — | ✅ |
| Earnings / deductions | ✅ | ✅ | ✅ | ✅ | ✅ | — | ✅ |
| Statutory / PAYE / SSNIT | ✅ | ✅ | ✅ | ✅ | ✅ | — | ✅ |
| Payroll engine | ✅ | ✅ | ✅ | ✅ | ✅ | — | ✅ |
| Payslips / ESS | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Timesheets / attendance | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Leave | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Loans | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Accounting / 10 dimensions | ✅ | ✅ | ✅ | ✅ | ✅ | — | ✅ |
| Imports / exports | ✅ | ✅ | ✅ | ✅ | ✅ | — | ✅ |
| Reports / budgets | ✅ | ✅ | ✅ | ✅ | Partial | — | ✅ |
| Audit / users / roles | ✅ | ✅ | ✅ | ✅ | ✅ | Partial | ✅ |

“Partial” means the underlying capability exists but the specific admin screen or mobile surface is not yet built.
