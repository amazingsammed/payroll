import 'package:test/test.dart';

import '../models/deduction.dart';
import '../models/employee.dart';
import '../models/payroll_period.dart';
import '../models/salary_grade.dart';
import '../models/timesheet.dart';
import '../payroll_engine.dart';

void main() {
  group('salary grades and steps', () {
    test('resolves monthly basic from the grade and step', () {
      final employee = _employee(step: 2);

      expect(_engine().monthlyBasicFor(employee), 2000);
    });

    test('rejects a step that does not exist', () {
      expect(
        () => _engine().monthlyBasicFor(_employee(step: 9)),
        throwsA(isA<PayrollException>()),
      );
    });

    test('rejects an unknown grade code', () {
      final employee = Employee(
        id: 'E1',
        firstName: 'Test',
        lastName: 'User',
        gradeCode: 'NOPE',
        step: 1,
      );

      expect(
        () => _engine().monthlyBasicFor(employee),
        throwsA(isA<PayrollException>()),
      );
    });

    test('exposes minimum and maximum step salaries', () {
      final grade = _grade();

      expect(grade.minimumBasic, 1000);
      expect(grade.maximumBasic, 3000);
    });

    test('validates step data', () {
      expect(
        () => SalaryGrade(
          code: 'G1',
          name: 'Test',
          steps: const [
            SalaryStep(number: 1, monthlyBasic: 1000),
            SalaryStep(number: 1, monthlyBasic: 2000),
          ],
        ),
        throwsArgumentError,
      );
      expect(
        () => SalaryGrade(
          code: 'G1',
          name: 'Test',
          steps: const [SalaryStep(number: 1, monthlyBasic: 0)],
        ),
        throwsArgumentError,
      );
      expect(
        () => SalaryGrade(code: 'G1', name: 'Test', steps: const []),
        throwsArgumentError,
      );
      expect(
        () => SalaryGrade(
          code: 'G1',
          name: '',
          steps: const [SalaryStep(number: 1, monthlyBasic: 1000)],
        ),
        throwsArgumentError,
      );
    });
  });

  group('employee data', () {
    test('requires an id, name, grade and valid step', () {
      expect(
        () => Employee(
          id: '',
          firstName: 'Test',
          lastName: 'User',
          gradeCode: 'G1',
          step: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => Employee(
          id: 'E1',
          firstName: '',
          lastName: 'User',
          gradeCode: 'G1',
          step: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => Employee(
          id: 'E1',
          firstName: 'Test',
          lastName: 'User',
          gradeCode: 'G1',
          step: 0,
        ),
        throwsArgumentError,
      );
    });
  });

  group('period and rates', () {
    test('counts Monday to Friday working days', () {
      final period = _week;

      expect(period.workingDays, 5);
      expect(period.workingDates, hasLength(5));
      expect(period.contains(DateTime(2026, 12, 7)), isTrue);
      expect(period.contains(DateTime(2026, 12, 8)), isFalse);
    });

    test('derives daily and hourly rates from monthly basic', () {
      final engine = _engine();

      expect(engine.dailyRate(_employee(), _week), 200);
      expect(engine.hourlyRate(_employee(), _week), 25);
    });

    test('rejects a period with no working days', () {
      final weekend = PayrollPeriod(
        name: 'Weekend',
        start: DateTime(2026, 12, 5),
        end: DateTime(2026, 12, 6),
      );

      expect(weekend.workingDays, 0);
      expect(
        () => _engine().dailyRate(_employee(), weekend),
        throwsA(isA<PayrollException>()),
      );
      expect(
        () => _engine().calculate(_employee(), weekend),
        throwsA(isA<PayrollException>()),
      );
    });
  });

  group('monthly basic salary', () {
    test('pays full basic for full attendance', () {
      final period = _week;

      final result = _engine().calculate(
        _employee(),
        period,
        timesheet: _timesheet(period: period),
      );

      expect(result.workingDays, 5);
      expect(result.daysPayable, 5);
      expect(result.basicSalary, 1000);
      expect(result.overtimePay, 0);
      expect(result.grossPay, 1000);
    });

    test('prorates for unpaid leave', () {
      final period = _week;
      final dates = period.workingDates;
      final timesheet = _timesheet(
        period: period,
        days: [
          TimesheetDay(date: dates[0], regularHours: 8),
          TimesheetDay(date: dates[1], regularHours: 8),
          TimesheetDay(date: dates[2], regularHours: 8),
          TimesheetDay(date: dates[3], type: TimesheetDayType.unpaidLeave),
          TimesheetDay(date: dates[4], type: TimesheetDayType.unpaidLeave),
        ],
      );

      final result =
          _engine().calculate(_employee(), period, timesheet: timesheet);

      expect(result.daysPayable, 3);
      expect(result.basicSalary, 600);
    });

    test('counts approved paid leave as a payable day', () {
      final period = _week;
      final dates = period.workingDates;
      final timesheet = _timesheet(
        period: period,
        days: [
          TimesheetDay(date: dates[0], regularHours: 8),
          TimesheetDay(date: dates[1], regularHours: 8),
          TimesheetDay(date: dates[2], type: TimesheetDayType.paidLeave),
          TimesheetDay(date: dates[3], type: TimesheetDayType.unpaidLeave),
          TimesheetDay(date: dates[4], type: TimesheetDayType.unpaidLeave),
        ],
      );

      final result =
          _engine().calculate(_employee(), period, timesheet: timesheet);

      expect(result.daysPayable, 3);
      expect(result.basicSalary, 600);
    });

    test('prorates a partial day by its hours', () {
      final period = _week;
      final dates = period.workingDates;
      final timesheet = _timesheet(
        period: period,
        days: [
          TimesheetDay(date: dates[0], regularHours: 4),
          TimesheetDay(date: dates[1], regularHours: 8),
          TimesheetDay(date: dates[2], regularHours: 8),
          TimesheetDay(date: dates[3], regularHours: 8),
          TimesheetDay(date: dates[4], regularHours: 8),
        ],
      );

      final result =
          _engine().calculate(_employee(), period, timesheet: timesheet);

      expect(result.daysPayable, 4.5);
      expect(result.basicSalary, 900);
    });

    test('pays overtime at the configured multiplier', () {
      final period = _week;
      final dates = period.workingDates;
      final timesheet = _timesheet(
        period: period,
        days: [
          TimesheetDay(date: dates[0], regularHours: 8, overtimeHours: 4),
          TimesheetDay(date: dates[1], regularHours: 8),
          TimesheetDay(date: dates[2], regularHours: 8),
          TimesheetDay(date: dates[3], regularHours: 8),
          TimesheetDay(date: dates[4], regularHours: 8),
        ],
      );

      final result =
          _engine().calculate(_employee(), period, timesheet: timesheet);

      expect(result.basicSalary, 1000);
      expect(result.overtimePay, 150);
      expect(result.grossPay, 1150);
    });

    test('requires an approved timesheet by default', () {
      expect(
        () => _engine().calculate(_employee(), _week),
        throwsA(isA<PayrollException>()),
      );
      expect(
        () => _engine().calculate(
          _employee(),
          _week,
          timesheet: _timesheet(status: TimesheetStatus.draft),
        ),
        throwsA(isA<PayrollException>()),
      );
    });

    test('pays full basic without a timesheet when optional', () {
      final engine = _engine(
        settings: const PayrollSettings(requireApprovedTimesheet: false),
      );

      final result = engine.calculate(_employee(), _week);

      expect(result.basicSalary, 1000);
      expect(result.daysPayable, 5);
      expect(result.warnings, isNotEmpty);
    });

    test('uses an unapproved timesheet with a warning when optional', () {
      final engine = _engine(
        settings: const PayrollSettings(requireApprovedTimesheet: false),
      );

      final result = engine.calculate(
        _employee(),
        _week,
        timesheet: _timesheet(status: TimesheetStatus.draft),
      );

      expect(result.basicSalary, 1000);
      expect(result.warnings, isNotEmpty);
    });

    test('rejects a timesheet for another employee', () {
      expect(
        () => _engine().calculate(
          _employee(),
          _week,
          timesheet: _timesheet(employeeId: 'E2', period: _week),
        ),
        throwsA(isA<PayrollException>()),
      );
    });

    test('rejects a timesheet for another period', () {
      final other = PayrollPeriod(
        name: 'Other week',
        start: DateTime(2026, 12, 2),
        end: DateTime(2026, 12, 7),
      );

      expect(
        () => _engine().calculate(
          _employee(),
          _week,
          timesheet: _timesheet(period: other),
        ),
        throwsA(isA<PayrollException>()),
      );
    });
  });

  group('hourly basic salary', () {
    test('pays regular hours plus paid leave hours at the hourly rate', () {
      final period = _week;
      final dates = period.workingDates;
      final timesheet = _timesheet(
        period: period,
        days: [
          TimesheetDay(date: dates[0], regularHours: 8),
          TimesheetDay(date: dates[1], regularHours: 8),
          TimesheetDay(date: dates[2], regularHours: 4, overtimeHours: 4),
          TimesheetDay(date: dates[3], type: TimesheetDayType.paidLeave),
          TimesheetDay(date: dates[4], type: TimesheetDayType.unpaidLeave),
        ],
      );

      final result = _engine().calculate(
        _employee(payBasis: PayBasis.hourly),
        period,
        timesheet: timesheet,
      );

      // 20 regular hours + 8 paid leave hours = 28 paid hours x 25 = 700.
      expect(result.regularHours, 20);
      expect(result.daysPayable, 3.5);
      expect(result.basicSalary, 700);
      expect(result.overtimePay, 150);
      expect(result.grossPay, 850);
    });

    test('pays zero without a timesheet when optional', () {
      final engine = _engine(
        settings: const PayrollSettings(requireApprovedTimesheet: false),
      );

      final result = engine.calculate(
        _employee(payBasis: PayBasis.hourly),
        _week,
      );

      expect(result.basicSalary, 0);
      expect(result.grossPay, 0);
      expect(result.warnings, isNotEmpty);
    });

    test('requires a timesheet when configured', () {
      expect(
        () => _engine().calculate(_employee(payBasis: PayBasis.hourly), _week),
        throwsA(isA<PayrollException>()),
      );
    });
  });

  group('deductions and net pay', () {
    test('applies fixed and percentage deductions to gross pay', () {
      final result = _engine().calculate(
        _employee(),
        _week,
        timesheet: _timesheet(),
        deductions: [
          DeductionRule(
            name: 'Welfare',
            type: DeductionType.fixedAmount,
            value: 100,
          ),
          DeductionRule(
            name: 'Pension',
            type: DeductionType.percentageOfGross,
            value: 10,
          ),
        ],
      );

      expect(result.grossPay, 1000);
      expect(result.totalDeductions, 200); // 100 + 10% of 1000
      expect(result.netPay, 800);
    });

    test('never takes net pay below zero', () {
      final result = _engine().calculate(
        _employee(),
        _week,
        timesheet: _timesheet(),
        deductions: [
          DeductionRule(
            name: 'Large advance',
            type: DeductionType.fixedAmount,
            value: 1200,
          ),
        ],
      );

      expect(result.totalDeductions, 1000);
      expect(result.netPay, 0);
      expect(result.warnings, isNotEmpty);
    });

    test('validates deduction rules', () {
      expect(
        () => DeductionRule(
          name: '',
          type: DeductionType.fixedAmount,
          value: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => DeductionRule(
          name: 'Bad',
          type: DeductionType.percentageOfGross,
          value: 101,
        ),
        throwsArgumentError,
      );
    });
  });

  group('payroll run', () {
    test('calculates every employee and totals the run', () {
      final period = _week;
      final employees = [_employee(), _employee(id: 'E2', step: 2)];
      final timesheets = {
        for (final employee in employees)
          employee.id: _timesheet(employeeId: employee.id, period: period),
      };

      final run = _engine().calculatePayroll(
        employees: employees,
        period: period,
        timesheets: timesheets,
      );

      expect(run.results, hasLength(2));
      expect(run.totalBasicSalary, 3000); // 1000 + 2000
      expect(run.totalGrossPay, 3000);
      expect(run.totalNetPay, 3000);
    });

    test('rejects duplicate employees', () {
      final employee = _employee();

      expect(
        () => _engine().calculatePayroll(
          employees: [employee, employee],
          period: _week,
          timesheets: {'E1': _timesheet()},
        ),
        throwsA(isA<PayrollException>()),
      );
    });

    test('rejects a timesheet for an unknown employee', () {
      expect(
        () => _engine().calculatePayroll(
          employees: [_employee()],
          period: _week,
          timesheets: {'E2': _timesheet(employeeId: 'E2')},
        ),
        throwsA(isA<PayrollException>()),
      );
    });

    test('requires a timesheet for every employee by default', () {
      expect(
        () => _engine().calculatePayroll(
          employees: [_employee()],
          period: _week,
        ),
        throwsA(isA<PayrollException>()),
      );
    });
  });

  group('timesheet rules', () {
    test('rejects duplicate dates', () {
      final period = _week;
      final date = period.workingDates.first;

      expect(
        () => _timesheet(
          period: period,
          days: [
            TimesheetDay(date: date, regularHours: 8),
            TimesheetDay(date: date, regularHours: 8),
          ],
        ),
        throwsArgumentError,
      );
    });

    test('rejects days outside the period', () {
      expect(
        () => _timesheet(
          period: _week,
          days: [TimesheetDay(date: DateTime(2026, 12, 8), regularHours: 8)],
        ),
        throwsArgumentError,
      );
    });

    test('rejects hours recorded on a leave day', () {
      expect(
        () => TimesheetDay(
          date: DateTime(2026, 12, 1),
          type: TimesheetDayType.paidLeave,
          regularHours: 1,
        ),
        throwsArgumentError,
      );
    });

    test('rejects more than 24 hours in a day', () {
      expect(
        () => TimesheetDay(
          date: DateTime(2026, 12, 1),
          regularHours: 20,
          overtimeHours: 5,
        ),
        throwsArgumentError,
      );
    });

    test('rejects negative hours', () {
      expect(
        () => TimesheetDay(date: DateTime(2026, 12, 1), regularHours: -1),
        throwsArgumentError,
      );
    });

    test('sorts days and copies approval state', () {
      final period = _week;
      final draft = _timesheet(
        period: period,
        status: TimesheetStatus.draft,
        days: [
          TimesheetDay(date: period.workingDates.last, regularHours: 8),
          TimesheetDay(date: period.workingDates.first, regularHours: 8),
        ],
      );

      expect(draft.days.first.date, period.workingDates.first);
      expect(draft.isApproved, isFalse);

      final approved = draft.approve();

      expect(approved.isApproved, isTrue);
      expect(draft.isApproved, isFalse);
      expect(approved.employeeId, draft.employeeId);
    });
  });

  group('engine configuration', () {
    test('requires at least one unique grade', () {
      expect(
        () => PayrollEngine(grades: <SalaryGrade>[]),
        throwsA(isA<PayrollException>()),
      );
      expect(
        () => PayrollEngine(grades: [_grade(), _grade()]),
        throwsA(isA<PayrollException>()),
      );
    });

    test('validates settings', () {
      expect(
        () => PayrollEngine(
          grades: [_grade()],
          settings: const PayrollSettings(standardHoursPerDay: 0),
        ),
        throwsA(isA<PayrollException>()),
      );
      expect(
        () => PayrollEngine(
          grades: [_grade()],
          settings: const PayrollSettings(overtimeMultiplier: 0.5),
        ),
        throwsA(isA<PayrollException>()),
      );
    });
  });
}

PayrollPeriod get _week => PayrollPeriod(
      name: 'Test week',
      start: DateTime(2026, 12, 1),
      end: DateTime(2026, 12, 7),
    );

SalaryGrade _grade() => SalaryGrade(
      code: 'G1',
      name: 'Test Grade',
      steps: const [
        SalaryStep(number: 1, monthlyBasic: 1000),
        SalaryStep(number: 2, monthlyBasic: 2000),
        SalaryStep(number: 3, monthlyBasic: 3000),
      ],
    );

Employee _employee({
  String id = 'E1',
  int step = 1,
  PayBasis payBasis = PayBasis.monthly,
}) =>
    Employee(
      id: id,
      firstName: 'Test',
      lastName: 'User',
      gradeCode: 'G1',
      step: step,
      payBasis: payBasis,
    );

PayrollEngine _engine({PayrollSettings settings = const PayrollSettings()}) =>
    PayrollEngine(grades: [_grade()], settings: settings);

Timesheet _timesheet({
  String employeeId = 'E1',
  PayrollPeriod? period,
  List<TimesheetDay>? days,
  TimesheetStatus status = TimesheetStatus.approved,
}) {
  final resolvedPeriod = period ?? _week;
  return Timesheet(
    employeeId: employeeId,
    periodStart: resolvedPeriod.start,
    periodEnd: resolvedPeriod.end,
    days: days ??
        [
          for (final date in resolvedPeriod.workingDates)
            TimesheetDay(date: date, regularHours: 8),
        ],
    status: status,
  );
}
