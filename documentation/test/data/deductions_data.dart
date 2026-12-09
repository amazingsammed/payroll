import '../models/deduction.dart';

/// Sample deductions applied to every employee in the demo run.
List<DeductionRule> buildDeductions() => [
      DeductionRule(
        name: 'Pension',
        type: DeductionType.percentageOfGross,
        value: 5,
      ),
      DeductionRule(
        name: 'Welfare',
        type: DeductionType.fixedAmount,
        value: 25,
      ),
    ];
