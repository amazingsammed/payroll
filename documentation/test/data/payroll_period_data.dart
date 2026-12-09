import '../models/payroll_period.dart';

/// The pay period used by the demo payroll run.
PayrollPeriod buildPayrollPeriod() => PayrollPeriod(
      name: 'December 2026',
      start: DateTime(2026, 12, 1),
      end: DateTime(2026, 12, 31),
    );
