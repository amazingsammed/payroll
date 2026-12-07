# API Documentation (v1)

Base URL (development): `http://127.0.0.1:8000/api/v1`

The Next.js console does not call this origin from the browser. It uses an authenticated backend-for-frontend proxy
so the bearer token stays in an HttpOnly cookie.

## Response envelope

Successful single-resource responses:

```json
{ "success": true, "message": "OK", "data": { } }
```

Validation errors return HTTP 422:

```json
{
  "success": false,
  "message": "The email field is required.",
  "errors": { "email": ["The email field is required."] }
}
```

Authorization failures return HTTP 403. A missing or invalid token returns HTTP 401.

Paginated resource collections return:

```json
{
  "data": [ ],
  "links": { },
  "meta": { "current_page": 1, "last_page": 2, "per_page": 25, "total": 42 },
  "success": true,
  "message": "Employees retrieved."
}
```

Endpoints that return a raw Laravel paginator place pagination directly on `data`
(`data.current_page`, `data.data`). The web and mobile clients normalize both shapes.

## Authentication

| Method | Path | Description |
|---|---|---|
| POST | `/auth/login` | `email`, `password`, optional `device_name`; returns token and user |
| GET | `/auth/me` | Current user, roles and permission slugs |
| POST | `/auth/logout` | Revokes the current token |
| GET | `/auth/organizations` | Organizations the user can access |
| POST | `/auth/switch-organization` | Updates default organization |
| PATCH | `/auth/profile` | Name, phone, locale, password |

All endpoints below require `Authorization: Bearer <token>` and `X-Organization-Id: <id>`. Membership is validated
on every request.

## Organization

| Method | Path | Permission |
|---|---|---|
| GET | `/organization` | authenticated |
| GET | `/organization/meta` | authenticated (form metadata) |
| PUT | `/organization` | `organization.manage` |
| GET/POST/PUT/DELETE | `/organization/{type}` | read: authenticated; write: `organization.manage` |

`{type}`: `legal-entities`, `branches`, `departments`, `cost-centres`, `projects`, `business-units`, `locations`,
`payroll-groups`, `accounting-periods`, `payroll-periods`, `currencies`.

## Employees and compensation

| Method | Path | Permission |
|---|---|---|
| GET | `/employees` | `employee.view` |
| POST | `/employees` | `employee.create` |
| GET | `/employees/{employee}` | self or `employee.view` |
| PUT | `/employees/{employee}` | `employee.update`; self may update contact fields |
| DELETE | `/employees/{employee}` | `employee.delete` |
| GET | `/me/employee` | self |
| GET | `/employees/{employee}/salary-history` | `employee.salary.view` |
| POST | `/employees/{employee}/salary` | `employee.salary.update` |
| POST | `/employees/{employee}/lifecycle` | `employee.update` |
| GET/POST | `/employees/{employee}/contracts` | `contract.manage` (write) |
| GET/POST | `/employees/{employee}/documents` | self or `employee.view` |
| GET | `/employees/{employee}/employment-history` | self or `employee.view` |
| GET | `/job-grades`, `/job-grades/{id}` | authenticated |
| POST/PUT/DELETE | `/job-grades` | `payroll.configure` |
| POST/PUT/DELETE | `/job-grades/{grade}/steps` | `payroll.configure` |
| GET/POST/PUT/DELETE | `/earning-types`, `/deduction-types` | read authenticated; write `payroll.configure` |
| GET/POST/DELETE | `/employees/{employee}/earnings`, `/deductions` | read authenticated; write `employee.salary.update` |
| GET/POST | `/payroll-inputs` | authenticated; approval requires `payroll.approve` |
| POST | `/payroll-inputs/{input}/approve` | `payroll.approve` |
| GET/POST | `/tax-reliefs` | authenticated; write `payroll.configure` |

Salary adjustment payload:

```json
{ "basic_salary": "7500.00", "effective_from": "2026-12-01", "reason": "promotion", "notes": null }
```

## Statutory

| Method | Path | Permission |
|---|---|---|
| GET | `/statutory/rule-sets` | `payroll.view` |
| GET | `/statutory/rule-sets/{ruleSet}` | `payroll.view` |
| POST | `/statutory/rule-sets` | `statutory.configure` |
| PUT | `/statutory/rule-sets/{ruleSet}` | `statutory.configure` (draft only) |
| POST | `/statutory/rule-sets/{ruleSet}/validate` | `statutory.configure` |
| POST | `/statutory/rule-sets/{ruleSet}/activate` | `statutory.configure` |
| POST | `/statutory/rule-sets/{ruleSet}/duplicate` | `statutory.configure` |
| GET | `/statutory/rule-sets/{ruleSet}/audits` | `statutory.configure` |
| POST | `/statutory/test` | `payroll.view` |
| GET | `/statutory/coverage?date=YYYY-MM-DD` | `payroll.view` |

