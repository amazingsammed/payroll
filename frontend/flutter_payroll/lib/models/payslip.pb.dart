// This is a generated file - do not edit.
//
// Generated from payslip.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class PayslipP extends $pb.GeneratedMessage {
  factory PayslipP({
    $core.int? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? employee,
    $core.String? earnings,
    $core.String? deductions,
    $core.String? contributions,
    $core.String? notes,
    $core.String? description,
    $core.String? reference,
    $core.String? period,
    $core.String? createdBy,
    $core.String? createdAt,
    $core.String? deletedAt,
    $core.String? updatedAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (employee != null) result.employee = employee;
    if (earnings != null) result.earnings = earnings;
    if (deductions != null) result.deductions = deductions;
    if (contributions != null) result.contributions = contributions;
    if (notes != null) result.notes = notes;
    if (description != null) result.description = description;
    if (reference != null) result.reference = reference;
    if (period != null) result.period = period;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  PayslipP._();

  factory PayslipP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PayslipP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayslipP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'payroll'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'employee')
    ..aOS(5, _omitFieldNames ? '' : 'earnings')
    ..aOS(6, _omitFieldNames ? '' : 'deductions')
    ..aOS(7, _omitFieldNames ? '' : 'contributions')
    ..aOS(8, _omitFieldNames ? '' : 'notes')
    ..aOS(9, _omitFieldNames ? '' : 'description')
    ..aOS(10, _omitFieldNames ? '' : 'reference')
    ..aOS(11, _omitFieldNames ? '' : 'period')
    ..aOS(12, _omitFieldNames ? '' : 'createdBy')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'deletedAt')
    ..aOS(15, _omitFieldNames ? '' : 'updatedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayslipP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayslipP copyWith(void Function(PayslipP) updates) =>
      super.copyWith((message) => updates(message as PayslipP)) as PayslipP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PayslipP create() => PayslipP._();
  @$core.override
  PayslipP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PayslipP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayslipP>(create);
  static PayslipP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uuid => $_getSZ(1);
  @$pb.TagNumber(2)
  set uuid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUuid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUuid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get date => $_getSZ(2);
  @$pb.TagNumber(3)
  set date($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get employee => $_getSZ(3);
  @$pb.TagNumber(4)
  set employee($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployee() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployee() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get earnings => $_getSZ(4);
  @$pb.TagNumber(5)
  set earnings($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEarnings() => $_has(4);
  @$pb.TagNumber(5)
  void clearEarnings() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get deductions => $_getSZ(5);
  @$pb.TagNumber(6)
  set deductions($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDeductions() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeductions() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get contributions => $_getSZ(6);
  @$pb.TagNumber(7)
  set contributions($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasContributions() => $_has(6);
  @$pb.TagNumber(7)
  void clearContributions() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get notes => $_getSZ(7);
  @$pb.TagNumber(8)
  set notes($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNotes() => $_has(7);
  @$pb.TagNumber(8)
  void clearNotes() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get description => $_getSZ(8);
  @$pb.TagNumber(9)
  set description($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDescription() => $_has(8);
  @$pb.TagNumber(9)
  void clearDescription() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get reference => $_getSZ(9);
  @$pb.TagNumber(10)
  set reference($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReference() => $_has(9);
  @$pb.TagNumber(10)
  void clearReference() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get period => $_getSZ(10);
  @$pb.TagNumber(11)
  set period($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasPeriod() => $_has(10);
  @$pb.TagNumber(11)
  void clearPeriod() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdBy => $_getSZ(11);
  @$pb.TagNumber(12)
  set createdBy($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedBy() => $_has(11);
  @$pb.TagNumber(12)
  void clearCreatedBy() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(12);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get deletedAt => $_getSZ(13);
  @$pb.TagNumber(14)
  set deletedAt($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasDeletedAt() => $_has(13);
  @$pb.TagNumber(14)
  void clearDeletedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get updatedAt => $_getSZ(14);
  @$pb.TagNumber(15)
  set updatedAt($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasUpdatedAt() => $_has(14);
  @$pb.TagNumber(15)
  void clearUpdatedAt() => $_clearField(15);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
