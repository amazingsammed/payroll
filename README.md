# Acme Payroll ERP

Enterprise payroll, human resources and workforce accounting for Ghana. Laravel owns payroll and accounting;
Next.js and Flutter are clients over a versioned REST API with shared protobuf contracts.

## Stack

- **Backend:** Laravel 13 / PHP 8.4, Sanctum, queues, scheduler, MySQL/MariaDB (SQLite in local dev)
- **Web:** Next.js 16 App Router, React 19, TypeScript, Tailwind CSS 4
- **Mobile:** Flutter 3.47, GetX, secure storage, offline timesheet drafts
- **Contracts:** Protocol Buffers in `contracts/proto` generated for PHP, TypeScript and Dart

## Local development

### 1. Backend

```powershell
cd backend/laravel_payroll
php artisan migrate --seed
php artisan serve --host=127.0.0.1 --port=8000
```

The seed creates the demonstration organization, chart of accounts, ten analytic dimensions, Ghana statutory
versions (2025 and 2026), 10 employees and a December 2026 payroll run.

Optional for background jobs and cache:

```powershell
php artisan queue:work
```

### 2. Web console

```powershell
cd frontend/nextjs_payroll
npm install
npm run dev
```

Open `http://localhost:3000`. The Next.js BFF keeps the API token in an HttpOnly cookie; set `BACKEND_URL` and
`COOKIE_SECURE` in `.env.local` for local development.

### 3. Mobile

```powershell
cd frontend/flutter_payroll
flutter pub get
flutter run
```

Android emulator reaches the API at `http://10.0.2.2:8000`; web/iOS simulator use `http://127.0.0.1:8000`.
Override with `--dart-define=API_BASE_URL=http://host:8000/api/v1`.

## Demo accounts

| Role | Email | Password |
|---|---|---|
| Administrator | admin@samtech.com | Password@123 |
| Payroll administrator | payroll@samtech.com | Password@123 |
| HR manager | hr@samtech.com | Password@123 |
| Finance manager | finance@samtech.com | Password@123 |
| Employee | ama.mensah@samtech.com | Password@123 |

## What is implemented

- Multi-organization foundation with tenant isolation and permission-based RBAC
- Employee master data, effective-dated salary history, contracts, lifecycle, documents
- Configurable salary grades/steps, earnings, deductions and payroll inputs
- Effective-dated Ghana PAYE, three-tier SSNIT, bonus, overtime and casual-worker rules
- Gross-to-net payroll engine with proration, leave/absence, YTD, net-pay protection, explainability and locking
- Timesheets, attendance, shifts, overtime, leave, loans
- Balanced payroll journals, chart of accounts, ten analytic dimensions, split allocations, reversal
- Payslips with PDFs, employee self-service, approvals and notifications
- Import/export centre, statutory schedules, financial and multidimensional reports, budgeting
- Next.js enterprise console and Flutter ESS/supervisor application

See `DEVELOPMENT_PROGRESS.md` for the module matrix and remaining production-hardening items.

## Tests

```powershell
cd backend/laravel_payroll; php artisan test
cd frontend/nextjs_payroll; npm run build
cd frontend/flutter_payroll; flutter test; flutter build web --release
```

## Documentation

- [Architecture](ARCHITECTURE.md)
- [Database design](DATABASE_DESIGN.md)
- [API documentation](API_DOCUMENTATION.md)
- [OpenAPI contract](openapi.yaml)
- [Payroll calculation rules](PAYROLL_CALCULATION_RULES.md)
- [Ghana statutory compliance](GHANA_STATUTORY_COMPLIANCE.md)
- [Accounting integration](ACCOUNTING_INTEGRATION.md)
- [Analytic dimensions](ANALYTIC_DIMENSIONS.md)
- [Timesheet import formats](TIMESHEET_IMPORT_FORMATS.md)
- [Data import/export](DATA_IMPORT_EXPORT.md)
- [Protobuf generation](PROTOBUF_GENERATION.md)
- [Security and permissions](SECURITY_AND_PERMISSIONS.md)
- [Development progress](DEVELOPMENT_PROGRESS.md)

> Statutory rates are configuration, not legal advice. Validate the active PAYE, SSNIT, NPRA and Labour Act
> settings with a qualified Ghanaian practitioner before running production payroll.
