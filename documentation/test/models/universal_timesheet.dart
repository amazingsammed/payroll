import 'dart:convert';
import 'dart:math' as math;

import 'payroll_period.dart';
import 'timesheet.dart';
import 'timesheet_record.dart';

/// Options used when reading flexible timesheet input.
class UniversalTimesheetOptions {
  const UniversalTimesheetOptions({
    this.dayFirst = true,
    this.standardHoursPerDay = 8,
    this.dateParser,
    this.timeParser,
  });

  /// Whether `01/12/2026` means 1 December (true) or 12 January (false).
  final bool dayFirst;

  /// Hours in a normal working day, used to split total hours into
  /// regular and overtime hours.
  final double standardHoursPerDay;

  /// Optional custom parser for date values the built-in parser does not know.
  final DateTime Function(Object value)? dateParser;

  /// Optional custom parser for clock-in/clock-out values.
  final Duration? Function(Object value)? timeParser;
}

/// The imported data could not be converted to a standard timesheet.
class UniversalTimesheetException implements Exception {
  const UniversalTimesheetException(this.message, {this.rowNumber});

  final String message;
  final int? rowNumber;

  @override
  String toString() => rowNumber == null
      ? 'UniversalTimesheetException: $message'
      : 'UniversalTimesheetException (row $rowNumber): $message';
}

/// One normalised day from a universal timesheet.
class UniversalTimesheetRow {
  UniversalTimesheetRow({
    required this.employeeId,
    required DateTime date,
    this.regularHours = 0,
    this.overtimeHours = 0,
    this.dayType = TimesheetDayType.worked,
    this.status,
    Map<String, dynamic> source = const {},
  })  : date = DateTime(date.year, date.month, date.day),
        source = Map.unmodifiable(source) {
    if (employeeId.trim().isEmpty) {
      throw const UniversalTimesheetException('Employee id must not be empty');
    }
    if (regularHours < 0 || overtimeHours < 0) {
      throw UniversalTimesheetException(
        'Hours must not be negative for $employeeId',
      );
    }
    if (dayType != TimesheetDayType.worked &&
        (regularHours > 0 || overtimeHours > 0)) {
      throw UniversalTimesheetException(
        'A ${dayType.name} day cannot contain worked hours',
      );
    }
    if (regularHours + overtimeHours > 24) {
      throw UniversalTimesheetException(
        'More than 24 hours recorded for $employeeId on '
        '${_dateKey(date)}',
      );
    }
  }

  final String employeeId;
  final DateTime date;
  final double regularHours;
  final double overtimeHours;
  final TimesheetDayType dayType;
  final TimesheetStatus? status;

  /// The original record this row came from.
  final Map<String, dynamic> source;

  @override
  String toString() => '$employeeId ${_dateKey(date)}: '
      '${dayType.name}, ${regularHours}h regular, ${overtimeHours}h overtime';
}

/// The standard timesheets produced from imported data.
class TimesheetConversion {
  TimesheetConversion({
    required Map<String, Timesheet> timesheets,
    required List<String> warnings,
  })  : timesheets = Map.unmodifiable(timesheets),
        warnings = List.unmodifiable(warnings);

  /// One standard timesheet per employee id.
  final Map<String, Timesheet> timesheets;

  /// Non-fatal issues found while importing or converting the data.
  final List<String> warnings;
}

/// A flexible timesheet container.
///
/// It accepts data in different shapes:
/// - a JSON string, map, or list of records
/// - CSV text
/// - a list of Dart maps
/// - an object with `entries`, `rows`, `days`, `records` or `data`
/// - a date-to-hours map, for example `{"2026-12-01": 8}`
///
/// [toStandardTimesheets] converts the imported rows into the standard
/// [Timesheet] model used by `PayrollEngine`.
class UniversalTimesheet {
  UniversalTimesheet({
    required List<UniversalTimesheetRow> rows,
    Map<String, dynamic> metadata = const {},
    List<String> warnings = const [],
    this.options = const UniversalTimesheetOptions(),
  })  : rows = List.unmodifiable(rows),
        metadata = Map.unmodifiable(metadata),
        warnings = List.unmodifiable(warnings) {
    if (options.standardHoursPerDay <= 0) {
      throw ArgumentError.value(
        options.standardHoursPerDay,
        'standardHoursPerDay',
        'Must be greater than zero',
      );
    }
  }

  final List<UniversalTimesheetRow> rows;
  final Map<String, dynamic> metadata;
  final List<String> warnings;
  final UniversalTimesheetOptions options;

  /// Imports a list of records, each with employee, date and optional hours.
  factory UniversalTimesheet.fromRows(
    Iterable<Map<String, dynamic>> records, {
    UniversalTimesheetOptions options = const UniversalTimesheetOptions(),
    String? employeeId,
    DateTime? periodStart,
    DateTime? periodEnd,
    TimesheetStatus? status,
  }) {
    final parser = _UniversalTimesheetParser(options);
    final rows = parser.parseRows(records, fallbackEmployeeId: employeeId);
    final metadata = <String, dynamic>{
      if (employeeId != null) 'employeeId': employeeId,
      if (periodStart != null) 'periodStart': _dateOnly(periodStart),
      if (periodEnd != null) 'periodEnd': _dateOnly(periodEnd),
      if (status != null) 'status': status,
    };

    return UniversalTimesheet(
      rows: rows,
      metadata: metadata,
      warnings: parser.warnings,
      options: options,
    );
  }

  /// Imports a list of [TimesheetRecord] models.
  factory UniversalTimesheet.fromRecords(
    Iterable<TimesheetRecord> records, {
    UniversalTimesheetOptions options = const UniversalTimesheetOptions(),
    String? employeeId,
    DateTime? periodStart,
    DateTime? periodEnd,
    TimesheetStatus? status,
  }) =>
      UniversalTimesheet.fromRows(
        records.map((record) => record.toMap()),
        options: options,
        employeeId: employeeId,
        periodStart: periodStart,
        periodEnd: periodEnd,
        status: status,
      );

