import 'timesheet.dart';

/// The kind of entry recorded on a raw timesheet row.
enum TimesheetRecordType {
  worked,
  paidLeave,
  unpaidLeave,
}

/// One raw timesheet record, before conversion to the standard [Timesheet].
///
/// Worked records contain entry and exit times. Leave records contain a type
/// and no times.
class TimesheetRecord {
  TimesheetRecord({
    required this.employeeId,
    required DateTime date,
    this.entryTime,
    this.exitTime,
    this.breakMinutes = 0,
    this.type = TimesheetRecordType.worked,
    this.status = TimesheetStatus.approved,
  }) : date = DateTime(date.year, date.month, date.day) {
    if (employeeId.trim().isEmpty) {
      throw ArgumentError.value(
        employeeId,
        'employeeId',
        'Employee id must not be empty',
      );
    }
    if (breakMinutes < 0) {
      throw ArgumentError.value(
        breakMinutes,
        'breakMinutes',
        'Break minutes must not be negative',
      );
    }
    if (type == TimesheetRecordType.worked) {
      if (entryTime == null || exitTime == null) {
        throw ArgumentError(
          'A worked record needs both entryTime and exitTime',
        );
      }
    } else if (entryTime != null || exitTime != null) {
      throw ArgumentError(
        'A ${type.name} record cannot have entry or exit times',
      );
    }
  }

  final String employeeId;

  /// The worked day, normalised to date only.
  final DateTime date;

  /// Entry time such as `08:00`.
  final String? entryTime;

  /// Exit time such as `17:00`.
  final String? exitTime;

  /// Unpaid break in minutes.
  final int breakMinutes;

  final TimesheetRecordType type;
  final TimesheetStatus status;

  /// Converts this model to the flexible record shape accepted by
  /// `UniversalTimesheet.fromRows`.
  Map<String, dynamic> toMap() => {
        'employeeId': employeeId,
        'date': _dateKey(date),
        'type': _typeValue,
        'status': status.name,
        if (type == TimesheetRecordType.worked) ...{
          'entryTime': entryTime,
          'exitTime': exitTime,
          'breakMinutes': breakMinutes,
        },
      };

  String get _typeValue => switch (type) {
        TimesheetRecordType.worked => 'worked',
        TimesheetRecordType.paidLeave => 'paid_leave',
        TimesheetRecordType.unpaidLeave => 'unpaid_leave',
      };

  @override
  String toString() => '$employeeId ${_dateKey(date)}: $_typeValue';
}

String _dateKey(DateTime date) => '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
