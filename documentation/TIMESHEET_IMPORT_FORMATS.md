# Timesheet Import Formats

## Supported sources

- Manual entry (employee, supervisor or HR)
- Mobile clock-in/out
- CSV, XLSX and JSON bulk upload
- Biometric/clocking machine export mapped into the same columns
- API submission to `/timesheets` or the import endpoint

## Template columns

A CSV template is downloadable from `GET /api/v1/imports/templates/timesheets`.

| Column | Required | Notes |
|---|---|---|
| `employee_number` | yes | Must exist in the organization |
| `work_date` | yes | ISO date; the system groups rows into Monday–Sunday weeks |
| `normal_hours` | yes | 0–24 |
| `overtime_hours` | no | 0–24 |
| `weekend_hours` | no | 0–24 |
| `holiday_hours` | no | 0–24 |
| `project_code` | no | Must resolve to a project in the organization |
| `cost_centre_code` | no | Posts analytic cost-centre value |
| `department_code` | no | Overrides employee department on the line |
| `activity` | no | Free text |
| `start_time` | no | `HH:MM` |
| `end_time` | no | `HH:MM` |
| `break_minutes` | no | Integer |

## Mapping external columns

The upload endpoint accepts an optional JSON `mapping`:

```json
{
  "External Employee ID": "employee_number",
  "Clock In": "start_time",
  "Clock Out": "end_time",
  "Normal Hours": "normal_hours",
  "Overtime": "overtime_hours",
  "Project": "project_code"
}
```

Unmapped headers are normalized (`"Clock In"` → `clock_in`) and matched to internal fields.

## Validation before payroll

`POST /imports` performs a full validation and returns:

- total rows
- valid rows
- failed rows with row numbers and messages
- preview of the first 25 valid rows

Checks include:

- employee exists
- date parses and hours are within 0–24
- project/cost centre/department codes resolve
- duplicate employee/week detection at commit
- an approved timesheet for the same week blocks overwrite

The original file is retained and downloadable. Errors are stored in `import_errors`.

## Approval workflow

1. Import creates a timesheet in `submitted` status (or manual submission sets `submitted`).
2. Supervisor/HR approves via `POST /timesheets/{id}/approve`.
3. Only `approved` timesheets contribute hours to payroll.
4. Rejection keeps the rows editable for correction and resubmission.

Approval actions are recorded in `timesheet_approvals`, and the business audit log records the change.

## Offline capture (mobile)

The Flutter app persists unsent timesheet drafts locally, including on network failure. Drafts are retried in the
background when the app regains connectivity. The server enforces duplicates, validation and approval; offline
capture never bypasses server authorization.

## Biometric readiness

`attendance_devices` stores device serial, branch, type, IP and API key hash. Imported attendance rows use
`source = biometric` or `import`, with optional device ID, latitude/longitude and work mode. A device ingestion
endpoint can be added using the same attendance validation without changing payroll.

## Attendance columns

| Column | Required |
|---|---|
| `employee_number` | yes |
| `attendance_date` | yes |
| `clock_in` | no (datetime) |
| `clock_out` | no |
| `status` | no (`present`, `absent`, `late`, …) |
| `break_minutes` | no |
| `work_mode` | no (`office`, `remote`, `field`) |

## Duplicate rules

- One timesheet per employee/week unless rejected or cancelled.
- Attendance is unique on employee/date/clock-in.
- Approved timesheets are not overwritten by imports.
- Re-imports are idempotent where the same week and employee are validated again.