  /// Imports JSON from a string or decoded JSON value.
  ///
  /// The JSON may be one record, a list of records, or an object containing
  /// the records under `entries`, `rows`, `days`, `records`, `lines`,
  /// `details`, `timesheets` or `data`.
  factory UniversalTimesheet.fromJson(
    Object? data, {
    UniversalTimesheetOptions options = const UniversalTimesheetOptions(),
  }) {
    final parser = _UniversalTimesheetParser(options);
    final decoded = data is String ? jsonDecode(data) : data;
    final metadata = <String, dynamic>{};
    final records = <Map<String, dynamic>>[];

    void addRecord(Object? value) {
      if (value is! Map) {
        throw const UniversalTimesheetException(
          'Each timesheet entry must be a JSON object',
        );
      }

      final record = _stringMap(value);
      final canonical = _canonicalize(record);
      final nestedEntries = _firstCanonical(canonical, _entryContainerKeys);
      if (nestedEntries is List) {
        final nestedEmployeeId = _readString(
          _firstCanonical(canonical, _employeeIdKeys),
        );
        final nestedStatus = _tryParseStatus(
          _firstCanonical(canonical, _approvalKeys),
        );

        for (final item in nestedEntries) {
          if (item is! Map) {
            throw const UniversalTimesheetException(
              'Each timesheet entry must be a JSON object',
            );
          }
          final nested = _stringMap(item);
          if (nestedEmployeeId != null) {
            nested.putIfAbsent('employeeId', () => nestedEmployeeId);
          }
          if (nestedStatus != null) {
            nested.putIfAbsent('status', () => nestedStatus);
          }
          records.add(nested);
        }
        return;
      }

      records.add(record);
    }

    void addDateMap(Map<String, dynamic> dateMap, String? fallbackEmployeeId) {
      for (final entry in dateMap.entries) {
        if (!_looksLikeDateKey(entry.key, options)) {
          continue;
        }

        final value = entry.value;
        if (value is Map) {
          final record = _stringMap(value);
          record.putIfAbsent('date', () => entry.key);
          if (fallbackEmployeeId != null) {
            record.putIfAbsent('employeeId', () => fallbackEmployeeId);
          }
          records.add(record);
        } else {
          records.add({
            'date': entry.key,
            'totalHours': value,
            if (fallbackEmployeeId != null) 'employeeId': fallbackEmployeeId,
          });
        }
      }
    }

    if (decoded is List) {
      for (final item in decoded) {
        addRecord(item);
      }
    } else if (decoded is Map) {
      final map = _stringMap(decoded);
      final canonical = _canonicalize(map);
      final employeeId = _readString(
        _firstCanonical(canonical, _employeeIdKeys),
      );
      if (employeeId != null) {
        metadata['employeeId'] = employeeId;
      }

      final status = _tryParseStatus(
        _firstCanonical(canonical, _approvalKeys),
      );
      if (status != null) {
        metadata['status'] = status;
      }
      _readPeriodMetadata(canonical, metadata, parser);

      final entries = _firstCanonical(canonical, _entryContainerKeys);
      if (entries != null) {
        if (entries is List) {
          for (final item in entries) {
            addRecord(item);
          }
        } else if (entries is Map) {
          final entryMap = _stringMap(entries);
          final entryCanonical = _canonicalize(entryMap);
          if (_firstCanonical(entryCanonical, _dateKeys) != null) {
            final record = <String, dynamic>{...entryMap};
            if (employeeId != null) {
              record.putIfAbsent('employeeId', () => employeeId);
            }
            records.add(record);
          } else if (_looksLikeDateKeys(entryMap.keys, options)) {
            addDateMap(entryMap, employeeId);
          } else if (entryMap.values.every((value) => value is List)) {
            for (final employeeEntry in entryMap.entries) {
              final employeeKey = employeeEntry.key;
              for (final item in employeeEntry.value as List) {
                if (item is! Map) {
                  throw UniversalTimesheetException(
                    'Entries for $employeeKey must be JSON objects',
                  );
                }
                final record = _stringMap(item);
                record.putIfAbsent('employeeId', () => employeeKey);
                records.add(record);
              }
            }
          } else {
            for (final employeeEntry in entryMap.entries) {
              final employeeKey = employeeEntry.key;
              final value = employeeEntry.value;
              if (value is List) {
                for (final item in value) {
                  if (item is! Map) {
                    throw UniversalTimesheetException(
                      'Entries for $employeeKey must be JSON objects',
                    );
                  }
                  final record = _stringMap(item);
                  record.putIfAbsent('employeeId', () => employeeKey);
                  records.add(record);
                }
              } else if (value is Map) {
                final nested = _stringMap(value);
                final nestedEntries = _firstCanonical(
                  _canonicalize(nested),
                  _entryContainerKeys,
                );
                if (nestedEntries is List) {
                  for (final item in nestedEntries) {
                    if (item is! Map) {
                      throw UniversalTimesheetException(
                        'Entries for $employeeKey must be JSON objects',
                      );
                    }
                    final record = _stringMap(item);
                    record.putIfAbsent('employeeId', () => employeeKey);
                    records.add(record);
                  }
                } else {
                  addDateMap(nested, employeeKey);
                }
              }
            }
          }
        } else {
          throw const UniversalTimesheetException(
            'The timesheet entries must be a list or an object',
          );
        }
      } else if (map.isNotEmpty &&
          map.values.every((value) => value is List) &&
          !_looksLikeDateKeys(map.keys, options)) {
        for (final employeeEntry in map.entries) {
          final employeeKey = employeeEntry.key;
          for (final item in employeeEntry.value as List) {
            if (item is! Map) {
              throw UniversalTimesheetException(
                'Entries for $employeeKey must be JSON objects',
              );
            }
            final record = _stringMap(item);
            record.putIfAbsent('employeeId', () => employeeKey);
            records.add(record);
          }
        }
      } else {
        final dateMap = <String, dynamic>{
          for (final entry in map.entries)
            if (_looksLikeDateKey(entry.key, options)) entry.key: entry.value,
        };
        if (employeeId != null && dateMap.isNotEmpty) {
          addDateMap(dateMap, employeeId);
        } else {
          records.add(map);
        }
      }
    } else if (decoded != null) {
      throw const UniversalTimesheetException(
        'Timesheet JSON must be an object or a list',
      );
    }

    final rows = parser.parseRows(
      records,
      fallbackEmployeeId: metadata['employeeId'] as String?,
    );
    return UniversalTimesheet(
      rows: rows,
      metadata: metadata,
      warnings: parser.warnings,
      options: options,
    );
  }

