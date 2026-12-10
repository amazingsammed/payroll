import 'data/deductions_data.dart';
import 'data/employees_data.dart';
import 'data/payroll_period_data.dart';
import 'data/salary_grades_data.dart';
import 'data/timesheets_data.dart';
import 'models/payroll_result.dart';
import 'models/universal_timesheet.dart';
import 'payroll_engine.dart';

void main() {
  final period = buildPayrollPeriod();
  final engine = PayrollEngine(grades: buildSalaryGrades());

  final conversion = UniversalTimesheet.fromRecords(
    timesheetRecords,
  ).toStandardTimesheets(period: period);

  for (final warning in conversion.warnings) {
    print('Timesheet warning: $warning');
  }

  print(conversion.timesheets);

  final run = engine.calculatePayroll(
    employees: buildEmployees(),
    period: period,
    timesheets: conversion.timesheets,
    // deductions: buildDeductions(),
    deductions: [],
  );

  _printRun(run);
}

void _printRun(PayrollRun run) {
  final period = run.period;
  print('PAYROLL RUN: ${period.name}');
  print(
    'Period ${_dateKey(period.start)} to ${_dateKey(period.end)} '
    '(${period.workingDays} working days)',
  );
  print('');

  for (final result in run.results) {
    final employee = result.employee;
    print('${employee.fullName} (${employee.id}) - '
        '${result.gradeCode} ${result.gradeName}, step ${result.step} '
        '[${employee.payBasis.name}]');
    print('  Monthly basic : GHS ${_money(result.monthlyBasic)}');
    print('  Daily rate    : GHS ${_money(result.dailyRate)}');
    print('  Hourly rate   : GHS ${_money(result.hourlyRate)}');
    print(
      '  Days payable  : ${result.daysPayable.toStringAsFixed(2)} '
      'of ${result.workingDays} '
      '(${result.regularHours.toStringAsFixed(2)} regular hours, '
      '${result.overtimeHours.toStringAsFixed(2)} overtime hours)',
    );
    print(
      '  Gross pay     : GHS ${_money(result.basicSalary)} basic + '
      'GHS ${_money(result.overtimePay)} overtime '
      '= GHS ${_money(result.grossPay)}',
    );

    final deductionText = result.deductions.isEmpty
        ? 'none'
        : result.deductions
            .map((line) => '${line.name} GHS ${_money(line.amount)}')
            .join(', ');
    print(
      '  Deductions    : $deductionText '
      '(total GHS ${_money(result.totalDeductions)})',
    );
    print('  NET PAY       : GHS ${_money(result.netPay)}');

    for (final warning in result.warnings) {
      print('  Warning       : $warning');
    }
    print('');
  }

  print('TOTALS');
  print('  Basic salary  : GHS ${_money(run.totalBasicSalary)}');
  print('  Overtime pay  : GHS ${_money(run.totalOvertimePay)}');
  print('  Gross pay     : GHS ${_money(run.totalGrossPay)}');
  print('  Deductions    : GHS ${_money(run.totalDeductions)}');
  print('  Net pay       : GHS ${_money(run.totalNetPay)}');
}

String _money(double value) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final whole = parts[0];
  final grouped = StringBuffer();

  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) {
      grouped.write(',');
    }
    grouped.write(whole[i]);
  }

  return '${value < 0 ? '-' : ''}$grouped.${parts[1]}';
}

String _dateKey(DateTime date) => '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