Active versions are immutable. Clone an active version, edit the draft, validate, then activate.

## Payroll processing

| Method | Path | Permission |
|---|---|---|
| GET | `/payroll-runs` | `payroll.view` |
| POST | `/payroll-runs` | `payroll.calculate` |
| GET | `/payroll-runs/dashboard` | `payroll.view` |
| GET | `/payroll-runs/{run}` | `payroll.view` |
| GET | `/payroll-runs/{run}/results` | `payroll.view` |
| GET | `/payroll-runs/{run}/results/{result}` | `payroll.view` |
| POST | `/payroll-runs/{run}/calculate` | `payroll.calculate` |
| POST | `/payroll-runs/{run}/validate` | `payroll.review` |
| POST | `/payroll-runs/{run}/submit` | `payroll.review` |
| POST | `/payroll-runs/{run}/approve` | `payroll.approve` |
| POST | `/payroll-runs/{run}/post` | `payroll.post` |
| POST | `/payroll-runs/{run}/reverse` | `payroll.reverse` |
| POST | `/payroll-runs/{run}/reopen` | `payroll.approve` |
| GET | `/payroll-runs/{run}/journal-preview` | `payroll.view` |
| POST | `/payroll-runs/{run}/journal` | `payroll.post` |
| POST | `/payroll-runs/{run}/payment-batch` | `payment.manage` |
| POST | `/payment-batches/{batch}/export` | `payment.manage` |
| POST | `/payment-batches/{batch}/confirm` | `payment.manage` |
| GET | `/payment-batches/{batch}/download` | `payment.manage` |

Calculation can be queued: `POST /payroll-runs/{id}/calculate` with `{ "queue": true }` returns HTTP 202.

Reversal requires `{ "reason": "..." }` and produces a posted reversing journal. Duplicate posting is rejected.

## Payslips and self-service

| Method | Path | Permission |
|---|---|---|
| GET | `/payslips` | self; all with `payslip.view` (use `?mine=1` for self) |
| GET | `/payslips/{payslip}` | self or `payslip.view` |
| GET | `/payslips/{payslip}/pdf` | self or `payslip.view` |
| POST | `/payslips/{payslip}/publish` | `payslip.publish` |
| POST | `/payroll-runs/{run}/publish-payslips` | `payslip.publish` |
| GET | `/me/dashboard` | self |
| GET | `/me/notifications` | self |
| POST | `/me/notifications/{notification}/read` | self |

## Workforce

| Method | Path | Permission |
|---|---|---|
| GET/POST | `/timesheets` | self submit; approvers see team |
| GET/PUT | `/timesheets/{timesheet}` | self / approver |
| POST | `/timesheets/{timesheet}/submit` | self |
| POST | `/timesheets/{timesheet}/approve`, `/reject` | `timesheet.approve` |
| GET/POST | `/attendance` | self read; write `attendance.manage` |
| POST | `/attendance/clock-in`, `/clock-out` | self |
| GET/POST | `/overtime` | self submit |
| POST | `/overtime/{overtime}/approve`, `/reject` | `overtime.approve` |
| GET/POST | `/shifts` | read authenticated; write `attendance.manage` |
| GET/POST | `/attendance-devices` | `attendance.manage` |
| POST | `/attendance-devices/{device}/sync` | `attendance.manage` |
| GET/POST | `/payroll-adjustments` | read `payroll.view`; write `payroll.review` |
| POST | `/payroll-adjustments/{adjustment}/approve` | `payroll.approve` |
| GET/POST | `/leave/types` | read authenticated; write `leave.approve` |
| GET | `/leave/balances`, `/leave/applications` | self or approver |
| POST | `/leave/applications` | self or `employee.update` |
| POST | `/leave/applications/{application}/approve`, `/reject` | `leave.approve` |
| POST | `/leave/applications/{application}/cancel` | self |
| POST | `/leave/adjustments` | `leave.approve` |
| GET/POST | `/loans` | self apply; `loan.manage` for all |
| GET | `/loans/{loan}/schedule` | self or `loan.manage` |
| POST | `/loans/{loan}/approve`, `/disburse`, `/early-settlement`, `/write-off` | `loan.manage` |

