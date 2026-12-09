/// One step on a salary grade, with its full monthly basic salary.
class SalaryStep {
  const SalaryStep({required this.number, required this.monthlyBasic});

  /// Step number, normally starting at 1.
  final int number;

  /// Full monthly basic salary for this step.
  final double monthlyBasic;

  @override
  String toString() => 'Step $number: $monthlyBasic';
}

/// A salary grade made up of numbered steps.
///
/// An employee's monthly basic salary is resolved with [basicForStep].
class SalaryGrade {
  SalaryGrade({
    required this.code,
    required this.name,
    required List<SalaryStep> steps,
  }) : steps = List.unmodifiable(steps) {
    if (code.trim().isEmpty) {
      throw ArgumentError.value(code, 'code', 'Grade code must not be empty');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Grade name must not be empty');
    }
    if (this.steps.isEmpty) {
      throw ArgumentError.value(
          steps, 'steps', 'A grade needs at least one step');
    }

    final seenNumbers = <int>{};
    for (final step in this.steps) {
      if (step.number < 1) {
        throw ArgumentError.value(
          step.number,
          'steps',
          'Step numbers must be at least 1',
        );
      }
      if (!seenNumbers.add(step.number)) {
        throw ArgumentError(
            'Duplicate step number ${step.number} in grade $code');
      }
      if (step.monthlyBasic <= 0) {
        throw ArgumentError.value(
          step.monthlyBasic,
          'steps',
          'Step ${step.number} must have a positive monthly basic salary',
        );
      }
    }
  }

  final String code;
  final String name;
  final List<SalaryStep> steps;

  /// Full monthly basic salary for [stepNumber].
  ///
  /// Throws a [RangeError] when the grade has no such step.
  double basicForStep(int stepNumber) {
    for (final step in steps) {
      if (step.number == stepNumber) {
        return step.monthlyBasic;
      }
    }
    throw RangeError('Grade $code has no step $stepNumber');
  }

  double get minimumBasic => steps
      .map((step) => step.monthlyBasic)
      .reduce((lowest, salary) => salary < lowest ? salary : lowest);

  double get maximumBasic => steps
      .map((step) => step.monthlyBasic)
      .reduce((highest, salary) => salary > highest ? salary : highest);

  @override
  String toString() => '$code - $name (${steps.length} steps)';
}
