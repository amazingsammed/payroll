/// The date range being paid.
///
/// Working days are Monday to Friday. Public holidays are intentionally not
/// modelled in this mini system; a real payroll would treat them as paid days
/// from a holiday calendar.
class PayrollPeriod {
  PayrollPeriod({
    required this.name,
    required DateTime start,
    required DateTime end,
  })  : start = DateTime(start.year, start.month, start.day),
        end = DateTime(end.year, end.month, end.day) {
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Period name must not be empty');
    }
    if (this.end.isBefore(this.start)) {
      throw ArgumentError('Period end cannot be before its start');
    }
  }

  /// Label shown on payslips, for example `December 2026`.
  final String name;

  /// First day of the period (date only).
  final DateTime start;

  /// Last day of the period (date only).
  final DateTime end;

  /// Number of calendar days, inclusive.
  int get calendarDays => end.difference(start).inDays + 1;

  /// Number of Monday-Friday days, inclusive.
  int get workingDays {
    var count = 0;
    for (var day = start;
        !day.isAfter(end);
        day = day.add(const Duration(days: 1))) {
      if (_isWorkingDay(day)) {
        count++;
      }
    }
    return count;
  }

  /// Working dates in the period, useful for building demo timesheets.
  List<DateTime> get workingDates {
    final dates = <DateTime>[];
    for (var day = start;
        !day.isAfter(end);
        day = day.add(const Duration(days: 1))) {
      if (_isWorkingDay(day)) {
        dates.add(day);
      }
    }
    return dates;
  }

  bool contains(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return !day.isBefore(start) && !day.isAfter(end);
  }

  static bool _isWorkingDay(DateTime date) =>
      date.weekday >= DateTime.monday && date.weekday <= DateTime.friday;

  @override
  String toString() => '$name (${_formatDate(start)} to ${_formatDate(end)})';
}

String _formatDate(DateTime date) => '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
