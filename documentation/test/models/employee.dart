/// How an employee's basic salary is calculated.
enum PayBasis {
  /// Paid a monthly basic salary, prorated by an approved timesheet.
  monthly,

  /// Paid for regular hours worked at the hourly rate.
  hourly,
}

/// An employee paid according to a salary grade, step, and timesheet.
class Employee {
  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gradeCode,
    required this.step,
    this.payBasis = PayBasis.monthly,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Employee id must not be empty');
    }
    if (firstName.trim().isEmpty || lastName.trim().isEmpty) {
      throw ArgumentError('Employee first and last name must not be empty');
    }
    if (gradeCode.trim().isEmpty) {
      throw ArgumentError.value(
        gradeCode,
        'gradeCode',
        'Employee must belong to a salary grade',
      );
    }
    if (step < 1) {
      throw ArgumentError.value(step, 'step', 'Step must be at least 1');
    }
  }

  final String id;
  final String firstName;
  final String lastName;

  /// Code of the salary grade that applies to this employee.
  final String gradeCode;

  /// Step within the salary grade (1-based).
  final int step;

  final PayBasis payBasis;

  String get fullName => '$firstName $lastName'.trim();

  @override
  String toString() =>
      '$fullName ($id) - $gradeCode step $step (${payBasis.name})';
}