  /// Imports CSV text. The first row must contain column headers.
  factory UniversalTimesheet.fromCsv(
    String csv, {
    UniversalTimesheetOptions options = const UniversalTimesheetOptions(),
    String? employeeId,
    DateTime? periodStart,
    DateTime? periodEnd,
    TimesheetStatus? status,
    String? delimiter,
  }) {
    final resolvedDelimiter = delimiter ?? _detectDelimiter(csv);
    final table = _parseDelimited(csv, resolvedDelimiter);
    if (table.isEmpty) {
      return UniversalTimesheet.fromRows(
        const [],
        options: options,
        employeeId: employeeId,
        periodStart: periodStart,
        periodEnd: periodEnd,
        status: status,
      );
    }

    final headers = table.first
        .map((header) => header.replaceFirst('\uFEFF', '').trim())
        .toList();
    final records = <Map<String, dynamic>>[];
    for (var rowIndex = 1; rowIndex < table.length; rowIndex++) {
      final cells = table[rowIndex];
      final record = <String, dynamic>{};
      for (var column = 0; column < headers.length; column++) {
        final header = headers[column];
        if (header.isEmpty) {
          continue;
        }
        record[header] = column < cells.length ? cells[column] : '';
      }
      records.add(record);
    }

    return UniversalTimesheet.fromRows(
      records,
      options: options,
      employeeId: employeeId,
      periodStart: periodStart,
      periodEnd: periodEnd,
      status: status,
    );
  }

  /// Converts the imported rows into standard [Timesheet] objects.
  ///
  /// One timesheet is produced per employee. The period is taken from the
  /// [period] argument, then from imported metadata, then inferred from the
  /// first and last dates in the data.
  TimesheetConversion toStandardTimesheets({
    PayrollPeriod? period,
    TimesheetStatus defaultStatus = TimesheetStatus.approved,
    bool ignoreOutsidePeriod = false,
  }) {
    final conversionWarnings = <String>[...warnings];
    final resolvedPeriod = _resolvePeriod(period);

    if (resolvedPeriod == null) {
      throw const UniversalTimesheetException(
        'Could not determine the pay period. Pass a PayrollPeriod or include '
        'periodStart and periodEnd in the imported data',
      );
    }

    final grouped = <String, List<UniversalTimesheetRow>>{};
    for (final row in rows) {
      if (!resolvedPeriod.contains(row.date)) {
        if (ignoreOutsidePeriod) {
          conversionWarnings.add(
            'Ignored ${_dateKey(row.date)} for ${row.employeeId}: '
            'outside ${resolvedPeriod.name}',
          );
          continue;
        }
        throw UniversalTimesheetException(
          '${_dateKey(row.date)} for ${row.employeeId} is outside '
          '${resolvedPeriod.name}',
        );
      }
      grouped.putIfAbsent(row.employeeId, () => []).add(row);
    }

    final timesheets = <String, Timesheet>{};
    for (final employeeEntry in grouped.entries) {
      final employeeId = employeeEntry.key;
      final rowsForEmployee = employeeEntry.value;
      final byDate = <String, _DayAccumulator>{};

      for (final row in rowsForEmployee) {
        byDate
            .putIfAbsent(_dateKey(row.date), () => _DayAccumulator(row.date))
            .add(row);
      }

      final rowStatuses = rowsForEmployee
          .map((row) => row.status)
          .whereType<TimesheetStatus>()
          .toSet();
      var status = metadata['status'] as TimesheetStatus?;
      if (status == null) {
        if (rowStatuses.length == 1) {
          status = rowStatuses.single;
        } else {
          status = defaultStatus;
          if (rowStatuses.length > 1) {
            conversionWarnings.add(
              'Employee $employeeId has mixed approval statuses; '
              'using ${defaultStatus.name}',
            );
          }
        }
      }

      final days = byDate.values
          .map((day) => day.toTimesheetDay(employeeId, conversionWarnings))
          .toList()
        ..sort((a, b) => a.date.compareTo(b.date));

      timesheets[employeeId] = Timesheet(
        employeeId: employeeId,
        periodStart: resolvedPeriod.start,
        periodEnd: resolvedPeriod.end,
        days: days,
        status: status,
      );
    }

    final metaEmployeeId = metadata['employeeId'];
    if (rows.isEmpty && metaEmployeeId is String && metaEmployeeId.isNotEmpty) {
      timesheets[metaEmployeeId] = Timesheet(
        employeeId: metaEmployeeId,
        periodStart: resolvedPeriod.start,
        periodEnd: resolvedPeriod.end,
        days: const <TimesheetDay>[],
        status: (metadata['status'] as TimesheetStatus?) ?? defaultStatus,
      );
    }

    return TimesheetConversion(
      timesheets: timesheets,
      warnings: conversionWarnings,
    );
  }

