// This is a generated file - do not edit.
//
// Generated from timesheet.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class TimeSheet extends $pb.GeneratedMessage {
  factory TimeSheet({
    $core.int? id,
    $core.String? employeeid,
    $core.String? period,
    $core.int? daysWorked,
    $core.int? daysAbsent,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (employeeid != null) result.employeeid = employeeid;
    if (period != null) result.period = period;
    if (daysWorked != null) result.daysWorked = daysWorked;
    if (daysAbsent != null) result.daysAbsent = daysAbsent;
    return result;
  }

  TimeSheet._();

  factory TimeSheet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TimeSheet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeSheet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'payroll'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'employeeid')
    ..aOS(3, _omitFieldNames ? '' : 'period')
    ..aI(4, _omitFieldNames ? '' : 'daysWorked', protoName: 'daysWorked')
    ..aI(5, _omitFieldNames ? '' : 'daysAbsent', protoName: 'daysAbsent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeSheet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeSheet copyWith(void Function(TimeSheet) updates) =>
      super.copyWith((message) => updates(message as TimeSheet)) as TimeSheet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimeSheet create() => TimeSheet._();
  @$core.override
  TimeSheet createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TimeSheet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimeSheet>(create);
  static TimeSheet? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get employeeid => $_getSZ(1);
  @$pb.TagNumber(2)
  set employeeid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeid() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get period => $_getSZ(2);
  @$pb.TagNumber(3)
  set period($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPeriod() => $_has(2);
  @$pb.TagNumber(3)
  void clearPeriod() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get daysWorked => $_getIZ(3);
  @$pb.TagNumber(4)
  set daysWorked($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDaysWorked() => $_has(3);
  @$pb.TagNumber(4)
  void clearDaysWorked() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get daysAbsent => $_getIZ(4);
  @$pb.TagNumber(5)
  set daysAbsent($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDaysAbsent() => $_has(4);
  @$pb.TagNumber(5)
  void clearDaysAbsent() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
