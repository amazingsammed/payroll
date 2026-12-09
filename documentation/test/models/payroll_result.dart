import 'employee.dart';
import 'payroll_period.dart';

/// One applied deduction on a payslip.
class DeductionLine {
  const DeductionLine({required this.name, required this.amount});

  final String name;
  final double amount;

  Map<String, Object?> toJson() => {
        'name': name,
        'amount': amount,
      };
}

/// The calculated pay for one employee for one period.
///
/// All monetary values are rounded to two decimals by [PayrollEngine].
class PayrollResult {
  const PayrollResult({
    required this.employee,
    required this.period,
    required this.gradeCode,
    required this.gradeName,
    required this.step,
    required this.monthlyBasic,
    required this.dailyRate,
    required this.hourlyRate,
    required this.workingDays,
    required this.daysPayable,
    required this.regularHours,
    required this.overtimeHours,
    required this.basicSalary,
    required this.overtimePay,
    required this.grossPay,
    required this.deductions,
    required this.totalDeductions,
    required this.netPay,
    this.warnings = const [],
  });

  final Employee employee;
  final PayrollPeriod period;
  final String gradeCode;
  final String gradeName;
  final int step;

  /// Full monthly basic resolved from the grade and step.
  final double monthlyBasic;

  /// Monthly basic divided by the period's working days.
  final double dailyRate;

  /// Daily rate divided by standard hours per day.
  final double hourlyRate;

  final int workingDays;

  /// Day-equivalents paid. A half day of attendance contributes 0.5.
  final double daysPayable;

  final double regularHours;
  final double overtimeHours;

  /// Basic salary after timesheet proration (or hours x rate for hourly staff).
  final double basicSalary;

  final double overtimePay;
  final double grossPay;
  final List<DeductionLine> deductions;
  final double totalDeductions;
  final double netPay;
  final List<String> warnings;

  Map<String, Object?> toJson() => {
        'employee_id': employee.id,
        'employee_name': employee.fullName,
        'grade_code': gradeCode,
        'grade_name': gradeName,
        'step': step,
        'pay_basis': employee.payBasis.name,
        'monthly_basic': monthlyBasic,
        'daily_rate': dailyRate,
        'hourly_rate': hourlyRate,
        'working_days': workingDays,
        'days_payable': daysPayable,
        'regular_hours': regularHours,
        'overtime_hours': overtimeHours,
        'basic_salary': basicSalary,
        'overtime_pay': overtimePay,
        'gross_pay': grossPay,
        'deductions': deductions.map((line) => line.toJson()).toList(),
        'total_deductions': totalDeductions,
        'net_pay': netPay,
        'warnings': warnings,
      };
}

/// The result of running payroll for a group of employees.
class PayrollRun {
  PayrollRun({required this.period, required Iterable<PayrollResult> results})
      : results = List.unmodifiable(results);

  final PayrollPeriod period;
  final List<PayrollResult> results;

  double get totalBasicSalary => _sum((result) => result.basicSalary);
  double get totalOvertimePay => _sum((result) => result.overtimePay);
  double get totalGrossPay => _sum((result) => result.grossPay);
  double get totalDeductions => _sum((result) => result.totalDeductions);
  double get totalNetPay => _sum((result) => result.netPay);

  PayrollResult resultFor(String employeeId) {
    for (final result in results) {
      if (result.employee.id == employeeId) {
        return result;
      }
    }
    throw ArgumentError.value(
        employeeId, 'employeeId', 'Employee is not part of this run');
  }

  double _sum(double Function(PayrollResult result) selector) {
    final total = results.fold(0.0, (sum, result) => sum + selector(result));
    return (total * 100).roundToDouble() / 100;
  }

  Map<String, Object?> toJson() => {
        'period': {
          'name': period.name,
          'start': period.start.toIso8601String().substring(0, 10),
          'end': period.end.toIso8601String().substring(0, 10),
          'working_days': period.workingDays,
        },
        'results': results.map((result) => result.toJson()).toList(),
        'totals': {
          'basic_salary': totalBasicSalary,
          'overtime_pay': totalOvertimePay,
          'gross_pay': totalGrossPay,
          'deductions': totalDeductions,
          'net_pay': totalNetPay,
        },
      };
}