  /// Converts data for exactly one employee and returns the standard
  /// [Timesheet]. Throws when the data contains zero or multiple employees.
  Timesheet toStandardTimesheet({
    PayrollPeriod? period,
    TimesheetStatus defaultStatus = TimesheetStatus.approved,
    bool ignoreOutsidePeriod = false,
  }) {
    final conversion = toStandardTimesheets(
      period: period,
      defaultStatus: defaultStatus,
      ignoreOutsidePeriod: ignoreOutsidePeriod,
    );
    if (conversion.timesheets.length != 1) {
      throw UniversalTimesheetException(
        'Expected exactly one employee, found '
        '${conversion.timesheets.length}',
      );
    }
    return conversion.timesheets.values.single;
  }

  PayrollPeriod? _resolvePeriod(PayrollPeriod? period) {
    if (period != null) {
      return period;
    }

    final metaStart = metadata['periodStart'];
    final metaEnd = metadata['periodEnd'];
    if (metaStart is DateTime || metaEnd is DateTime) {
      final inferred = _inferPeriod();
      final start = metaStart is DateTime ? metaStart : inferred?.start;
      final end = metaEnd is DateTime ? metaEnd : inferred?.end;
      if (start != null && end != null) {
        return PayrollPeriod(
          name: 'Imported period',
          start: start,
          end: end,
        );
      }
    }

    return _inferPeriod();
  }

  PayrollPeriod? _inferPeriod() {
    if (rows.isEmpty) {
      return null;
    }

    var start = rows.first.date;
    var end = rows.first.date;
    for (final row in rows.skip(1)) {
      if (row.date.isBefore(start)) {
        start = row.date;
      }
      if (row.date.isAfter(end)) {
        end = row.date;
      }
    }
    return PayrollPeriod(name: 'Imported period', start: start, end: end);
  }
}

class _DayAccumulator {
  _DayAccumulator(this.date);

  final DateTime date;
  double regularHours = 0;
  double overtimeHours = 0;
  final Set<TimesheetDayType> leaveTypes = {};

  void add(UniversalTimesheetRow row) {
    if (row.dayType == TimesheetDayType.worked) {
      regularHours += row.regularHours;
      overtimeHours += row.overtimeHours;
    } else {
      leaveTypes.add(row.dayType);
    }
  }

  TimesheetDay toTimesheetDay(String employeeId, List<String> warnings) {
    if (leaveTypes.contains(TimesheetDayType.paidLeave)) {
      if (leaveTypes.length > 1) {
        warnings.add(
          'Employee $employeeId on ${_dateKey(date)} has both paid and '
          'unpaid leave; paid leave was used',
        );
      }
      if (regularHours > 0 || overtimeHours > 0) {
        warnings.add(
          'Employee $employeeId on ${_dateKey(date)} has paid leave and '
          'worked hours; paid leave was used and hours were ignored',
        );
      }
      return TimesheetDay(date: date, type: TimesheetDayType.paidLeave);
    }

    if (leaveTypes.contains(TimesheetDayType.unpaidLeave)) {
      if (regularHours > 0 || overtimeHours > 0) {
        warnings.add(
          'Employee $employeeId on ${_dateKey(date)} has unpaid leave and '
          'worked hours; only the worked hours were paid',
        );
      } else {
        return TimesheetDay(date: date, type: TimesheetDayType.unpaidLeave);
      }
    }

    if (regularHours + overtimeHours > 24) {
      throw UniversalTimesheetException(
        'Employee $employeeId has more than 24 hours on ${_dateKey(date)}',
      );
    }

    return TimesheetDay(
      date: date,
      regularHours: _round2(regularHours),
      overtimeHours: _round2(overtimeHours),
    );
  }
}

class _UniversalTimesheetParser {
  _UniversalTimesheetParser(this.options);

  final UniversalTimesheetOptions options;
  final warnings = <String>[];

  List<UniversalTimesheetRow> parseRows(
    Iterable<Map<String, dynamic>> records, {
    String? fallbackEmployeeId,
  }) {
    final parsed = <UniversalTimesheetRow>[];
    var rowNumber = 0;
    for (final record in records) {
      rowNumber++;
      parsed.add(
        _parseRow(
          record,
          rowNumber,
          fallbackEmployeeId: fallbackEmployeeId,
        ),
      );
    }
    return parsed;
  }

