/// How a deduction amount is produced.
enum DeductionType {
  /// A fixed amount per payroll period.
  fixedAmount,

  /// A percentage of gross pay.
  percentageOfGross,
}

/// An optional deduction applied after gross pay is calculated.
///
/// This mini system keeps deductions deliberately simple. The production engine
/// in `PAYROLL_CALCULATION_RULES.md` supports priorities, statutory ordering,
/// loan balances and net-pay protection.
class DeductionRule {
  DeductionRule({
    required this.name,
    required this.type,
    required this.value,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError.value(
          name, 'name', 'Deduction name must not be empty');
    }
    if (value < 0) {
      throw ArgumentError.value(
          value, 'value', 'Deduction value cannot be negative');
    }
    if (type == DeductionType.percentageOfGross && value > 100) {
      throw ArgumentError.value(
          value, 'value', 'A deduction cannot exceed 100% of gross');
    }
  }

  final String name;
  final DeductionType type;
  final double value;

  @override
  String toString() => switch (type) {
        DeductionType.fixedAmount => '$name: fixed $value',
        DeductionType.percentageOfGross => '$name: $value% of gross',
      };
}
