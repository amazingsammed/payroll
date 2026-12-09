import 'package:test/test.dart';

import '../models/employee.dart';
import '../models/payroll_period.dart';
import '../models/salary_grade.dart';
import '../models/timesheet.dart';
import '../models/timesheet_record.dart';
import '../models/universal_timesheet.dart';
import '../payroll_engine.dart';

void main() {
  group('JSON import', () {
    test('reads aliases, mixed date formats, leave and approval state', () {
      final universal = UniversalTimesheet.fromJson({
        'employee_id': 'E1',
        'period': {
          'start': '2026-12-01',
          'end': '2026-12-07',
        },
        'status': 'approved',
        'rows': [
          {'work_date': '01/12/2026', 'regular_hours': 8, 'ot': 2},
          {'work_date': '02/12/2026', 'hours': 8},
          {'work_date': '03/12/2026', 'hours': 4},
          {'work_date': '04/12/2026', 'type': 'paid_leave'},
          {'work_date': '07/12/2026', 'type': 'unpaid leave'},
        ],
      });

      final conversion = universal.toStandardTimesheets();
      final timesheet = conversion.timesheets['E1']!;

      expect(timesheet.periodStart, DateTime(2026, 12, 1));
      expect(timesheet.periodEnd, DateTime(2026, 12, 7));
      expect(timesheet.status, TimesheetStatus.approved);
      expect(timesheet.days, hasLength(5));
      expect(timesheet.regularHours, 20);
      expect(timesheet.overtimeHours, 2);
      expect(timesheet.paidLeaveDays, 1);
      expect(conversion.warnings, isEmpty);
    });

    test('reads an object keyed by date with total hours', () {
      final universal = UniversalTimesheet.fromJson({
        'employeeId': 'E1',
        'periodStart': '2026-12-01',
        'periodEnd': '2026-12-07',
        'days': {
          '2026-12-01': 10,
          '2026-12-02': 8,
        },
      });

      final conversion = universal.toStandardTimesheets();
      final timesheet = conversion.timesheets['E1']!;

      expect(timesheet.regularHours, 16);
      expect(timesheet.overtimeHours, 2); // 10h day = 8 regular + 2 overtime
    });

    test('reads a single record under entries', () {
      final universal = UniversalTimesheet.fromJson({
        'employeeId': 'E1',
        'periodStart': '2026-12-01',
        'periodEnd': '2026-12-07',
        'entries': {
          'date': '2026-12-01',
          'hours': 8,
        },
      });

      final conversion = universal.toStandardTimesheets();

      expect(conversion.timesheets['E1']!.regularHours, 8);
    });

    test('reads a list of per-employee timesheet objects', () {
      final universal = UniversalTimesheet.fromJson([
        {
          'employeeId': 'E1',
          'status': 'approved',
          'entries': [
            {'date': '2026-12-01', 'hours': 8},
            {'date': '2026-12-02', 'hours': 8},
          ],
        },
        {
          'employeeId': 'E2',
          'status': 'approved',
          'entries': [
            {'date': '2026-12-01', 'hours': 4},
          ],
        },
      ]);

      final conversion = universal.toStandardTimesheets(period: _week);

      expect(conversion.timesheets.keys, containsAll(['E1', 'E2']));
      expect(conversion.timesheets['E1']!.regularHours, 16);
      expect(conversion.timesheets['E2']!.regularHours, 4);
    });
  });

  group('typed records', () {
    test('converts TimesheetRecord models to a standard timesheet', () {
      final records = [
        TimesheetRecord(
          employeeId: 'E1',
          date: DateTime(2026, 12, 1),
          entryTime: '08:00',
          exitTime: '17:00',
          breakMinutes: 60,
        ),
        TimesheetRecord(
          employeeId: 'E1',
          date: DateTime(2026, 12, 2),
          type: TimesheetRecordType.paidLeave,
        ),
      ];

      final conversion = UniversalTimesheet.fromRecords(
        records,
      ).toStandardTimesheets(period: _week);
      final timesheet = conversion.timesheets['E1']!;

      expect(timesheet.regularHours, 8);
      expect(timesheet.paidLeaveDays, 1);
      expect(timesheet.days, hasLength(2));
      expect(timesheet.status, TimesheetStatus.approved);
    });

    test('validates times on worked and leave records', () {
      expect(
        () => TimesheetRecord(
          employeeId: 'E1',
          date: DateTime(2026, 12, 1),
        ),
        throwsArgumentError,
      );
      expect(
        () => TimesheetRecord(
          employeeId: 'E1',
          date: DateTime(2026, 12, 1),
          type: TimesheetRecordType.paidLeave,
          entryTime: '08:00',
          exitTime: '17:00',
        ),
        throwsArgumentError,
      );
    });
  });

  group('CSV import', () {
    test('reads multiple employees and merges duplicate dates', () {
      const csv = '''
employee_id,date,regular_hours,overtime_hours,type,status
E1,2026-12-01,8,0,worked,approved
E1,2026-12-02,4,0,worked,approved
E1,2026-12-02,4,0,worked,approved
E2,2026-12-01,0,0,paid_leave,approved
''';

      final conversion =
          UniversalTimesheet.fromCsv(csv).toStandardTimesheets(period: _week);

      expect(conversion.timesheets.keys, containsAll(['E1', 'E2']));
      expect(conversion.timesheets['E1']!.regularHours, 16);
      expect(conversion.timesheets['E1']!.days, hasLength(2));
      expect(conversion.timesheets['E2']!.paidLeaveDays, 1);
    });
  });

  group('time formats', () {
    test('calculates hours from entry and exit times plus break', () {
      final universal = UniversalTimesheet.fromRows(
        [
          {
            'employeeId': 'E1',
            'date': '2026-12-01',
            'entryTime': '08:00',
            'exitTime': '18:00',
            'breakMinutes': 60,
          },
        ],
        periodStart: DateTime(2026, 12, 1),
        periodEnd: DateTime(2026, 12, 1),
      );

      final day = universal.toStandardTimesheet().days.single;

      expect(day.regularHours, 8);
      expect(day.overtimeHours, 1);
    });

    test('handles an overnight shift', () {
      final universal = UniversalTimesheet.fromRows(
        [
          {
            'employeeId': 'E1',
            'date': '2026-12-01',
            'time_in': '22:00',
            'time_out': '06:00',
          },
        ],
        periodStart: DateTime(2026, 12, 1),
        periodEnd: DateTime(2026, 12, 1),
      );

      expect(universal.toStandardTimesheet().regularHours, 8);
    });

    test('splits total hours using the standard day length', () {
      final universal = UniversalTimesheet.fromRows(
        [
          {
            'employeeId': 'E1',
            'date': '2026-12-01',
            'hours': 9.5,
          },
        ],
        periodStart: DateTime(2026, 12, 1),
        periodEnd: DateTime(2026, 12, 1),
      );

      final day = universal.toStandardTimesheet().days.single;

      expect(day.regularHours, 8);
      expect(day.overtimeHours, 1.5);
    });
  });

  group('merging and validation', () {
    test('paid leave takes precedence over worked hours with a warning', () {
      final universal = UniversalTimesheet.fromRows(
        [
          {'employeeId': 'E1', 'date': '2026-12-01', 'regularHours': 4},
          {'employeeId': 'E1', 'date': '2026-12-01', 'type': 'paidLeave'},
        ],
        periodStart: DateTime(2026, 12, 1),
        periodEnd: DateTime(2026, 12, 1),
      );

      final conversion = universal.toStandardTimesheets();
      final day = conversion.timesheets['E1']!.days.single;

      expect(day.type, TimesheetDayType.paidLeave);
      expect(conversion.warnings, isNotEmpty);
    });

    test('unpaid leave merged with worked hours pays only worked hours', () {
      final universal = UniversalTimesheet.fromRows(
        [
          {'employeeId': 'E1', 'date': '2026-12-01', 'regularHours': 4},
          {'employeeId': 'E1', 'date': '2026-12-01', 'type': 'unpaidLeave'},
        ],
        periodStart: DateTime(2026, 12, 1),
        periodEnd: DateTime(2026, 12, 1),
      );

      final conversion = universal.toStandardTimesheets();
      final day = conversion.timesheets['E1']!.days.single;

      expect(day.type, TimesheetDayType.worked);
      expect(day.regularHours, 4);
      expect(conversion.warnings, isNotEmpty);
    });

    test('rejects rows outside the selected period', () {
      final universal = UniversalTimesheet.fromRows([
        {'employeeId': 'E1', 'date': '2026-12-08', 'regularHours': 8},
      ]);

      expect(
        () => universal.toStandardTimesheets(period: _week),
        throwsA(isA<UniversalTimesheetException>()),
      );
    });

    test('can ignore rows outside the selected period', () {
      final universal = UniversalTimesheet.fromRows([
        {'employeeId': 'E1', 'date': '2026-12-08', 'regularHours': 8},
      ]);

      final conversion = universal.toStandardTimesheets(
        period: _week,
        ignoreOutsidePeriod: true,
      );

      expect(conversion.timesheets, isEmpty);
      expect(conversion.warnings, isNotEmpty);
    });

    test('rejects a record without an employee or date', () {
      expect(
        () => UniversalTimesheet.fromRows([
          {'date': '2026-12-01', 'regularHours': 8},
        ]),
        throwsA(isA<UniversalTimesheetException>()),
      );
      expect(
        () => UniversalTimesheet.fromRows([
          {'employeeId': 'E1', 'regularHours': 8},
        ]),
        throwsA(isA<UniversalTimesheetException>()),
      );
    });
  });

  group('basic salary integration', () {
    test('converted timesheet drives monthly basic salary proration', () {
      final employee = Employee(
        id: 'E1',
        firstName: 'Test',
        lastName: 'User',
        gradeCode: 'G1',
        step: 1,
      );
      final engine = PayrollEngine(
        grades: [
          SalaryGrade(
            code: 'G1',
            name: 'Test Grade',
            steps: const [
              SalaryStep(number: 1, monthlyBasic: 1000),
            ],
          ),
        ],
      );

      final universal = UniversalTimesheet.fromRows(
        [
          {'employeeId': 'E1', 'date': '2026-12-01', 'regularHours': 8},
          {'employeeId': 'E1', 'date': '2026-12-02', 'regularHours': 8},
          {'employeeId': 'E1', 'date': '2026-12-03', 'regularHours': 8},
          {
            'employeeId': 'E1',
            'date': '2026-12-04',
            'type': 'unpaidLeave',
          },
          {
            'employeeId': 'E1',
            'date': '2026-12-07',
            'type': 'paidLeave',
          },
        ],
        periodStart: _week.start,
        periodEnd: _week.end,
        status: TimesheetStatus.approved,
      );

      final timesheet = universal.toStandardTimesheet(period: _week);
      final result = engine.calculate(
        employee,
        _week,
        timesheet: timesheet,
      );

      expect(result.daysPayable, 4);
      expect(result.basicSalary, 800);
      expect(result.grossPay, 800);
    });
  });
}

PayrollPeriod get _week => PayrollPeriod(
      name: 'Test week',
      start: DateTime(2026, 12, 1),
      end: DateTime(2026, 12, 7),
    );