  UniversalTimesheetRow _parseRow(
    Map<String, dynamic> raw,
    int rowNumber, {
    String? fallbackEmployeeId,
  }) {
    final canonical = _canonicalize(raw);
    final employeeId =
        _readString(_firstCanonical(canonical, _employeeIdKeys)) ??
            fallbackEmployeeId;
    if (employeeId == null || employeeId.isEmpty) {
      throw UniversalTimesheetException(
        'Missing employee id',
        rowNumber: rowNumber,
      );
    }

    final rawDate = _firstCanonical(canonical, _dateKeys);
    if (rawDate == null) {
      throw UniversalTimesheetException(
        'Missing date for $employeeId',
        rowNumber: rowNumber,
      );
    }
    final date = parseDate(rawDate, rowNumber);

    var status = _tryParseStatus(
      _firstCanonical(canonical, _approvalKeys),
    );

    var dayType = TimesheetDayType.worked;
    final rawType = _firstCanonical(canonical, _dayTypeKeys);
    if (rawType != null) {
      dayType = _parseDayType(rawType, rowNumber);
    }

    final genericStatus = canonical['status'];
    if (genericStatus != null) {
      final parsedStatus = _tryParseStatus(genericStatus);
      if (parsedStatus != null) {
        status ??= parsedStatus;
      } else if (rawType == null) {
        dayType = _parseDayType(genericStatus, rowNumber);
      }
    }

    final rawRegularValue = _firstCanonical(canonical, _regularHourKeys);
    final rawOvertimeValue = _firstCanonical(canonical, _overtimeHourKeys);
    final explicitTotalValue = _firstCanonical(canonical, _totalHourKeys);
    final genericHoursValue = canonical['hours'];

    var rawRegular = _parseOptionalHours(
      rawRegularValue,
      'regular hours',
      rowNumber,
    );
    final rawOvertime = _parseOptionalHours(
      rawOvertimeValue,
      'overtime hours',
      rowNumber,
    );
    var totalHours = _parseOptionalHours(
      explicitTotalValue,
      'total hours',
      rowNumber,
    );
    final genericHours = _parseOptionalHours(
      genericHoursValue,
      'hours',
      rowNumber,
    );

    if (totalHours == null && genericHours != null) {
      if (rawRegular == null && rawOvertime != null) {
        // "hours" beside an overtime column normally means regular hours.
        rawRegular = genericHours;
      } else {
        // Otherwise "hours" is the total for the day and is split below.
        totalHours = genericHours;
      }
    }

    if (rawRegular == null && rawOvertime != null && totalHours != null) {
      // A total that includes overtime: the remainder is regular time.
      rawRegular = math.max(0.0, totalHours - rawOvertime);
    }

    final clockIn = parseTime(
      _firstCanonical(canonical, _clockInKeys),
      rowNumber,
      'clock-in',
    );
    final clockOut = parseTime(
      _firstCanonical(canonical, _clockOutKeys),
      rowNumber,
      'clock-out',
    );
    final breakHours = _parseBreakHours(canonical, rowNumber);

    final hasAnyHours = rawRegular != null ||
        rawOvertime != null ||
        totalHours != null ||
        clockIn != null ||
        clockOut != null ||
        breakHours > 0;

    if (dayType != TimesheetDayType.worked) {
      if (hasAnyHours) {
        warnings.add(
          'Row $rowNumber: hours on a ${dayType.name} day were ignored',
        );
      }
      return UniversalTimesheetRow(
        employeeId: employeeId,
        date: date,
        dayType: dayType,
        status: status,
        source: raw,
      );
    }

    if ((clockIn == null) != (clockOut == null)) {
      warnings.add(
        'Row $rowNumber: both clock-in and clock-out are required; '
        'clock times were ignored',
      );
    }

    if (clockIn != null && clockOut != null) {
      if (rawRegular == null && rawOvertime == null && totalHours == null) {
        totalHours = _clockHours(
          clockIn,
          clockOut,
          breakHours,
          rowNumber,
        );
      } else {
        warnings.add(
          'Row $rowNumber: clock times were ignored because explicit hours '
          'were supplied',
        );
      }
    }

    var regularHours = rawRegular ?? 0;
    var overtimeHours = rawOvertime ?? 0;

    if (rawRegular == null && rawOvertime == null) {
      if (totalHours != null) {
        regularHours = math.min(totalHours, options.standardHoursPerDay);
        overtimeHours = math.max(
          totalHours - options.standardHoursPerDay,
          0,
        );
      }
    } else if (totalHours != null) {
      final accounted = regularHours + overtimeHours;
      if (totalHours > accounted + 0.01) {
        overtimeHours += totalHours - accounted;
        warnings.add(
          'Row $rowNumber: total hours exceed the regular/overtime split; '
          'the difference was added to overtime',
        );
      } else if (totalHours < accounted - 0.01) {
        warnings.add(
          'Row $rowNumber: total hours are less than the regular/overtime '
          'split; the split was used',
        );
      }
    }

    if (regularHours < 0 || overtimeHours < 0) {
      throw UniversalTimesheetException(
        'Hours must not be negative',
        rowNumber: rowNumber,
      );
    }
    if (regularHours + overtimeHours > 24) {
      throw UniversalTimesheetException(
        'More than 24 hours recorded for $employeeId on ${_dateKey(date)}',
        rowNumber: rowNumber,
      );
    }

    return UniversalTimesheetRow(
      employeeId: employeeId,
      date: date,
      regularHours: _round2(regularHours),
      overtimeHours: _round2(overtimeHours),
      status: status,
      source: raw,
    );
  }

