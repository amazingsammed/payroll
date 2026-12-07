# Architecture

## System shape

Acme Payroll is a **modular monolith**. One Laravel application owns all payroll, HR, statutory and accounting
logic; Next.js and Flutter are clients that never re-implement payroll formulas. No microservices or gRPC are
introduced in V1.

```
contracts/proto ──► Dart contracts ──► Flutter app
        │
        └────────► TypeScript contracts ──► Next.js console
        │
        └────────► PHP contracts ──► Laravel domain services
                                              │
                       ┌──────────────────────┼──────────────────────┐
                       │                      │                      │
                 MySQL / MariaDB          Redis / Queue          Private storage
                  (SQLite in dev)      (jobs, cache, sessions)   (imports, exports, PDFs)
```

## Backend layers

| Layer | Location | Responsibility |
|---|---|---|
| Models | `backend/laravel_payroll/app/Models` | Relational persistence, effective-dated data, tenant scope, audit hooks |
| Services | `app/Services/Payroll`, `Statutory`, `Accounting`, `ImportExport` | Payroll engine, Ghana statutory rules, journal generation, import/export |
| HTTP | `app/Http/Controllers/Api/V1`, `Requests`, `Resources`, `Middleware` | Versioned REST API, validation, authorization, serialization |
| Jobs | `app/Jobs` | Asynchronous payroll calculation, ready for batch scale |
| Support | `app/Support/Money.php`, `TenantContext.php` | Integer-minor-unit money arithmetic, organization context |
| Contracts | `app/Contracts` | Generated PHP protobuf bindings |

### Domain modules

1. Organization Management
2. Human Resource Management
3. Employee Management
4. Employment Contracts
5. Salary and Compensation
6. Payroll Configuration
7. Payroll Processing
8. Timesheet Management
9. Attendance Management
10. Shift and Rostering
11. Leave Management
12. Earnings and Allowances
13. Deductions
14. Tax and Statutory Compliance
15. Pension Management
16. Employee Loans and Advances
17. Payroll Accounting
18. General Ledger Integration
19. Analytic Accounting
20. Payroll Budgeting
21. Payroll Reporting
22. Data Import and Export
23. Employee Self-Service
24. Document Management
25. Notifications
26. Audit and Compliance
27. System Administration

Modules communicate through Eloquent relationships, injected services and (where asynchronous) queued jobs. The
payroll lifecycle is orchestrated by `PayrollLifecycleService`; accounting by `PayrollJournalBuilder` and
`JournalService`; statutory interpretation by `GhanaStatutoryService`.

## Multi-tenancy

`TenantContext` is a request-scoped singleton populated by `ResolveOrganization` middleware from the
`X-Organization-Id` header (or the user's default organization). Every tenant-owned model uses the
`BelongsToOrganization` trait, which:

- adds a global `organization_id` filter, and
- stamps new rows with the active organization.

Membership in `organization_user` is required before the header is accepted. This gives organization-level data
isolation at the query layer, not only in controllers.

## Authentication and authorization

- Laravel Sanctum personal access tokens.
- Next.js stores the token in an **HttpOnly, SameSite=Lax cookie**; the browser never sees the token.
- Flutter stores the token in platform secure storage.
- Permission middleware (`permission:payroll.post`) plus `User::hasPermission()` backed by
  `roles / permissions / permission_role / role_user`. Super administrators bypass individual permission checks.
- Salary and bank visibility are separate permissions enforced in `EmployeeResource`.

## Payroll calculation

The engine is centralized in `PayrollCalculationService`:

- `Money` performs all arithmetic in integer minor units (pesewas), never floats.
- Statutory schedules are resolved by the payroll period end date and can be overridden per period.
- Results, earnings, deductions, tax bands and pension tiers are stored relationally, never as one JSON blob.
- The `breakdown` JSON is an explainability snapshot only.
- A run can be recalculated until approval. Posting locks the run and the journal.

## Accounting

`PayrollJournalBuilder` produces one debit line per earning and employer-pension charge, and credit lines for PAYE,
employee/employer pension tiers, loan receivables, other deductions and net pay. Every line receives up to ten
`analysis_assignments`. A balancing control line is generated only if statutory shortfalls floor net pay at zero.

## Frontends

### Next.js

- App Router, React 19, Tailwind CSS 4, TypeScript.
- Route handlers provide a backend-for-frontend: `/api/auth/login`, `/api/auth/me`, `/api/auth/logout`,
  `/api/switch-org`, and an authenticated `/api/backend/[...path]` proxy.
- The proxy forwards the HttpOnly bearer token and selected organization, so the browser never calls Laravel
  directly and no token is exposed to JavaScript.
- Client pages use typed fetch helpers and a shared enterprise shell with permission-filtered navigation.

### Flutter

- Feature-based structure under `lib/features/ess` with GetX controllers and a repository.
- Secure session storage, token interceptor, org header.
- ESS dashboard, payslips, leave, timesheets, attendance clock-in/out, approvals queue, profile.
- Offline timesheet drafts are persisted with `shared_preferences` and retried; the server remains the authority
  on duplicates, approvals and payroll inclusion.

## Shared contracts

`contracts/proto` is the canonical model definition. Money is always `{ amount: string, currency, scale }`.
Generated bindings live in `frontend/flutter_payroll/lib/contracts`,
`frontend/nextjs_payroll/lib/contracts` and `backend/laravel_payroll/app/Contracts`. See
`PROTOBUF_GENERATION.md`.

## Scalability

- Payroll calculation runs in a transaction, supports optional queueing (`POST /payroll-runs/{id}/calculate`
  with `queue=true`) and processes employees deterministically.
- Import commit processes rows in batches with per-row transactions and records every failure.
- Exports generate files outside the request path and download through authorized routes.
- Indexes cover tenant, status, period and employee lookups; journal analysis has a composite lookup index.
- Posted payroll and journals are immutable; duplicate posting is blocked in a locked transaction.

## Deployment topology

```
Internet ─► Next.js (3000/443) ─► Laravel API (8000, private) ─► MySQL 8 / MariaDB
                                        │
                                        ├─ Redis (queue/cache)
                                        └─ private object/disk storage
Flutter mobile ────────────────────────►┘
```
