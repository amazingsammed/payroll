# Security and Permissions

## Authentication

- Laravel Sanctum bearer tokens; tokens can be revoked per user.
- The Next.js console stores the token in an **HttpOnly, SameSite=Lax cookie** set by a server route handler.
  JavaScript never reads the token. The browser calls a same-origin proxy which attaches `Authorization` and
  `X-Organization-Id` before forwarding to Laravel.
- Flutter stores the token in `flutter_secure_storage` (Android encrypted shared preferences / platform keychain).
- Login attempts are rate-limited (`10/min` in addition to the API limiter).
- Successful and failed login attempts are recorded in `login_histories` with IP and user agent.
- Deactivating a user revokes all tokens.

## Tenant isolation

- `ResolveOrganization` validates the selected organization against `organization_user` membership.
- Tenant models apply a global `organization_id` scope and auto-stamp new rows.
- Cross-organization requests return HTTP 403 before data is queried.
- Employee self-service is constrained to the employee linked to the authenticated user.

## RBAC

Permissions are organization-scoped through `roles`, `permissions`, `role_user` and `permission_role`.

Core permissions:

```
employee.create            employee.view              employee.update
employee.delete            employee.salary.view       employee.salary.update
employee.bank.view         contract.manage            leave.apply
leave.approve              timesheet.submit           timesheet.approve
attendance.manage          overtime.approve           payroll.view
payroll.configure          payroll.calculate          payroll.review
payroll.approve            payroll.post               payroll.reverse
payroll.export             payslip.view               payslip.publish
statutory.configure        accounting.journal.post    accounting.journal.reverse
accounting.report.view     analysis.configure         budget.manage
loan.manage                report.view                import.manage
export.manage              payment.manage             audit.view
user.manage                organization.manage
```

Seeded roles: `super_admin`, `payroll_admin`, `hr_manager`, `hr_officer`, `finance_manager`, `supervisor`,
`employee`, `auditor`.

Important separation of duties:

- Supervisors do not automatically see employee salary or bank data. `EmployeeResource` hides those fields unless
  the user has `employee.salary.view` / `employee.bank.view`, or is viewing their own record.
- Payroll calculation, approval, posting and reversal are separate permissions.
- Statutory configuration is separate from payroll processing.
- Exporting sensitive data is permission-controlled.
- Seeded super administrators have all permissions for demonstration; production should follow least privilege.

## Sensitive data

- Employee bank account, TIN, SSNIT and salary details are returned only with the relevant permission.
- Document files are stored on the private `local` disk and served through an authorized controller route.
- Payslip PDFs are generated server-side and streamed through an authorized route.
- Passwords are hashed with Laravel's hasher; password changes require the current password.
- Audit logs redact password, remember token, two-factor secrets and device API key hashes.

## Audit trail

`AuditLog` records organization, user, employee (where relevant), module, action, auditable type/id, old values,
new values, IP, user agent, source and timestamp. Models using the `Auditable` trait write create/update/delete
events automatically.

Statutory configuration additionally records version-level audits in `statutory_setting_audits`, including clone,
update and activation actions and the reason.

Payroll controls:

- Calculations are logged with actor and timestamp.
- Approvals and postings record the actor.
- Posted runs and journals cannot be edited.
- Reversals are linked to the original and carry a mandatory reason.
- Imports preserve the original file and row-level errors.
- Bank export and payment confirmation are separate, audited steps.

## API hardening

- `/api/*` responses are JSON; unexpected errors are not rendered as HTML.
- API rate limiting is registered (`120/min` per user/IP).
- Validation uses Form Requests or explicit `validate()` calls.
- Debits must equal credits before journal posting.
- Duplicate payroll posting is blocked under a database lock.
- Negative net pay is prevented by deduction deferral.
- Tenant-scoped foreign IDs are additionally validated in critical requests.
- CORS is restricted to configured frontend origins.

## Production checklist

- [ ] Set a unique `APP_KEY`; never reuse the development key.
- [ ] Use MySQL 8/MariaDB with a least-privilege application user.
- [ ] Enable Redis for cache, queues and sessions.
- [ ] Run `php artisan queue:work` under a supervisor.
- [ ] Run the scheduler (`php artisan schedule:work` or cron).
- [ ] Serve Laravel behind HTTPS and keep it private behind the Next.js proxy.
- [ ] Set `COOKIE_SECURE=true` (default in production) and `BACKEND_URL` to the private API origin.
- [ ] Configure private file storage and backups, including `storage/app/private`.
- [ ] Rotate the seeded demo passwords and remove demo accounts.
- [ ] Review role assignments and enforce least privilege.
- [ ] Configure database backups with point-in-time recovery and test restoration.
- [ ] Add monitoring for queue failures, payroll exceptions, failed logins and statutory coverage expiry.
- [ ] Complete a Ghana statutory/legal review before production payroll.
- [ ] Penetration-test authentication, file downloads and tenant isolation.