  DateTime parseDate(Object value, int rowNumber) {
    final custom = options.dateParser;
    if (custom != null) {
      return _dateOnly(custom(value));
    }
    if (value is DateTime) {
      return _dateOnly(value);
    }

    if (value is num) {
      final number = value.toDouble();
      final integer = number.round();
      if (number == integer && integer >= 19000101 && integer <= 99991231) {
        final year = integer ~/ 10000;
        final month = (integer % 10000) ~/ 100;
        final day = integer % 100;
        return _validatedDate(year, month, day, value.toString(), rowNumber);
      }
      if (number > 1e15) {
        return _dateOnly(
          DateTime.fromMicrosecondsSinceEpoch(number.toInt()),
        );
      }
      if (number > 1e12) {
        return _dateOnly(DateTime.fromMillisecondsSinceEpoch(number.toInt()));
      }
      if (number > 1e9) {
        return _dateOnly(
          DateTime.fromMillisecondsSinceEpoch((number * 1000).toInt()),
        );
      }
      throw UniversalTimesheetException(
        'Unrecognised date value "$value"',
        rowNumber: rowNumber,
      );
    }

    final text = value.toString().trim();
    if (text.isEmpty) {
      throw UniversalTimesheetException(
        'Date must not be empty',
        rowNumber: rowNumber,
      );
    }

    final iso = DateTime.tryParse(text);
    if (iso != null) {
      return DateTime(iso.year, iso.month, iso.day);
    }

    final numeric = RegExp(
      r'^(\d{1,4})[\/\-.](\d{1,2})[\/\-.](\d{1,4})$',
    ).firstMatch(text);
    if (numeric != null) {
      final first = numeric.group(1)!;
      final second = int.parse(numeric.group(2)!);
      final third = numeric.group(3)!;

      if (first.length == 4) {
        return _validatedDate(
          int.parse(first),
          second,
          int.parse(third),
          text,
          rowNumber,
        );
      }

      final other = int.parse(first);
      final year =
          third.length == 2 ? 2000 + int.parse(third) : int.parse(third);
      final month = options.dayFirst ? second : other;
      final day = options.dayFirst ? other : second;
      return _validatedDate(year, month, day, text, rowNumber);
    }

    final named = RegExp(
      r'^(\d{1,2})[\s\-/]+([A-Za-z]{3,9})[\s,\-/]+(\d{2,4})$',
    ).firstMatch(text);
    final namedReversed = RegExp(
      r'^([A-Za-z]{3,9})[\s\-/]+(\d{1,2})[\s,\-/]+(\d{2,4})$',
    ).firstMatch(text);
    if (named != null) {
      return _validatedDate(
        _year(named.group(3)!),
        _month(named.group(2)!, rowNumber),
        int.parse(named.group(1)!),
        text,
        rowNumber,
      );
    }
    if (namedReversed != null) {
      return _validatedDate(
        _year(namedReversed.group(3)!),
        _month(namedReversed.group(1)!, rowNumber),
        int.parse(namedReversed.group(2)!),
        text,
        rowNumber,
      );
    }

    throw UniversalTimesheetException(
      'Unrecognised date value "$value"',
      rowNumber: rowNumber,
    );
  }

  Duration? parseTime(Object? value, int rowNumber, String label) {
    if (value == null) {
      return null;
    }

    final custom = options.timeParser;
    if (custom != null) {
      return custom(value);
    }
    if (value is Duration) {
      return value;
    }
    if (value is DateTime) {
      return Duration(
        hours: value.hour,
        minutes: value.minute,
        seconds: value.second,
      );
    }
    if (value is num) {
      final number = value.toDouble();
      if (number >= 0 && number < 1) {
        return Duration(minutes: (number * 24 * 60).round());
      }
      if (number <= 24) {
        return Duration(minutes: (number * 60).round());
      }
      if (number <= 1440) {
        return Duration(minutes: number.round());
      }
      throw UniversalTimesheetException(
        'Unrecognised $label value "$value"',
        rowNumber: rowNumber,
      );
    }

    final text = value.toString().trim().toLowerCase();
    if (text.isEmpty) {
      return null;
    }

    final parsed = DateTime.tryParse(text);
    if (parsed != null) {
      return Duration(
        hours: parsed.hour,
        minutes: parsed.minute,
        seconds: parsed.second,
      );
    }

    final amPm = RegExp(
      r'^(\d{1,2})(?::(\d{1,2}))?(?::(\d{1,2}))?\s*(am|pm)$',
    ).firstMatch(text);
    if (amPm != null) {
      var hour = int.parse(amPm.group(1)!);
      final minute = int.tryParse(amPm.group(2) ?? '') ?? 0;
      final second = int.tryParse(amPm.group(3) ?? '') ?? 0;
      final isPm = amPm.group(4) == 'pm';
      if (hour < 1 || hour > 12 || minute > 59 || second > 59) {
        throw UniversalTimesheetException(
          'Unrecognised $label value "$value"',
          rowNumber: rowNumber,
        );
      }
      if (hour == 12) {
        hour = 0;
      }
      if (isPm) {
        hour += 12;
      }
      return Duration(hours: hour, minutes: minute, seconds: second);
    }

    final clock = RegExp(
      r'^(\d{1,2}):(\d{1,2})(?::(\d{1,2}))?$',
    ).firstMatch(text);
    if (clock != null) {
      final hour = int.parse(clock.group(1)!);
      final minute = int.parse(clock.group(2)!);
      final second = int.tryParse(clock.group(3) ?? '') ?? 0;
      if (hour > 23 || minute > 59 || second > 59) {
        throw UniversalTimesheetException(
          'Unrecognised $label value "$value"',
          rowNumber: rowNumber,
        );
      }
      return Duration(hours: hour, minutes: minute, seconds: second);
    }

    final digits = RegExp(r'^\d{1,4}$').firstMatch(text);
    if (digits != null) {
      final number = int.parse(text);
      if (text.length <= 2) {
        return Duration(hours: number);
      }
      final hour = number ~/ 100;
      final minute = number % 100;
      if (hour > 23 || minute > 59) {
        throw UniversalTimesheetException(
          'Unrecognised $label value "$value"',
          rowNumber: rowNumber,
        );
      }
      return Duration(hours: hour, minutes: minute);
    }

    throw UniversalTimesheetException(
      'Unrecognised $label value "$value"',
      rowNumber: rowNumber,
    );
  }

  double? _parseOptionalHours(
    Object? value,
    String label,
    int rowNumber,
  ) {
    if (value == null) {
      return null;
    }
    final hours = _parseNumber(value, label, rowNumber);
    if (hours < 0) {
      throw UniversalTimesheetException(
        '$label must not be negative',
        rowNumber: rowNumber,
      );
    }
    return hours;
  }

  double _parseNumber(Object value, String label, int rowNumber) {
    if (value is num) {
      return value.toDouble();
    }
    final text = value.toString().trim().replaceAll(',', '');
    final parsed = double.tryParse(text);
    if (parsed == null) {
      throw UniversalTimesheetException(
        'Invalid $label "$value"',
        rowNumber: rowNumber,
      );
    }
    return parsed;
  }

