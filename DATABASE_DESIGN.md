# Database Design

The schema is relational and normalized. Monetary values use `DECIMAL(15,2)`; rates use `DECIMAL(8,4)`. JSON is
used only for flexible metadata (settings, breakdown snapshots, emergency contacts) and never as the sole source of
financial or analytic truth.

## Organization and administration

| Table | Purpose | Key relationships |
|---|---|---|
| `organizations` | Tenant root | has many legal entities, branches, users |
| `legal_entities` | Statutory employer | organization, branches |
| `branches`, `locations` | Physical/operating units | organization, legal entity |
| `departments` | Hierarchy | branch, parent department, manager employee |
| `cost_centres`, `projects`, `business_units` | Analytic sources | organization, branch, department |
| `payroll_groups` | Employee population and frequency | legal entity, branch |
| `payroll_periods` | Pay window | group, accounting period, statutory rule set |
| `accounting_periods` | Ledger period and lock | legal entity |
| `currencies` | Currency metadata | — |
| `organization_user` | Membership | organization, user |
| `roles`, `permissions`, `role_user`, `permission_role` | RBAC | organization/user/role |
| `login_histories` | Authentication audit | user |
| `audit_logs` | Business audit | organization, user, employee |
| `approval_workflows`, `approval_requests`, `approval_actions` | Generic approval framework | organization, approvable |
| `notifications` | Laravel database notifications | user |

## Human resources

`employees` is the central person/employment record. It stores personal, employment, statutory, pension and banking
information, soft deletes, and links to department, branch, location, position, grade, step, supervisor, cost centre,
business unit and payroll group.

Effective-dated history is preserved in:

- `employee_salary_history` (previous/new grade, step, salary, adjustment %, effective range, reason, approval)
- `employee_employment_history` (hire, confirmation, promotion, transfer, suspension, exit, re-engagement)
- `employment_contracts` (contract type, dates, terms, document)
- `employee_documents` (private file references)
- `employee_tax_reliefs` / `tax_reliefs`

Compensation configuration:

- `job_grades`, `salary_steps`
- `earning_types`, `deduction_types`
- `employee_earnings`, `employee_deductions`
- `payroll_inputs` (one-time earnings/deductions per period, approval status)

## Statutory

- `statutory_rule_sets` — effective-dated versions, status, default flag, soft deletes
- `tax_brackets` — sequential marginal bands per rule set and employee category
- `pension_rules` — employee/employer rates, tier split, insurable min/max
- `bonus_rules` — qualifying % of annual basic, bonus rate, excess treatment
- `overtime_rules` — category, multiplier, special/marginal/exempt treatment
- `casual_worker_rules` — withholding rate and final-tax flag
- `statutory_setting_audits` — version history and before/after values

## Payroll processing

| Table | Notes |
|---|---|
| `payroll_runs` | Workflow status, totals, selected statutory version, timestamps, reversal links |
| `payroll_run_employees` | Per-employee gross-to-net result, YTD, warnings, explainability snapshot |
| `payroll_earnings` | Relational earning lines (code, amount, taxable, pensionable, source) |
| `payroll_deductions` | Relational deduction lines including statutory and loan rows |
| `payroll_tax_details` | Applied PAYE bands and special bonus/overtime tax lines |
| `payroll_pension_details` | Tier 1, tier 2 and tier 3 employee/employer amounts |
| `payslips` | Published snapshot and secure PDF reference |
| `payroll_adjustments` | Approved correction/arrears entries |
| `payment_batches`, `payment_batch_items` | Bank/mobile/cash payment lifecycle separate from posting |

## Workforce

`shifts`, `timesheets`, `timesheet_lines`, `attendance_records`, `overtime_records`, `attendance_devices`,
`timesheet_approvals`, `leave_types`, `employee_leave_balances`, `leave_applications`, `leave_adjustments`.

Uniqueness/validation highlights:

- one timesheet per employee/week (except rejected/cancelled)
- attendance uniqueness on employee/date/clock-in
- leave balance unique per employee/type/year
- import batches preserve original files and row-level errors

## Loans

`employee_loans` stores principal, rate, term, installment, total repayable and balance. `loan_repayments` stores
the schedule and payroll-paid installments, including principal/interest split and balance after.

## Accounting

- `accounts` — hierarchical chart of accounts with type and normal balance
- `journals` — header with source morph, totals, status, posting/reversal references
- `journal_lines` — account, debit, credit, employee, source component, allocation percentage
- `analysis_dimensions` — exactly 10 configurable slots per organization
- `analysis_dimension_values` — hierarchical values
- `analysis_assignments` — one value per dimension per journal line (max 10 rows/line)
- `payroll_account_mappings` — component/group/category account overrides
- `payroll_component_analysis_rules` — default analytic splits by component
- `employee_analysis_allocations` — employee split allocations (e.g. 40% Project A / 60% Project B)

`analysis_assignments` is indexed on `(journal_line_id, analysis_dimension_id)` and
`(analysis_dimension_id, analysis_dimension_value_id)` for multidimensional reporting.

## Budgeting, import/export

`payroll_budgets`, `payroll_budget_lines`, `import_batches`, `import_errors`, `import_mappings`, `export_jobs`,
`export_templates`.

## Referential and immutability rules

- All payroll, journal, salary and timesheet foreign keys are indexed.
- Posted journals and payroll cannot be updated; reversal creates new linked records.
- Soft deletes preserve employee, grade and period history.
- Financial reporting uses relational `journal_lines` and `analysis_assignments`, not JSON.
- Imported journals enter as drafts; posting remains a separate permission.

## Development database

The existing project runs on SQLite for local development. Migrations and queries are standard Laravel schema
builder and work on MySQL 8 / MariaDB. Switch `DB_CONNECTION=mysql` and configure credentials for production.