## Accounting and analytics

| Method | Path | Permission |
|---|---|---|
| GET | `/accounts` | `accounting.report.view` |
| POST/PUT/DELETE | `/accounts` | `accounting.journal.post` |
| GET | `/journals` | `accounting.report.view` |
| GET | `/journals/{journal}` | `accounting.report.view` |
| POST | `/journals` | `accounting.journal.post` |
| POST | `/journals/{journal}/approve`, `/post` | `accounting.journal.post` |
| POST | `/journals/{journal}/reverse` | `accounting.journal.reverse` |
| GET | `/accounting/trial-balance` | `accounting.report.view` |
| GET | `/accounting/ledger` | `accounting.report.view` |
| GET | `/analysis-dimensions` | authenticated |
| POST/PUT | `/analysis-dimensions` | `analysis.configure` |
| POST | `/analysis-dimensions/{dimension}/values` | `analysis.configure` |
| GET | `/account-mappings` | `accounting.report.view` |
| POST/PUT/DELETE | `/account-mappings` | `analysis.configure` |
| GET/POST | `/component-analysis-rules` | `analysis.configure` |
| GET/POST | `/employees/{employee}/allocations` | `analysis.configure` (write) |

Employee allocation payload for split reporting:

```json
{
  "allocations": [
    { "analysis_dimension_id": 5, "analysis_dimension_value_id": 12, "percentage": 40 },
    { "analysis_dimension_id": 5, "analysis_dimension_value_id": 13, "percentage": 60 }
  ]
}
```

Percentages for a dimension must total 100.

## Budgets and reports

| Method | Path | Permission |
|---|---|---|
| GET/POST | `/budgets` | `budget.manage` |
| GET | `/budgets/{budget}` | `budget.manage` |
| POST | `/budgets/{budget}/approve` | `budget.manage` |
| POST | `/budgets/scenario` | `budget.manage` |
| POST | `/budgets/compare` | `budget.manage` |
| GET | `/reports/payroll-register?payroll_run_id=` | `report.view` |
| GET | `/reports/payroll-summary?payroll_run_id=` | `report.view` |
| GET | `/reports/paye-schedule?payroll_run_id=` | `report.view` |
| GET | `/reports/ssnit-schedule?payroll_run_id=` | `report.view` |
| GET | `/reports/cost-by-dimension?analysis_dimension_id=` | `report.view` |
| GET | `/reports/headcount` | `report.view` |
| GET | `/reports/turnover` | `report.view` |
| GET | `/reports/leave-balances` | `report.view` |
| GET | `/reports/overtime` | `report.view` |
| GET | `/reports/loan-balances` | `report.view` |
| GET | `/reports/budget-variance?payroll_budget_id=` | `report.view` |
| GET | `/reports/payroll-history` | `report.view` |
| GET | `/reports/exceptions?payroll_run_id=` | `report.view` |
| GET | `/reports/drilldown` | `report.view` |

Reports accept organization-scoped filters (run, period, employee, account) where applicable. Cost-by-dimension
uses **posted** journals only.

## Import/export, audit and administration

| Method | Path | Permission |
|---|---|---|
| GET | `/imports/types` | `import.manage` |
| GET | `/imports/templates/{type}` | `import.manage` |
| GET/POST | `/imports` | `import.manage` |
| GET | `/imports/{batch}` | `import.manage` |
| GET | `/imports/{batch}/download` | `import.manage` |
| POST | `/imports/{batch}/commit` | `import.manage` |
| GET | `/exports/types` | `export.manage` |
| GET/POST | `/exports` | `export.manage` |
| GET | `/exports/{job}/download` | `export.manage` |
| GET/POST | `/export-templates` | `export.manage` |
| GET | `/audit-logs`, `/audit-logs/{log}`, `/audit-modules` | `audit.view` |
| GET/POST/PUT | `/users` | `user.manage` |
| GET/POST | `/roles` | `user.manage` |
| GET | `/permissions` | `user.manage` |
| GET | `/users/{user}/login-history` | `user.manage` |
| POST | `/users/{user}/revoke-sessions` | `user.manage` |

## Idempotency and duplicate prevention

- One payroll run per group/period/type unless explicitly forced; reversal is the controlled path.
- Payroll posting is transactional and locked; a posted journal cannot be posted again.
- Timesheets reject duplicate employee/week submissions.
- Imported journals must balance per reference and are created as drafts.
- Bank file export does not mark payroll paid; payment confirmation is a separate call.