  double _parseBreakHours(Map<String, Object?> canonical, int rowNumber) {
    final minutesValue = _firstCanonical(canonical, _breakMinuteKeys);
    if (minutesValue != null) {
      final text = minutesValue.toString().trim();
      if (text.contains(':')) {
        final parts = text.split(':');
        if (parts.length != 2) {
          throw UniversalTimesheetException(
            'Invalid break duration "$minutesValue"',
            rowNumber: rowNumber,
          );
        }
        final hours = int.tryParse(parts[0]);
        final minutes = int.tryParse(parts[1]);
        if (hours == null || minutes == null) {
          throw UniversalTimesheetException(
            'Invalid break duration "$minutesValue"',
            rowNumber: rowNumber,
          );
        }
        return hours + minutes / 60;
      }
      final minutes = _parseNumber(minutesValue, 'break minutes', rowNumber);
      if (minutes < 0) {
        throw UniversalTimesheetException(
          'Break minutes must not be negative',
          rowNumber: rowNumber,
        );
      }
      return minutes / 60;
    }

    final hoursValue = _firstCanonical(canonical, _breakHourKeys);
    if (hoursValue != null) {
      final hours = _parseNumber(hoursValue, 'break hours', rowNumber);
      if (hours < 0) {
        throw UniversalTimesheetException(
          'Break hours must not be negative',
          rowNumber: rowNumber,
        );
      }
      return hours;
    }

    return 0;
  }

  TimesheetDayType _parseDayType(Object value, int rowNumber) {
    if (value is TimesheetDayType) {
      return value;
    }
    final text = _normaliseWords(value.toString());
    if (_unpaidLeaveWords.any(text.contains)) {
      return TimesheetDayType.unpaidLeave;
    }
    if (_paidLeaveWords.any(text.contains)) {
      return TimesheetDayType.paidLeave;
    }
    if (_workedWords.any(text.contains)) {
      return TimesheetDayType.worked;
    }

    warnings.add(
      'Row $rowNumber: unrecognised day type "$value"; treated as worked',
    );
    return TimesheetDayType.worked;
  }
}

void _readPeriodMetadata(
  Map<String, Object?> canonical,
  Map<String, dynamic> metadata,
  _UniversalTimesheetParser parser,
) {
  Object? start = _firstCanonical(canonical, _periodStartKeys);
  Object? end = _firstCanonical(canonical, _periodEndKeys);

  final period = _firstCanonical(canonical, const ['period']);
  if (period is Map) {
    final nested = _canonicalize(_stringMap(period));
    start ??= _firstCanonical(nested, _periodStartKeys);
    end ??= _firstCanonical(nested, _periodEndKeys);
  }

  if (start != null) {
    metadata['periodStart'] = parser.parseDate(start, 0);
  }
  if (end != null) {
    metadata['periodEnd'] = parser.parseDate(end, 0);
  }
}

double _clockHours(
  Duration clockIn,
  Duration clockOut,
  double breakHours,
  int rowNumber,
) {
  var minutesIn = clockIn.inMinutes;
  var minutesOut = clockOut.inMinutes;
  if (minutesOut < minutesIn) {
    minutesOut += 24 * 60;
  }

  final workedMinutes = minutesOut - minutesIn - (breakHours * 60).round();
  if (workedMinutes < 0) {
    throw UniversalTimesheetException(
      'Break time is longer than the time worked',
      rowNumber: rowNumber,
    );
  }
  return workedMinutes / 60;
}

DateTime _validatedDate(
  int year,
  int month,
  int day,
  String source,
  int rowNumber,
) {
  final date = DateTime(year, month, day);
  if (date.year != year || date.month != month || date.day != day) {
    throw UniversalTimesheetException(
      'Invalid date "$source"',
      rowNumber: rowNumber,
    );
  }
  return date;
}

int _year(String value) =>
    value.length == 2 ? 2000 + int.parse(value) : int.parse(value);

int _month(String value, int rowNumber) {
  final month = _monthNames[value.toLowerCase()];
  if (month == null) {
    throw UniversalTimesheetException(
      'Unrecognised month "$value"',
      rowNumber: rowNumber,
    );
  }
  return month;
}

DateTime _dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

String _dateKey(DateTime date) => '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

double _round2(double value) => (value * 100).roundToDouble() / 100;

Map<String, dynamic> _stringMap(Map<dynamic, dynamic> value) => {
      for (final entry in value.entries) entry.key.toString(): entry.value,
    };

Map<String, Object?> _canonicalize(Map<String, dynamic> value) => {
      for (final entry in value.entries) _canonicalKey(entry.key): entry.value,
    };

String _canonicalKey(String key) =>
    key.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

Object? _firstCanonical(
  Map<String, Object?> map,
  List<String> keys,
) {
  for (final key in keys) {
    final value = map[key];
    if (value != null && (value is! String || value.trim().isNotEmpty)) {
      return value;
    }
  }
  return null;
}

String? _readString(Object? value) {
  if (value == null) {
    return null;
  }
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

String _normaliseWords(String value) =>
    value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();

TimesheetStatus? _tryParseStatus(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is TimesheetStatus) {
    return value;
  }
  if (value is bool) {
    return value ? TimesheetStatus.approved : TimesheetStatus.rejected;
  }
  if (value is num) {
    if (value == 1) {
      return TimesheetStatus.approved;
    }
    if (value == 0) {
      return TimesheetStatus.rejected;
    }
    return null;
  }

  final text = _normaliseWords(value.toString());
  if (const [
    'approved',
    'approve',
    'yes',
    'y',
    'true',
    '1',
    'ok',
    'accepted',
  ].contains(text)) {
    return TimesheetStatus.approved;
  }
  if (const [
    'submitted',
    'pending',
    'sent',
    'awaiting approval',
  ].contains(text)) {
    return TimesheetStatus.submitted;
  }
  if (const [
    'rejected',
    'reject',
    'no',
    'n',
    'false',
    '0',
    'declined',
  ].contains(text)) {
    return TimesheetStatus.rejected;
  }
  if (const ['draft', 'open', 'new'].contains(text)) {
    return TimesheetStatus.draft;
  }
  return null;
}

