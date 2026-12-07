// This is a generated file - do not edit.
//
// Generated from contributions.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class PayslipContributionP extends $pb.GeneratedMessage {
  factory PayslipContributionP({
    $core.int? id,
    $core.String? code,
    $core.String? name,
    $core.bool? isTaxable,
    $core.double? fixedamount,
    $core.double? percentage,
    $core.String? formular,
    $core.String? description,
    $core.String? account,
    $core.String? createdBy,
    $core.String? createdAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (isTaxable != null) result.isTaxable = isTaxable;
    if (fixedamount != null) result.fixedamount = fixedamount;
    if (percentage != null) result.percentage = percentage;
    if (formular != null) result.formular = formular;
    if (description != null) result.description = description;
    if (account != null) result.account = account;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  PayslipContributionP._();

  factory PayslipContributionP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PayslipContributionP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayslipContributionP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'payroll'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOB(4, _omitFieldNames ? '' : 'isTaxable')
    ..aD(6, _omitFieldNames ? '' : 'fixedamount')
    ..aD(7, _omitFieldNames ? '' : 'percentage')
    ..aOS(8, _omitFieldNames ? '' : 'formular')
    ..aOS(9, _omitFieldNames ? '' : 'description')
    ..aOS(10, _omitFieldNames ? '' : 'account')
    ..aOS(11, _omitFieldNames ? '' : 'createdBy')
    ..aOS(12, _omitFieldNames ? '' : 'createdAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayslipContributionP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayslipContributionP copyWith(void Function(PayslipContributionP) updates) =>
      super.copyWith((message) => updates(message as PayslipContributionP))
          as PayslipContributionP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PayslipContributionP create() => PayslipContributionP._();
  @$core.override
  PayslipContributionP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PayslipContributionP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PayslipContributionP>(create);
  static PayslipContributionP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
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
  $core.bool get isTaxable => $_getBF(3);
  @$pb.TagNumber(4)
  set isTaxable($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsTaxable() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsTaxable() => $_clearField(4);

  @$pb.TagNumber(6)
  $core.double get fixedamount => $_getN(4);
  @$pb.TagNumber(6)
  set fixedamount($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(6)
  $core.bool hasFixedamount() => $_has(4);
  @$pb.TagNumber(6)
  void clearFixedamount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get percentage => $_getN(5);
  @$pb.TagNumber(7)
  set percentage($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(7)
  $core.bool hasPercentage() => $_has(5);
  @$pb.TagNumber(7)
  void clearPercentage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get formular => $_getSZ(6);
  @$pb.TagNumber(8)
  set formular($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasFormular() => $_has(6);
  @$pb.TagNumber(8)
  void clearFormular() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get description => $_getSZ(7);
  @$pb.TagNumber(9)
  set description($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasDescription() => $_has(7);
  @$pb.TagNumber(9)
  void clearDescription() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get account => $_getSZ(8);
  @$pb.TagNumber(10)
  set account($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasAccount() => $_has(8);
  @$pb.TagNumber(10)
  void clearAccount() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get createdBy => $_getSZ(9);
  @$pb.TagNumber(11)
  set createdBy($core.String value) => $_setString(9, value);
  @$pb.TagNumber(11)
  $core.bool hasCreatedBy() => $_has(9);
  @$pb.TagNumber(11)
  void clearCreatedBy() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdAt => $_getSZ(10);
  @$pb.TagNumber(12)
  set createdAt($core.String value) => $_setString(10, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedAt() => $_has(10);
  @$pb.TagNumber(12)
  void clearCreatedAt() => $_clearField(12);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
