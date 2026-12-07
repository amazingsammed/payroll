# Data Import and Export

## Import workflow

1. Select an import type.
2. Download the type template (`/imports/templates/{type}`) or upload an existing CSV/XLSX/JSON file.
3. Optional external-column mapping.
4. Upload triggers parsing, normalization and full validation.
5. The response returns totals, errors and a preview.
6. Correct the source file and upload again if needed.
7. Commit valid rows (`POST /imports/{batch}/commit`).
8. Review the batch summary; the original file and errors remain available.

Imports never write directly to finalized payroll or posted journals. Journal entries are created as drafts;
posting remains a separate authorized action.

### Import types

| Type | Purpose |
|---|---|
| `employees` | New employee records plus opening salary |
| `employee-bank-details` | Bank/mobile payment details |
| `salary-structures` | Effective-dated basic salary changes |
| `timesheets` | Weekly hours grouped by employee/week |
| `attendance` | Clock-in/out and absence records |
| `leave-balances` | Opening leave entitlement and usage |
| `payroll-inputs` | One-time earnings/deductions for a period |
| `loans` | Employee loan records |
| `journal-entries` | Opening/historical journals, balanced per reference, created as draft |

### File handling

- Files are stored on the private `local` disk under `imports/`.
- Parsed valid rows are stored as a private JSON working file for the batch.
- `import_batches` records type, filename, stored path, mapping, counts and status.
- `import_errors` records row number, column, message and original row data (first 500 retained).
- Commit processes in chunks of 100 rows, each in its own transaction; failures do not abort the whole batch.
- A summary returns imported, failed and error messages.

### Validation

- Required fields per type.
- Employee existence and duplicate employee number detection.
- Department/branch/grade/project/cost centre/leave type/component/period code resolution.
- Numeric and hour bounds.
- Balanced journal references.
- Imported journal account codes must resolve within the organization.

## Export workflow

`POST /exports` accepts a dataset, format (`csv`, `xlsx`, `json`) and filters. The file is generated into private
storage and recorded in `export_jobs` with a row count. `GET /exports/{job}/download` streams it through an
authorized route. `export_templates` stores reusable column selections and optional schedules.

Supported datasets:

- payroll register
- GRA PAYE schedule
- SSNIT/pension schedule
- employee register
- posted journal lines
- payroll trial balance
- multidimensional analysis
- employee loan balances
- budget variance

Payroll register and statutory exports accept `payroll_run_id`. Dimension analysis accepts
`analysis_dimension_id`. Journal and trial-balance exports accept date/period filters.

## Security

- Import/export routes require `import.manage` or `export.manage`.
- Files are stored privately and never exposed as public URLs.
- Every batch, commit and download event is associated with an authenticated user.
- Sensitive exports are permission-controlled; salary and bank fields respect the API resource permissions.
- Export rows are generated server-side from the database, not from client state.

## Scheduled exports

`export_templates.schedule` and `export_jobs` provide the persistence for scheduled generation. Wire a Laravel
scheduler command to call `ExportService::generate` for active templates in production.

## Reconciliation

- Payroll register totals reconcile to `payroll_runs` totals.
- Statutory schedules reconcile to per-employee result fields.
- Trial balance and journal exports use posted journals only.
- Dimension analysis reconciles to expense debits less credits in posted journals.
