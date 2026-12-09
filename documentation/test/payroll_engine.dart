import 'dart:math' as math;

import 'models/deduction.dart';
import 'models/employee.dart';
import 'models/payroll_period.dart';
import 'models/payroll_result.dart';
import 'models/salary_grade.dart';
import 'models/timesheet.dart';

/// Payroll rules that can be changed without touching the calculation logic.
class PayrollSettings {
  const PayrollSettings({
    this.standardHoursPerDay = 8,
    this.overtimeMultiplier = 1.5,
    this.requireApprovedTimesheet = true,
  });

  /// A full working day in hours.
  final double standardHoursPerDay;

  /// Overtime pay multiplier, for example 1.5 for time and a half.
  final double overtimeMultiplier;

  /// Whether payroll may run without an approved timesheet.
  final bool requireApprovedTimesheet;
}

/// A payroll rule was broken, for example a missing grade or timesheet.
class PayrollException implements Exception {
  const PayrollException(this.message);

  final String message;

  @override
  String toString() => 'PayrollException: $message';
}

/// Calculates basic salary, overtime, deductions and net pay.
///
/// Basic salary comes from the employee's salary grade and step. Monthly staff
/// are prorated using an approved timesheet; hourly staff are paid for regular
/// hours worked plus paid leave.
class PayrollEngine {
  PayrollEngine({
    required List<SalaryGrade> grades,
    this.settings = const PayrollSettings(),
  }) {
    if (grades.isEmpty) {
      throw const PayrollException('At least one salary grade is required');
    }
    for (final grade in grades) {
      if (_grades.containsKey(grade.code)) {
        throw PayrollException('Duplicate salary grade code: ${grade.code}');
      }
      _grades[grade.code] = grade;
    }
    if (settings.standardHoursPerDay <= 0) {
      throw const PayrollException('Standard hours per day must be positive');
    }
    if (settings.overtimeMultiplier < 1) {
      throw const PayrollException('Overtime multiplier must be at least 1');
    }
  }

  final PayrollSettings settings;
  final Map<String, SalaryGrade> _grades = {};

  List<SalaryGrade> get grades => List.unmodifiable(_grades.values);

  /// Full monthly basic salary from the employee's grade and step.
  ///
  /// Throws a [PayrollException] for an unknown grade or step.
  double monthlyBasicFor(Employee employee) {
    final grade = _gradeFor(employee.gradeCode);
    try {
      return grade.basicForStep(employee.step);
    } on RangeError {
      throw PayrollException(
        'Grade ${grade.code} has no step ${employee.step} '
        'for employee ${employee.id}',
      );
    }
  }

  /// Monthly basic divided by the period's Monday-Friday working days.
  double dailyRate(Employee employee, PayrollPeriod period) {
    _validatePeriod(period);
    return _round2(monthlyBasicFor(employee) / period.workingDays);
  }

  /// Daily rate divided by the standard hours per day.
  double hourlyRate(Employee employee, PayrollPeriod period) =>
      _round2(dailyRate(employee, period) / settings.standardHoursPerDay);

  /// Calculates one employee's pay for [period].
  ///
  /// [timesheet] must be approved unless
  /// [PayrollSettings.requireApprovedTimesheet] is false. Without a timesheet,
  /// monthly staff receive their full basic salary and hourly staff receive
  /// zero; both cases add a warning to the result.
  PayrollResult calculate(
    Employee employee,
    PayrollPeriod period, {
    Timesheet? timesheet,
    List<DeductionRule> deductions = const [],
  }) {
    _validatePeriod(period);

    final grade = _gradeFor(employee.gradeCode);
    final monthlyBasic = monthlyBasicFor(employee);
    final workingDays = period.workingDays;
    final daily = _round2(monthlyBasic / workingDays);
    final hourly = _round2(daily / settings.standardHoursPerDay);
    final warnings = <String>[];

    final checkedTimesheet =
        _checkTimesheet(employee, period, timesheet, warnings);

    var daysPayable = 0.0;
    var regularHours = 0.0;
    var overtimeHours = 0.0;
    var basicSalary = 0.0;

    if (employee.payBasis == PayBasis.monthly) {
      if (checkedTimesheet == null) {
        daysPayable = workingDays.toDouble();
        regularHours = _round2(workingDays * settings.standardHoursPerDay);
        basicSalary = _round2(monthlyBasic);
      } else {
        regularHours = _round2(checkedTimesheet.regularHours);
        overtimeHours = _round2(checkedTimesheet.overtimeHours);

        for (final day in checkedTimesheet.days) {
          switch (day.type) {
            case TimesheetDayType.worked:
              // A full day counts as 1.0; a partial day counts by its hours.
              daysPayable += math.min(
                day.regularHours / settings.standardHoursPerDay,
                1.0,
              );
              break;
            case TimesheetDayType.paidLeave:
              daysPayable += 1.0;
              break;
            case TimesheetDayType.unpaidLeave:
              break;
          }
        }
        daysPayable = _round2(daysPayable);
        basicSalary = _round2(monthlyBasic * daysPayable / workingDays);
      }
    } else {
      if (checkedTimesheet == null) {
        // Hourly staff are only paid for recorded hours.
        daysPayable = 0;
        regularHours = 0;
        overtimeHours = 0;
        basicSalary = 0;
      } else {
        regularHours = _round2(checkedTimesheet.regularHours);
        overtimeHours = _round2(checkedTimesheet.overtimeHours);

        final paidLeaveDays = checkedTimesheet.paidLeaveDays;
        final paidLeaveHours = paidLeaveDays * settings.standardHoursPerDay;
        final paidHours = regularHours + paidLeaveHours;

        daysPayable = _round2(
          regularHours / settings.standardHoursPerDay + paidLeaveDays,
        );
        basicSalary = _round2(paidHours * hourly);
      }
    }

    final overtimePay = _round2(
      overtimeHours * hourly * settings.overtimeMultiplier,
    );
    final grossPay = _round2(basicSalary + overtimePay);
    final deductionLines = _applyDeductions(grossPay, deductions, warnings);
    final totalDeductions = _round2(
      deductionLines.fold(0.0, (total, line) => total + line.amount),
    );
    final netPay = _round2(grossPay - totalDeductions);

    return PayrollResult(
      employee: employee,
      period: period,
      gradeCode: grade.code,
      gradeName: grade.name,
      step: employee.step,
      monthlyBasic: _round2(monthlyBasic),
      dailyRate: daily,
      hourlyRate: hourly,
      workingDays: workingDays,
      daysPayable: daysPayable,
      regularHours: regularHours,
      overtimeHours: overtimeHours,
      basicSalary: basicSalary,
      overtimePay: overtimePay,
      grossPay: grossPay,
      deductions: List.unmodifiable(deductionLines),
      totalDeductions: totalDeductions,
      netPay: netPay,
      warnings: List.unmodifiable(warnings),
    );
  }

