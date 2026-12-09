/// The kind of attendance recorded for one day.
enum TimesheetDayType {
  /// A normal day on which the employee worked.
  worked,

  /// Approved paid leave. Counts as a paid day but not as regular hours.
  paidLeave,

  /// Unpaid leave or absence. Not paid.
  unpaidLeave,
}

/// Approval state of an employee's timesheet.
enum TimesheetStatus {
  draft,
  submitted,
  approved,
  rejected,
}

/// One day on an employee's timesheet.
class TimesheetDay {
  TimesheetDay({
    required DateTime date,
    this.regularHours = 0,
    this.overtimeHours = 0,
    this.type = TimesheetDayType.worked,
  }) : date = DateTime(date.year, date.month, date.day) {
    if (regularHours < 0) {
      throw ArgumentError.value(
        regularHours,
        'regularHours',
        'Regular hours must not be negative',
      );
    }
    if (overtimeHours < 0) {
      throw ArgumentError.value(
        overtimeHours,
        'overtimeHours',
        'Overtime hours must not be negative',
      );
    }
    if (type != TimesheetDayType.worked &&
        (regularHours > 0 || overtimeHours > 0)) {
      throw ArgumentError(
        'A ${type.name} day cannot have worked hours',
      );
    }
    if (regularHours + overtimeHours > 24) {
      throw ArgumentError('A single day cannot contain more than 24 hours');
    }
  }

  /// The day, normalised to date only.
  final DateTime date;

  final double regularHours;
  final double overtimeHours;
  final TimesheetDayType type;

  double get totalHours => regularHours + overtimeHours;

  bool get isPaidLeave => type == TimesheetDayType.paidLeave;

  bool get isUnpaidLeave => type == TimesheetDayType.unpaidLeave;

  @override
  String toString() => '${_dateKey(date)}: ${type.name}, '
      '${regularHours}h regular, ${overtimeHours}h overtime';
}

/// The attendance submitted for one employee for one pay period.
class Timesheet {
  Timesheet({
    required this.employeeId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required List<TimesheetDay> days,
    this.status = TimesheetStatus.draft,
  })  : periodStart =
            DateTime(periodStart.year, periodStart.month, periodStart.day),
        periodEnd = DateTime(periodEnd.year, periodEnd.month, periodEnd.day),
        days = List.unmodifiable(
          [...days]..sort((a, b) => a.date.compareTo(b.date)),
        ) {
    if (employeeId.trim().isEmpty) {
      throw ArgumentError.value(
        employeeId,
        'employeeId',
        'Timesheet must belong to an employee',
      );
    }
    if (this.periodStart.isAfter(this.periodEnd)) {
      throw ArgumentError(
          'Timesheet period start must be on or before its end');
    }

    final seenDates = <String>{};
    for (final day in this.days) {
      if (day.date.isBefore(this.periodStart) ||
          day.date.isAfter(this.periodEnd)) {
        throw ArgumentError(
          'Timesheet day ${_dateKey(day.date)} is outside the period '
          '${_dateKey(this.periodStart)} to ${_dateKey(this.periodEnd)}',
        );
      }
      if (!seenDates.add(_dateKey(day.date))) {
        throw ArgumentError(
          'Timesheet contains more than one entry for ${_dateKey(day.date)}',
        );
      }
    }
  }

  final String employeeId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final List<TimesheetDay> days;
  final TimesheetStatus status;

  bool get isApproved => status == TimesheetStatus.approved;

  /// Returns a copy of this timesheet marked as approved.
  Timesheet approve() => Timesheet(
        employeeId: employeeId,
        periodStart: periodStart,
        periodEnd: periodEnd,
        days: days,
        status: TimesheetStatus.approved,
      );

  double get regularHours =>
      days.fold(0.0, (total, day) => total + day.regularHours);

  double get overtimeHours =>
      days.fold(0.0, (total, day) => total + day.overtimeHours);

  int get paidLeaveDays => days.where((day) => day.isPaidLeave).length;

  @override
  String toString() => 'Timesheet for $employeeId '
      '(${_dateKey(periodStart)} to ${_dateKey(periodEnd)}): '
      '${days.length} days, ${status.name}';
}

String _dateKey(DateTime date) => '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
