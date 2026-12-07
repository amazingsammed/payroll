// This is a generated file - do not edit.
//
// Generated from timesheet/v1/workforce.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../common/v1/common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Timesheet extends $pb.GeneratedMessage {
  factory Timesheet({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? payrollPeriodId,
    $core.String? weekStart,
    $core.String? weekEnd,
    $core.String? status,
    $core.double? totalNormalHours,
    $core.double? totalOvertimeHours,
    $core.Iterable<TimesheetLine>? lines,
    $core.String? submittedAt,
    $core.String? approvedAt,
  }) {
    final result = Timesheet._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (employeeId != null) result.employeeId = employeeId;
    if (payrollPeriodId != null) result.payrollPeriodId = payrollPeriodId;
    if (weekStart != null) result.weekStart = weekStart;
    if (weekEnd != null) result.weekEnd = weekEnd;
    if (status != null) result.status = status;
    if (totalNormalHours != null) result.totalNormalHours = totalNormalHours;
    if (totalOvertimeHours != null)
      result.totalOvertimeHours = totalOvertimeHours;
    if (lines != null) result.lines.addAll(lines);
    if (submittedAt != null) result.submittedAt = submittedAt;
    if (approvedAt != null) result.approvedAt = approvedAt;
    return result;
  }

  Timesheet._();

  factory Timesheet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Timesheet()..mergeFromBuffer(data, registry);
  factory Timesheet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Timesheet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Timesheet',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: Timesheet.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(4, _omitFieldNames ? '' : 'payrollPeriodId')
    ..aOS(5, _omitFieldNames ? '' : 'weekStart')
    ..aOS(6, _omitFieldNames ? '' : 'weekEnd')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aD(8, _omitFieldNames ? '' : 'totalNormalHours')
    ..aD(9, _omitFieldNames ? '' : 'totalOvertimeHours')
    ..pPM<TimesheetLine>(10, _omitFieldNames ? '' : 'lines',
        subBuilder: TimesheetLine.$_createMessage)
    ..aOS(11, _omitFieldNames ? '' : 'submittedAt')
    ..aOS(12, _omitFieldNames ? '' : 'approvedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timesheet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timesheet copyWith(void Function(Timesheet) updates) =>
      super.copyWith((message) => updates(message as Timesheet)) as Timesheet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Timesheet() / Timesheet.new instead')
  static Timesheet create() => Timesheet._();
  static $pb.GeneratedMessage $_createMessage() => Timesheet._();
  @$core.override
  Timesheet createEmptyInstance() => Timesheet._();
  @$core.pragma('dart2js:noInline')
  static Timesheet getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Timesheet>(Timesheet.$_createMessage);
  static Timesheet? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get organizationId => $_getI64(1);
  @$pb.TagNumber(2)
  set organizationId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOrganizationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganizationId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get employeeId => $_getI64(2);
  @$pb.TagNumber(3)
  set employeeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmployeeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmployeeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get payrollPeriodId => $_getI64(3);
  @$pb.TagNumber(4)
  set payrollPeriodId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPayrollPeriodId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayrollPeriodId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get weekStart => $_getSZ(4);
  @$pb.TagNumber(5)
  set weekStart($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWeekStart() => $_has(4);
  @$pb.TagNumber(5)
  void clearWeekStart() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get weekEnd => $_getSZ(5);
  @$pb.TagNumber(6)
  set weekEnd($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWeekEnd() => $_has(5);
  @$pb.TagNumber(6)
  void clearWeekEnd() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get totalNormalHours => $_getN(7);
  @$pb.TagNumber(8)
  set totalNormalHours($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTotalNormalHours() => $_has(7);
  @$pb.TagNumber(8)
  void clearTotalNormalHours() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get totalOvertimeHours => $_getN(8);
  @$pb.TagNumber(9)
  set totalOvertimeHours($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTotalOvertimeHours() => $_has(8);
  @$pb.TagNumber(9)
  void clearTotalOvertimeHours() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<TimesheetLine> get lines => $_getList(9);

  @$pb.TagNumber(11)
  $core.String get submittedAt => $_getSZ(10);
  @$pb.TagNumber(11)
  set submittedAt($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSubmittedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearSubmittedAt() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get approvedAt => $_getSZ(11);
  @$pb.TagNumber(12)
  set approvedAt($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasApprovedAt() => $_has(11);
  @$pb.TagNumber(12)
  void clearApprovedAt() => $_clearField(12);
}

class TimesheetLine extends $pb.GeneratedMessage {
  factory TimesheetLine({
    $fixnum.Int64? id,
    $core.String? workDate,
    $fixnum.Int64? projectId,
    $fixnum.Int64? departmentId,
    $fixnum.Int64? branchId,
    $fixnum.Int64? costCentreId,
    $fixnum.Int64? shiftId,
    $core.String? activity,
    $core.String? startTime,
    $core.String? endTime,
    $core.int? breakMinutes,
    $core.double? normalHours,
    $core.double? overtimeHours,
    $core.double? weekendHours,
    $core.double? holidayHours,
    $core.String? status,
  }) {
    final result = TimesheetLine._();
    if (id != null) result.id = id;
    if (workDate != null) result.workDate = workDate;
    if (projectId != null) result.projectId = projectId;
    if (departmentId != null) result.departmentId = departmentId;
    if (branchId != null) result.branchId = branchId;
    if (costCentreId != null) result.costCentreId = costCentreId;
    if (shiftId != null) result.shiftId = shiftId;
    if (activity != null) result.activity = activity;
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (breakMinutes != null) result.breakMinutes = breakMinutes;
    if (normalHours != null) result.normalHours = normalHours;
    if (overtimeHours != null) result.overtimeHours = overtimeHours;
    if (weekendHours != null) result.weekendHours = weekendHours;
    if (holidayHours != null) result.holidayHours = holidayHours;
    if (status != null) result.status = status;
    return result;
  }

  TimesheetLine._();

  factory TimesheetLine.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimesheetLine()..mergeFromBuffer(data, registry);
  factory TimesheetLine.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimesheetLine()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimesheetLine',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: TimesheetLine.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'workDate')
    ..aInt64(3, _omitFieldNames ? '' : 'projectId')
    ..aInt64(4, _omitFieldNames ? '' : 'departmentId')
    ..aInt64(5, _omitFieldNames ? '' : 'branchId')
    ..aInt64(6, _omitFieldNames ? '' : 'costCentreId')
    ..aInt64(7, _omitFieldNames ? '' : 'shiftId')
    ..aOS(8, _omitFieldNames ? '' : 'activity')
    ..aOS(9, _omitFieldNames ? '' : 'startTime')
    ..aOS(10, _omitFieldNames ? '' : 'endTime')
    ..aI(11, _omitFieldNames ? '' : 'breakMinutes')
    ..aD(12, _omitFieldNames ? '' : 'normalHours')
    ..aD(13, _omitFieldNames ? '' : 'overtimeHours')
    ..aD(14, _omitFieldNames ? '' : 'weekendHours')
    ..aD(15, _omitFieldNames ? '' : 'holidayHours')
    ..aOS(16, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimesheetLine clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimesheetLine copyWith(void Function(TimesheetLine) updates) =>
      super.copyWith((message) => updates(message as TimesheetLine))
          as TimesheetLine;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TimesheetLine() / TimesheetLine.new instead')
  static TimesheetLine create() => TimesheetLine._();
  static $pb.GeneratedMessage $_createMessage() => TimesheetLine._();
  @$core.override
  TimesheetLine createEmptyInstance() => TimesheetLine._();
  @$core.pragma('dart2js:noInline')
  static TimesheetLine getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimesheetLine>(
          TimesheetLine.$_createMessage);
  static TimesheetLine? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workDate => $_getSZ(1);
  @$pb.TagNumber(2)
  set workDate($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkDate() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkDate() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get projectId => $_getI64(2);
  @$pb.TagNumber(3)
  set projectId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectId() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get departmentId => $_getI64(3);
  @$pb.TagNumber(4)
  set departmentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDepartmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDepartmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get branchId => $_getI64(4);
  @$pb.TagNumber(5)
  set branchId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBranchId() => $_has(4);
  @$pb.TagNumber(5)
  void clearBranchId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get costCentreId => $_getI64(5);
  @$pb.TagNumber(6)
  set costCentreId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCostCentreId() => $_has(5);
  @$pb.TagNumber(6)
  void clearCostCentreId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get shiftId => $_getI64(6);
  @$pb.TagNumber(7)
  set shiftId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasShiftId() => $_has(6);
  @$pb.TagNumber(7)
  void clearShiftId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get activity => $_getSZ(7);
  @$pb.TagNumber(8)
  set activity($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasActivity() => $_has(7);
  @$pb.TagNumber(8)
  void clearActivity() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get startTime => $_getSZ(8);
  @$pb.TagNumber(9)
  set startTime($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStartTime() => $_has(8);
  @$pb.TagNumber(9)
  void clearStartTime() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get endTime => $_getSZ(9);
  @$pb.TagNumber(10)
  set endTime($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEndTime() => $_has(9);
  @$pb.TagNumber(10)
  void clearEndTime() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get breakMinutes => $_getIZ(10);
  @$pb.TagNumber(11)
  set breakMinutes($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasBreakMinutes() => $_has(10);
  @$pb.TagNumber(11)
  void clearBreakMinutes() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.double get normalHours => $_getN(11);
  @$pb.TagNumber(12)
  set normalHours($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(12)
  $core.bool hasNormalHours() => $_has(11);
  @$pb.TagNumber(12)
  void clearNormalHours() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.double get overtimeHours => $_getN(12);
  @$pb.TagNumber(13)
  set overtimeHours($core.double value) => $_setDouble(12, value);
  @$pb.TagNumber(13)
  $core.bool hasOvertimeHours() => $_has(12);
  @$pb.TagNumber(13)
  void clearOvertimeHours() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.double get weekendHours => $_getN(13);
  @$pb.TagNumber(14)
  set weekendHours($core.double value) => $_setDouble(13, value);
  @$pb.TagNumber(14)
  $core.bool hasWeekendHours() => $_has(13);
  @$pb.TagNumber(14)
  void clearWeekendHours() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get holidayHours => $_getN(14);
  @$pb.TagNumber(15)
  set holidayHours($core.double value) => $_setDouble(14, value);
  @$pb.TagNumber(15)
  $core.bool hasHolidayHours() => $_has(14);
  @$pb.TagNumber(15)
  void clearHolidayHours() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get status => $_getSZ(15);
  @$pb.TagNumber(16)
  set status($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasStatus() => $_has(15);
  @$pb.TagNumber(16)
  void clearStatus() => $_clearField(16);
}

class AttendanceRecord extends $pb.GeneratedMessage {
  factory AttendanceRecord({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $core.String? attendanceDate,
    $core.String? clockIn,
    $core.String? clockOut,
    $core.int? breakMinutes,
    $core.String? status,
    $core.String? source,
    $core.double? latitude,
    $core.double? longitude,
    $core.String? workMode,
  }) {
    final result = AttendanceRecord._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (attendanceDate != null) result.attendanceDate = attendanceDate;
    if (clockIn != null) result.clockIn = clockIn;
    if (clockOut != null) result.clockOut = clockOut;
    if (breakMinutes != null) result.breakMinutes = breakMinutes;
    if (status != null) result.status = status;
    if (source != null) result.source = source;
    if (latitude != null) result.latitude = latitude;
    if (longitude != null) result.longitude = longitude;
    if (workMode != null) result.workMode = workMode;
    return result;
  }

  AttendanceRecord._();

  factory AttendanceRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttendanceRecord()..mergeFromBuffer(data, registry);
  factory AttendanceRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AttendanceRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttendanceRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: AttendanceRecord.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aOS(3, _omitFieldNames ? '' : 'attendanceDate')
    ..aOS(4, _omitFieldNames ? '' : 'clockIn')
    ..aOS(5, _omitFieldNames ? '' : 'clockOut')
    ..aI(6, _omitFieldNames ? '' : 'breakMinutes')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aOS(8, _omitFieldNames ? '' : 'source')
    ..aD(9, _omitFieldNames ? '' : 'latitude')
    ..aD(10, _omitFieldNames ? '' : 'longitude')
    ..aOS(11, _omitFieldNames ? '' : 'workMode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttendanceRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttendanceRecord copyWith(void Function(AttendanceRecord) updates) =>
      super.copyWith((message) => updates(message as AttendanceRecord))
          as AttendanceRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AttendanceRecord() / AttendanceRecord.new instead')
  static AttendanceRecord create() => AttendanceRecord._();
  static $pb.GeneratedMessage $_createMessage() => AttendanceRecord._();
  @$core.override
  AttendanceRecord createEmptyInstance() => AttendanceRecord._();
  @$core.pragma('dart2js:noInline')
  static AttendanceRecord getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AttendanceRecord>(
          AttendanceRecord.$_createMessage);
  static AttendanceRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get attendanceDate => $_getSZ(2);
  @$pb.TagNumber(3)
  set attendanceDate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAttendanceDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearAttendanceDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get clockIn => $_getSZ(3);
  @$pb.TagNumber(4)
  set clockIn($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasClockIn() => $_has(3);
  @$pb.TagNumber(4)
  void clearClockIn() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get clockOut => $_getSZ(4);
  @$pb.TagNumber(5)
  set clockOut($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasClockOut() => $_has(4);
  @$pb.TagNumber(5)
  void clearClockOut() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get breakMinutes => $_getIZ(5);
  @$pb.TagNumber(6)
  set breakMinutes($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBreakMinutes() => $_has(5);
  @$pb.TagNumber(6)
  void clearBreakMinutes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get source => $_getSZ(7);
  @$pb.TagNumber(8)
  set source($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSource() => $_has(7);
  @$pb.TagNumber(8)
  void clearSource() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get latitude => $_getN(8);
  @$pb.TagNumber(9)
  set latitude($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLatitude() => $_has(8);
  @$pb.TagNumber(9)
  void clearLatitude() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get longitude => $_getN(9);
  @$pb.TagNumber(10)
  set longitude($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLongitude() => $_has(9);
  @$pb.TagNumber(10)
  void clearLongitude() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get workMode => $_getSZ(10);
  @$pb.TagNumber(11)
  set workMode($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasWorkMode() => $_has(10);
  @$pb.TagNumber(11)
  void clearWorkMode() => $_clearField(11);
}

class OvertimeRecord extends $pb.GeneratedMessage {
  factory OvertimeRecord({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $core.String? overtimeDate,
    $core.String? type,
    $core.double? hours,
    $core.double? multiplier,
    $0.Money? amount,
    $core.String? status,
  }) {
    final result = OvertimeRecord._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (overtimeDate != null) result.overtimeDate = overtimeDate;
    if (type != null) result.type = type;
    if (hours != null) result.hours = hours;
    if (multiplier != null) result.multiplier = multiplier;
    if (amount != null) result.amount = amount;
    if (status != null) result.status = status;
    return result;
  }

  OvertimeRecord._();

  factory OvertimeRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OvertimeRecord()..mergeFromBuffer(data, registry);
  factory OvertimeRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OvertimeRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OvertimeRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: OvertimeRecord.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aOS(3, _omitFieldNames ? '' : 'overtimeDate')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..aD(5, _omitFieldNames ? '' : 'hours')
    ..aD(6, _omitFieldNames ? '' : 'multiplier')
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OvertimeRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OvertimeRecord copyWith(void Function(OvertimeRecord) updates) =>
      super.copyWith((message) => updates(message as OvertimeRecord))
          as OvertimeRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OvertimeRecord() / OvertimeRecord.new instead')
  static OvertimeRecord create() => OvertimeRecord._();
  static $pb.GeneratedMessage $_createMessage() => OvertimeRecord._();
  @$core.override
  OvertimeRecord createEmptyInstance() => OvertimeRecord._();
  @$core.pragma('dart2js:noInline')
  static OvertimeRecord getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OvertimeRecord>(
          OvertimeRecord.$_createMessage);
  static OvertimeRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get overtimeDate => $_getSZ(2);
  @$pb.TagNumber(3)
  set overtimeDate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOvertimeDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearOvertimeDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get hours => $_getN(4);
  @$pb.TagNumber(5)
  set hours($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHours() => $_has(4);
  @$pb.TagNumber(5)
  void clearHours() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get multiplier => $_getN(5);
  @$pb.TagNumber(6)
  set multiplier($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMultiplier() => $_has(5);
  @$pb.TagNumber(6)
  void clearMultiplier() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Money get amount => $_getN(6);
  @$pb.TagNumber(7)
  set amount($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasAmount() => $_has(6);
  @$pb.TagNumber(7)
  void clearAmount() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureAmount() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);
}

class Shift extends $pb.GeneratedMessage {
  factory Shift({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? code,
    $core.String? startTime,
    $core.String? endTime,
    $core.int? breakMinutes,
    $core.bool? isNightShift,
    $core.Iterable<$core.int>? daysOfWeek,
  }) {
    final result = Shift._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (breakMinutes != null) result.breakMinutes = breakMinutes;
    if (isNightShift != null) result.isNightShift = isNightShift;
    if (daysOfWeek != null) result.daysOfWeek.addAll(daysOfWeek);
    return result;
  }

  Shift._();

  factory Shift.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Shift()..mergeFromBuffer(data, registry);
  factory Shift.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Shift()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Shift',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: Shift.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'startTime')
    ..aOS(5, _omitFieldNames ? '' : 'endTime')
    ..aI(6, _omitFieldNames ? '' : 'breakMinutes')
    ..aOB(7, _omitFieldNames ? '' : 'isNightShift')
    ..p<$core.int>(8, _omitFieldNames ? '' : 'daysOfWeek', $pb.PbFieldType.K3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Shift clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Shift copyWith(void Function(Shift) updates) =>
      super.copyWith((message) => updates(message as Shift)) as Shift;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Shift() / Shift.new instead')
  static Shift create() => Shift._();
  static $pb.GeneratedMessage $_createMessage() => Shift._();
  @$core.override
  Shift createEmptyInstance() => Shift._();
  @$core.pragma('dart2js:noInline')
  static Shift getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Shift>(Shift.$_createMessage);
  static Shift? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get code => $_getSZ(2);
  @$pb.TagNumber(3)
  set code($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get startTime => $_getSZ(3);
  @$pb.TagNumber(4)
  set startTime($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartTime() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get endTime => $_getSZ(4);
  @$pb.TagNumber(5)
  set endTime($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndTime() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get breakMinutes => $_getIZ(5);
  @$pb.TagNumber(6)
  set breakMinutes($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBreakMinutes() => $_has(5);
  @$pb.TagNumber(6)
  void clearBreakMinutes() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isNightShift => $_getBF(6);
  @$pb.TagNumber(7)
  set isNightShift($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsNightShift() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsNightShift() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<$core.int> get daysOfWeek => $_getList(7);
}

class LeaveType extends $pb.GeneratedMessage {
  factory LeaveType({
    $fixnum.Int64? id,
    $core.String? code,
    $core.String? name,
    $core.double? daysPerYear,
    $core.bool? isPaid,
    $core.bool? requiresApproval,
    $core.String? genderRestriction,
  }) {
    final result = LeaveType._();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (daysPerYear != null) result.daysPerYear = daysPerYear;
    if (isPaid != null) result.isPaid = isPaid;
    if (requiresApproval != null) result.requiresApproval = requiresApproval;
    if (genderRestriction != null) result.genderRestriction = genderRestriction;
    return result;
  }

  LeaveType._();

  factory LeaveType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveType()..mergeFromBuffer(data, registry);
  factory LeaveType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveType()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveType',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: LeaveType.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aD(4, _omitFieldNames ? '' : 'daysPerYear')
    ..aOB(5, _omitFieldNames ? '' : 'isPaid')
    ..aOB(6, _omitFieldNames ? '' : 'requiresApproval')
    ..aOS(7, _omitFieldNames ? '' : 'genderRestriction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveType copyWith(void Function(LeaveType) updates) =>
      super.copyWith((message) => updates(message as LeaveType)) as LeaveType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveType() / LeaveType.new instead')
  static LeaveType create() => LeaveType._();
  static $pb.GeneratedMessage $_createMessage() => LeaveType._();
  @$core.override
  LeaveType createEmptyInstance() => LeaveType._();
  @$core.pragma('dart2js:noInline')
  static LeaveType getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LeaveType>(LeaveType.$_createMessage);
  static LeaveType? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get daysPerYear => $_getN(3);
  @$pb.TagNumber(4)
  set daysPerYear($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDaysPerYear() => $_has(3);
  @$pb.TagNumber(4)
  void clearDaysPerYear() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isPaid => $_getBF(4);
  @$pb.TagNumber(5)
  set isPaid($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsPaid() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsPaid() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get requiresApproval => $_getBF(5);
  @$pb.TagNumber(6)
  set requiresApproval($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRequiresApproval() => $_has(5);
  @$pb.TagNumber(6)
  void clearRequiresApproval() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get genderRestriction => $_getSZ(6);
  @$pb.TagNumber(7)
  set genderRestriction($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGenderRestriction() => $_has(6);
  @$pb.TagNumber(7)
  void clearGenderRestriction() => $_clearField(7);
}

class LeaveApplication extends $pb.GeneratedMessage {
  factory LeaveApplication({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? leaveTypeId,
    $core.String? startDate,
    $core.String? endDate,
    $core.double? days,
    $core.String? reason,
    $core.String? status,
    $core.String? appliedAt,
    $core.String? approvedAt,
    $core.String? rejectionReason,
  }) {
    final result = LeaveApplication._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (leaveTypeId != null) result.leaveTypeId = leaveTypeId;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (days != null) result.days = days;
    if (reason != null) result.reason = reason;
    if (status != null) result.status = status;
    if (appliedAt != null) result.appliedAt = appliedAt;
    if (approvedAt != null) result.approvedAt = approvedAt;
    if (rejectionReason != null) result.rejectionReason = rejectionReason;
    return result;
  }

  LeaveApplication._();

  factory LeaveApplication.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveApplication()..mergeFromBuffer(data, registry);
  factory LeaveApplication.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LeaveApplication()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LeaveApplication',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: LeaveApplication.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'leaveTypeId')
    ..aOS(4, _omitFieldNames ? '' : 'startDate')
    ..aOS(5, _omitFieldNames ? '' : 'endDate')
    ..aD(6, _omitFieldNames ? '' : 'days')
    ..aOS(7, _omitFieldNames ? '' : 'reason')
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..aOS(9, _omitFieldNames ? '' : 'appliedAt')
    ..aOS(10, _omitFieldNames ? '' : 'approvedAt')
    ..aOS(11, _omitFieldNames ? '' : 'rejectionReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveApplication clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LeaveApplication copyWith(void Function(LeaveApplication) updates) =>
      super.copyWith((message) => updates(message as LeaveApplication))
          as LeaveApplication;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LeaveApplication() / LeaveApplication.new instead')
  static LeaveApplication create() => LeaveApplication._();
  static $pb.GeneratedMessage $_createMessage() => LeaveApplication._();
  @$core.override
  LeaveApplication createEmptyInstance() => LeaveApplication._();
  @$core.pragma('dart2js:noInline')
  static LeaveApplication getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LeaveApplication>(
          LeaveApplication.$_createMessage);
  static LeaveApplication? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get leaveTypeId => $_getI64(2);
  @$pb.TagNumber(3)
  set leaveTypeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLeaveTypeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLeaveTypeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get startDate => $_getSZ(3);
  @$pb.TagNumber(4)
  set startDate($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get endDate => $_getSZ(4);
  @$pb.TagNumber(5)
  set endDate($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndDate() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndDate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get days => $_getN(5);
  @$pb.TagNumber(6)
  set days($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDays() => $_has(5);
  @$pb.TagNumber(6)
  void clearDays() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reason => $_getSZ(6);
  @$pb.TagNumber(7)
  set reason($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReason() => $_has(6);
  @$pb.TagNumber(7)
  void clearReason() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get appliedAt => $_getSZ(8);
  @$pb.TagNumber(9)
  set appliedAt($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAppliedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearAppliedAt() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get approvedAt => $_getSZ(9);
  @$pb.TagNumber(10)
  set approvedAt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasApprovedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearApprovedAt() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get rejectionReason => $_getSZ(10);
  @$pb.TagNumber(11)
  set rejectionReason($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasRejectionReason() => $_has(10);
  @$pb.TagNumber(11)
  void clearRejectionReason() => $_clearField(11);
}

class EmployeeLeaveBalance extends $pb.GeneratedMessage {
  factory EmployeeLeaveBalance({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? leaveTypeId,
    $core.int? year,
    $core.double? entitledDays,
    $core.double? accruedDays,
    $core.double? usedDays,
    $core.double? carriedForwardDays,
    $core.double? adjustmentDays,
    $core.double? balanceDays,
  }) {
    final result = EmployeeLeaveBalance._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (leaveTypeId != null) result.leaveTypeId = leaveTypeId;
    if (year != null) result.year = year;
    if (entitledDays != null) result.entitledDays = entitledDays;
    if (accruedDays != null) result.accruedDays = accruedDays;
    if (usedDays != null) result.usedDays = usedDays;
    if (carriedForwardDays != null)
      result.carriedForwardDays = carriedForwardDays;
    if (adjustmentDays != null) result.adjustmentDays = adjustmentDays;
    if (balanceDays != null) result.balanceDays = balanceDays;
    return result;
  }

  EmployeeLeaveBalance._();

  factory EmployeeLeaveBalance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeLeaveBalance()..mergeFromBuffer(data, registry);
  factory EmployeeLeaveBalance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeLeaveBalance()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeLeaveBalance',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: EmployeeLeaveBalance.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'leaveTypeId')
    ..aI(4, _omitFieldNames ? '' : 'year')
    ..aD(5, _omitFieldNames ? '' : 'entitledDays')
    ..aD(6, _omitFieldNames ? '' : 'accruedDays')
    ..aD(7, _omitFieldNames ? '' : 'usedDays')
    ..aD(8, _omitFieldNames ? '' : 'carriedForwardDays')
    ..aD(9, _omitFieldNames ? '' : 'adjustmentDays')
    ..aD(10, _omitFieldNames ? '' : 'balanceDays')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeLeaveBalance clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeLeaveBalance copyWith(void Function(EmployeeLeaveBalance) updates) =>
      super.copyWith((message) => updates(message as EmployeeLeaveBalance))
          as EmployeeLeaveBalance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EmployeeLeaveBalance() / EmployeeLeaveBalance.new instead')
  static EmployeeLeaveBalance create() => EmployeeLeaveBalance._();
  static $pb.GeneratedMessage $_createMessage() => EmployeeLeaveBalance._();
  @$core.override
  EmployeeLeaveBalance createEmptyInstance() => EmployeeLeaveBalance._();
  @$core.pragma('dart2js:noInline')
  static EmployeeLeaveBalance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmployeeLeaveBalance>(
          EmployeeLeaveBalance.$_createMessage);
  static EmployeeLeaveBalance? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get leaveTypeId => $_getI64(2);
  @$pb.TagNumber(3)
  set leaveTypeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLeaveTypeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLeaveTypeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get year => $_getIZ(3);
  @$pb.TagNumber(4)
  set year($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasYear() => $_has(3);
  @$pb.TagNumber(4)
  void clearYear() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get entitledDays => $_getN(4);
  @$pb.TagNumber(5)
  set entitledDays($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEntitledDays() => $_has(4);
  @$pb.TagNumber(5)
  void clearEntitledDays() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get accruedDays => $_getN(5);
  @$pb.TagNumber(6)
  set accruedDays($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAccruedDays() => $_has(5);
  @$pb.TagNumber(6)
  void clearAccruedDays() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get usedDays => $_getN(6);
  @$pb.TagNumber(7)
  set usedDays($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUsedDays() => $_has(6);
  @$pb.TagNumber(7)
  void clearUsedDays() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get carriedForwardDays => $_getN(7);
  @$pb.TagNumber(8)
  set carriedForwardDays($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCarriedForwardDays() => $_has(7);
  @$pb.TagNumber(8)
  void clearCarriedForwardDays() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get adjustmentDays => $_getN(8);
  @$pb.TagNumber(9)
  set adjustmentDays($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAdjustmentDays() => $_has(8);
  @$pb.TagNumber(9)
  void clearAdjustmentDays() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get balanceDays => $_getN(9);
  @$pb.TagNumber(10)
  set balanceDays($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasBalanceDays() => $_has(9);
  @$pb.TagNumber(10)
  void clearBalanceDays() => $_clearField(10);
}

class EmployeeLoan extends $pb.GeneratedMessage {
  factory EmployeeLoan({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $core.String? loanNumber,
    $core.String? type,
    $0.Money? principal,
    $core.double? interestRate,
    $core.int? termMonths,
    $0.Money? installmentAmount,
    $0.Money? balance,
    $core.String? status,
    $core.Iterable<LoanRepayment>? repayments,
  }) {
    final result = EmployeeLoan._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (loanNumber != null) result.loanNumber = loanNumber;
    if (type != null) result.type = type;
    if (principal != null) result.principal = principal;
    if (interestRate != null) result.interestRate = interestRate;
    if (termMonths != null) result.termMonths = termMonths;
    if (installmentAmount != null) result.installmentAmount = installmentAmount;
    if (balance != null) result.balance = balance;
    if (status != null) result.status = status;
    if (repayments != null) result.repayments.addAll(repayments);
    return result;
  }

  EmployeeLoan._();

  factory EmployeeLoan.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeLoan()..mergeFromBuffer(data, registry);
  factory EmployeeLoan.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeLoan()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeLoan',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: EmployeeLoan.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aOS(3, _omitFieldNames ? '' : 'loanNumber')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'principal',
        subBuilder: $0.Money.$_createMessage)
    ..aD(6, _omitFieldNames ? '' : 'interestRate')
    ..aI(7, _omitFieldNames ? '' : 'termMonths')
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'installmentAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'balance',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'status')
    ..pPM<LoanRepayment>(11, _omitFieldNames ? '' : 'repayments',
        subBuilder: LoanRepayment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeLoan clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeLoan copyWith(void Function(EmployeeLoan) updates) =>
      super.copyWith((message) => updates(message as EmployeeLoan))
          as EmployeeLoan;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmployeeLoan() / EmployeeLoan.new instead')
  static EmployeeLoan create() => EmployeeLoan._();
  static $pb.GeneratedMessage $_createMessage() => EmployeeLoan._();
  @$core.override
  EmployeeLoan createEmptyInstance() => EmployeeLoan._();
  @$core.pragma('dart2js:noInline')
  static EmployeeLoan getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmployeeLoan>(
          EmployeeLoan.$_createMessage);
  static EmployeeLoan? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get loanNumber => $_getSZ(2);
  @$pb.TagNumber(3)
  set loanNumber($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLoanNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearLoanNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get principal => $_getN(4);
  @$pb.TagNumber(5)
  set principal($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPrincipal() => $_has(4);
  @$pb.TagNumber(5)
  void clearPrincipal() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensurePrincipal() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.double get interestRate => $_getN(5);
  @$pb.TagNumber(6)
  set interestRate($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInterestRate() => $_has(5);
  @$pb.TagNumber(6)
  void clearInterestRate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get termMonths => $_getIZ(6);
  @$pb.TagNumber(7)
  set termMonths($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTermMonths() => $_has(6);
  @$pb.TagNumber(7)
  void clearTermMonths() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Money get installmentAmount => $_getN(7);
  @$pb.TagNumber(8)
  set installmentAmount($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasInstallmentAmount() => $_has(7);
  @$pb.TagNumber(8)
  void clearInstallmentAmount() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureInstallmentAmount() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Money get balance => $_getN(8);
  @$pb.TagNumber(9)
  set balance($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasBalance() => $_has(8);
  @$pb.TagNumber(9)
  void clearBalance() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureBalance() => $_ensure(8);

  @$pb.TagNumber(10)
  $core.String get status => $_getSZ(9);
  @$pb.TagNumber(10)
  set status($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStatus() => $_has(9);
  @$pb.TagNumber(10)
  void clearStatus() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<LoanRepayment> get repayments => $_getList(10);
}

class LoanRepayment extends $pb.GeneratedMessage {
  factory LoanRepayment({
    $fixnum.Int64? id,
    $core.int? installmentNumber,
    $core.String? dueDate,
    $0.Money? amount,
    $0.Money? principalPortion,
    $0.Money? interestPortion,
    $0.Money? balanceAfter,
    $core.String? status,
  }) {
    final result = LoanRepayment._();
    if (id != null) result.id = id;
    if (installmentNumber != null) result.installmentNumber = installmentNumber;
    if (dueDate != null) result.dueDate = dueDate;
    if (amount != null) result.amount = amount;
    if (principalPortion != null) result.principalPortion = principalPortion;
    if (interestPortion != null) result.interestPortion = interestPortion;
    if (balanceAfter != null) result.balanceAfter = balanceAfter;
    if (status != null) result.status = status;
    return result;
  }

  LoanRepayment._();

  factory LoanRepayment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoanRepayment()..mergeFromBuffer(data, registry);
  factory LoanRepayment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LoanRepayment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoanRepayment',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.workforce.v1'),
      createEmptyInstance: LoanRepayment.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'installmentNumber')
    ..aOS(3, _omitFieldNames ? '' : 'dueDate')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'principalPortion',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'interestPortion',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'balanceAfter',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoanRepayment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoanRepayment copyWith(void Function(LoanRepayment) updates) =>
      super.copyWith((message) => updates(message as LoanRepayment))
          as LoanRepayment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LoanRepayment() / LoanRepayment.new instead')
  static LoanRepayment create() => LoanRepayment._();
  static $pb.GeneratedMessage $_createMessage() => LoanRepayment._();
  @$core.override
  LoanRepayment createEmptyInstance() => LoanRepayment._();
  @$core.pragma('dart2js:noInline')
  static LoanRepayment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoanRepayment>(
          LoanRepayment.$_createMessage);
  static LoanRepayment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get installmentNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set installmentNumber($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasInstallmentNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearInstallmentNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get dueDate => $_getSZ(2);
  @$pb.TagNumber(3)
  set dueDate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDueDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearDueDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get amount => $_getN(3);
  @$pb.TagNumber(4)
  set amount($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureAmount() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get principalPortion => $_getN(4);
  @$pb.TagNumber(5)
  set principalPortion($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPrincipalPortion() => $_has(4);
  @$pb.TagNumber(5)
  void clearPrincipalPortion() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensurePrincipalPortion() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get interestPortion => $_getN(5);
  @$pb.TagNumber(6)
  set interestPortion($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasInterestPortion() => $_has(5);
  @$pb.TagNumber(6)
  void clearInterestPortion() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureInterestPortion() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get balanceAfter => $_getN(6);
  @$pb.TagNumber(7)
  set balanceAfter($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasBalanceAfter() => $_has(6);
  @$pb.TagNumber(7)
  void clearBalanceAfter() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureBalanceAfter() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