  /// Calculates every employee in [employees] and totals the run.
  ///
  /// [timesheets] is keyed by employee id. A missing timesheet is handled by
  /// the same rules as [calculate]. Duplicate employee ids are rejected.
  PayrollRun calculatePayroll({
    required List<Employee> employees,
    required PayrollPeriod period,
    Map<String, Timesheet>? timesheets,
    List<DeductionRule> deductions = const [],
  }) {
    final seenIds = <String>{};
    for (final employee in employees) {
      if (!seenIds.add(employee.id)) {
        throw PayrollException('Duplicate employee id: ${employee.id}');
      }
    }

    if (timesheets != null) {
      for (final employeeId in timesheets.keys) {
        if (!seenIds.contains(employeeId)) {
          throw PayrollException(
            'Timesheet supplied for unknown employee: $employeeId',
          );
        }
      }
    }

    final results = [
      for (final employee in employees)
        calculate(
          employee,
          period,
          timesheet: timesheets?[employee.id],
          deductions: deductions,
        ),
    ];

    return PayrollRun(period: period, results: results);
  }

  SalaryGrade _gradeFor(String code) {
    final grade = _grades[code];
    if (grade == null) {
      throw PayrollException('Unknown salary grade: $code');
    }
    return grade;
  }

  void _validatePeriod(PayrollPeriod period) {
    if (period.workingDays == 0) {
      throw PayrollException(
        'Period "${period.name}" contains no working days',
      );
    }
  }

  Timesheet? _checkTimesheet(
    Employee employee,
    PayrollPeriod period,
    Timesheet? timesheet,
    List<String> warnings,
  ) {
    if (timesheet == null) {
      if (settings.requireApprovedTimesheet) {
        throw PayrollException(
          'An approved timesheet is required for ${employee.id}',
        );
      }
      warnings.add(
        employee.payBasis == PayBasis.monthly
            ? 'No timesheet supplied; full monthly basic salary applied.'
            : 'No timesheet supplied; hourly employee paid for zero hours.',
      );
      return null;
    }

    if (timesheet.employeeId != employee.id) {
      throw PayrollException(
        'Timesheet belongs to ${timesheet.employeeId}, not ${employee.id}',
      );
    }
    if (timesheet.periodStart != period.start ||
        timesheet.periodEnd != period.end) {
      throw PayrollException(
        'Timesheet period does not match the payroll period '
        '"${period.name}"',
      );
    }

    if (!timesheet.isApproved) {
      if (settings.requireApprovedTimesheet) {
        throw PayrollException(
          'Timesheet for ${employee.id} is ${timesheet.status.name}, '
          'not approved',
        );
      }
      warnings.add(
        'Timesheet for ${employee.id} is ${timesheet.status.name}; '
        'it was used anyway.',
      );
    }

    return timesheet;
  }

  /// Applies deductions in order, never letting net pay fall below zero.
  List<DeductionLine> _applyDeductions(
    double grossPay,
    List<DeductionRule> rules,
    List<String> warnings,
  ) {
    final lines = <DeductionLine>[];
    var totalDeductions = 0.0;

    for (final rule in rules) {
      final requested = rule.type == DeductionType.fixedAmount
          ? rule.value
          : grossPay * rule.value / 100;
      final remaining = _round2(grossPay - totalDeductions);

      if (remaining <= 0) {
        warnings.add(
          'Deduction "${rule.name}" was skipped because net pay is already zero.',
        );
        continue;
      }

      final applied = _round2(math.min(requested, remaining));
      if (applied <= 0) {
        continue;
      }
      if (requested > remaining + 0.0001) {
        warnings.add(
          'Deduction "${rule.name}" was limited to ${applied.toStringAsFixed(2)} '
          'to keep net pay at zero.',
        );
      }

      lines.add(DeductionLine(name: rule.name, amount: applied));
      totalDeductions = _round2(totalDeductions + applied);
    }

    return lines;
  }
}

double _round2(double value) => (value * 100).roundToDouble() / 100;