bool _looksLikeDateKeys(
  Iterable<String> keys,
  UniversalTimesheetOptions options,
) =>
    keys.any((key) => _looksLikeDateKey(key, options));

bool _looksLikeDateKey(String key, UniversalTimesheetOptions options) {
  final text = key.trim();
  return RegExp(r'^\d{4}[\/\-.]\d{1,2}[\/\-.]\d{1,2}$').hasMatch(text) ||
      RegExp(r'^\d{1,2}[\/\-.]\d{1,2}[\/\-.]\d{2,4}$').hasMatch(text);
}

String _detectDelimiter(String csv) {
  final firstLine = csv.split(RegExp(r'\r?\n')).first;
  final counts = <String, int>{
    ',': ','.allMatches(firstLine).length,
    ';': ';'.allMatches(firstLine).length,
    '\t': '\t'.allMatches(firstLine).length,
  };
  var delimiter = ',';
  var highest = counts[',']!;
  for (final entry in counts.entries) {
    if (entry.value > highest) {
      delimiter = entry.key;
      highest = entry.value;
    }
  }
  return delimiter;
}

List<List<String>> _parseDelimited(String input, String delimiter) {
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var inQuotes = false;

  void endField() {
    row.add(field.toString());
    field.clear();
  }

  void endRow() {
    endField();
    if (row.any((cell) => cell.trim().isNotEmpty)) {
      rows.add(row);
    }
    row = <String>[];
  }

  for (var index = 0; index < input.length; index++) {
    final character = input[index];
    if (inQuotes) {
      if (character == '"') {
        if (index + 1 < input.length && input[index + 1] == '"') {
          field.write('"');
          index++;
        } else {
          inQuotes = false;
        }
      } else {
        field.write(character);
      }
      continue;
    }

    if (character == '"') {
      inQuotes = true;
    } else if (character == delimiter) {
      endField();
    } else if (character == '\n') {
      endRow();
    } else if (character == '\r') {
      if (index + 1 < input.length && input[index + 1] == '\n') {
        endRow();
        index++;
      }
    } else {
      field.write(character);
    }
  }

  if (field.isNotEmpty || row.isNotEmpty) {
    endRow();
  }
  return rows;
}

const _employeeIdKeys = [
  'employeeid',
  'employee',
  'staffid',
  'staff',
  'empid',
  'employeenumber',
  'empno',
  'workerid',
  'id',
];

const _dateKeys = [
  'date',
  'day',
  'workdate',
  'timesheetdate',
  'attendancedate',
  'dutydate',
  'perioddate',
];

const _periodStartKeys = [
  'periodstart',
  'startdate',
  'fromdate',
  'from',
  'start',
];

const _periodEndKeys = [
  'periodend',
  'enddate',
  'todate',
  'to',
  'end',
];

const _regularHourKeys = [
  'regularhours',
  'regular',
  'normalhours',
  'workhours',
  'hoursworked',
  'straighttime',
  'regulartime',
  'stdhours',
];

const _overtimeHourKeys = [
  'overtimehours',
  'overtime',
  'othours',
  'ot',
  'extrahours',
];

const _totalHourKeys = [
  'totalhours',
  'total',
  'hourstotal',
  'workedhours',
  'durationhours',
];

const _clockInKeys = [
  'clockin',
  'timein',
  'intime',
  'entrytime',
  'entry',
  'starttime',
  'fromtime',
  'checkin',
  'in',
];

const _clockOutKeys = [
  'clockout',
  'timeout',
  'outtime',
  'exittime',
  'exit',
  'endtime',
  'totime',
  'checkout',
  'out',
];

const _breakMinuteKeys = [
  'breakminutes',
  'breakmins',
  'break',
  'lunchminutes',
  'lunchbreak',
  'unpaidbreak',
  'breakdurationminutes',
];

const _breakHourKeys = [
  'breakhours',
  'unpaidbreakhours',
  'breakdurationhours',
];

const _dayTypeKeys = [
  'type',
  'daytype',
  'leavetype',
  'attendancetype',
  'category',
  'attendance',
];

const _approvalKeys = [
  'approvalstatus',
  'approval',
  'timesheetstatus',
  'approved',
  'approvestatus',
];

const _entryContainerKeys = [
  'entries',
  'rows',
  'records',
  'days',
  'lines',
  'details',
  'timesheets',
  'data',
];

const _paidLeaveWords = [
  'paid leave',
  'paid',
  'pto',
  'vacation',
  'annual',
  'sick',
  'holiday',
  'compassionate',
  'maternity',
  'paternity',
  'bereavement',
  'study leave',
  'leave',
];

const _unpaidLeaveWords = [
  'unpaid',
  'without pay',
  'absence',
  'absent',
  'lwop',
  'loss of pay',
  'lop',
  'no show',
  'noshow',
  'suspended',
  'suspension',
];

const _workedWords = [
  'worked',
  'work',
  'present',
  'office',
  'on duty',
  'onduty',
  'duty',
  'normal',
  'attendance',
];

const _monthNames = {
  'jan': 1,
  'january': 1,
  'feb': 2,
  'february': 2,
  'mar': 3,
  'march': 3,
  'apr': 4,
  'april': 4,
  'may': 5,
  'jun': 6,
  'june': 6,
  'jul': 7,
  'july': 7,
  'aug': 8,
  'august': 8,
  'sep': 9,
  'sept': 9,
  'september': 9,
  'oct': 10,
  'october': 10,
  'nov': 11,
  'november': 11,
  'dec': 12,
  'december': 12,
};
