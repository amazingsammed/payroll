# Mini Payroll (Dart)

A small, dependency-free Dart example of a payroll engine that:

- resolves **basic salary** from a **salary grade and step**
- prorates monthly staff using an **approved timesheet**
- pays hourly staff for approved regular hours plus paid leave
- pays overtime at a configurable multiplier
- applies optional deductions with net-pay protection
- produces per-employee payslips and run totals

## Run

```powershell
cd documentation/test
dart run main.dart
```

## Test

```powershell
cd documentation/test
dart pub get
dart test
```

## Structure

| File | Purpose |
|---|---|
| `models/salary_grade.dart` | `SalaryGrade` and `SalaryStep` pay scale |
| `models/employee.dart` | Employee, grade code, step and `PayBasis` |
| `models/payroll_period.dart` | Period date range and Monday-Friday working days |
| `models/timesheet.dart` | Daily attendance, leave, overtime and approval state |
| `models/timesheet_record.dart` | Typed raw record with entry/exit times |
| `models/universal_timesheet.dart` | Flexible timesheet importer and standard converter |
| `models/deduction.dart` | Optional fixed or percentage deductions |
| `models/payroll_result.dart` | `PayrollResult`, `DeductionLine`, `PayrollRun` |
| `payroll_engine.dart` | `PayrollEngine` with all calculation functions |
| `data/salary_grades_data.dart` | Sample salary grades and steps |
| `data/employees_data.dart` | Sample employees and pay basis |
| `data/payroll_period_data.dart` | Sample pay period |
| `data/deductions_data.dart` | Sample pension and welfare deductions |
| `data/timesheets_data.dart` | Raw sample timesheet records in universal format |
| `main.dart` | Runnable demo that imports timesheets and prints the payroll run |
| `test/payroll_engine_test.dart` | Unit tests for the calculation rules |
| `test/universal_timesheet_test.dart` | Tests for flexible import and conversion |

## Universal timesheet import

Business timesheet exports can arrive as JSON, CSV, or Dart maps. `UniversalTimesheet`
normalises them into the standard `Timesheet` model:

```dart
final conversion = UniversalTimesheet.fromJson({
  'employeeId': 'EMP001',
  'periodStart': '2026-12-01',
  'periodEnd': '2026-12-31',
  'status': 'approved',
  'entries': [
    {'date': '2026-12-01', 'hours': 8, 'ot': 2},
    {'date': '2026-12-04', 'type': 'paid_leave'},
    {'date': '2026-12-07', 'type': 'unpaid_leave'},
  ],
}).toStandardTimesheets();

final run = engine.calculatePayroll(
  employees: employees,
  period: period,
  timesheets: conversion.timesheets,
);
```

It also accepts:

- `UniversalTimesheet.fromCsv(csv)`
- `UniversalTimesheet.fromRows(records)`
- `UniversalTimesheet.fromRecords(timesheetRecords)` using `TimesheetRecord` models
- JSON with `entries`, `rows`, `days`, `records`, `lines`, `details`,
  `timesheets` or `data`
- a date-to-hours map such as `{'2026-12-01': 8}`
- clock-in/clock-out or entry/exit times plus break minutes
- total hours, split into regular and overtime at the standard day length
- common aliases such as `employee_id`, `staffId`, `date`, `work_date`,
  `regular_hours`, `hours`, `ot`, `pto`, `annual leave`, `unpaid`, `approved`
- multiple employees in one import; duplicate dates are merged
- duplicate or conflicting entries, which produce warnings

`toStandardTimesheets()` returns `conversion.timesheets` (keyed by employee id)
and `conversion.warnings` for ambiguous data.

## Calculation rules

1. `monthly basic = grade.basicForStep(employee.step)`
2. `daily rate = monthly basic / period working days`
3. `hourly rate = daily rate / standard hours per day` (default 8)
4. **Monthly staff:**
   - a worked day earns its worked fraction of a standard day,
   - approved paid leave earns one full day,
   - unpaid leave earns nothing,

   `basic salary = monthly basic x payable day-equivalents / working days`
5. **Hourly staff:** paid hours are approved regular hours plus paid leave
   days at the standard day length.

   `basic salary = paid hours x hourly rate`
6. `overtime pay = overtime hours x hourly rate x overtime multiplier`
   (default 1.5)
7. `gross pay = basic salary + overtime pay`
8. Deductions are applied in order and never take net pay below zero.

The engine requires an `approved` timesheet by default. Set
`requireApprovedTimesheet: false` to pay monthly staff their full basic salary
when no timesheet exists; hourly staff still receive zero without hours.
Timesheets must belong to the employee and match the payroll period.

## Notes

This is a teaching example, not the production engine. The main application's
rules live in `PAYROLL_CALCULATION_RULES.md` and use integer minor units,
effective-dated salary history, statutory pension/PAYE schedules, YTD totals and
immutable posted runs.
