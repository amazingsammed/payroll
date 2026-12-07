// This is a generated file - do not edit.
//
// Generated from chart_of_account.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ChartOfAccountP extends $pb.GeneratedMessage {
  factory ChartOfAccountP({
    $fixnum.Int64? id,
    $core.String? uuid,
    $core.String? code,
    $core.String? name,
    $core.String? groupCode,
    $core.int? type,
    $core.String? desc,
    $core.String? storeid,
    $core.String? busid,
    $core.int? status,
    $core.String? createdby,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (groupCode != null) result.groupCode = groupCode;
    if (type != null) result.type = type;
    if (desc != null) result.desc = desc;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    return result;
  }

  ChartOfAccountP._();

  factory ChartOfAccountP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ChartOfAccountP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChartOfAccountP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'group_code')
    ..aI(6, _omitFieldNames ? '' : 'type')
    ..aOS(7, _omitFieldNames ? '' : 'desc')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aI(11, _omitFieldNames ? '' : 'status')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChartOfAccountP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChartOfAccountP copyWith(void Function(ChartOfAccountP) updates) =>
      super.copyWith((message) => updates(message as ChartOfAccountP))
          as ChartOfAccountP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ChartOfAccountP create() => ChartOfAccountP._();
  @$core.override
  ChartOfAccountP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ChartOfAccountP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChartOfAccountP>(create);
  static ChartOfAccountP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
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
  $core.String get code => $_getSZ(2);
  @$pb.TagNumber(3)
  set code($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get groupCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set groupCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGroupCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearGroupCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get type => $_getIZ(5);
  @$pb.TagNumber(6)
  set type($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get desc => $_getSZ(6);
  @$pb.TagNumber(7)
  set desc($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDesc() => $_has(6);
  @$pb.TagNumber(7)
  void clearDesc() => $_clearField(7);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(7);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(7);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(8);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(8);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get status => $_getIZ(9);
  @$pb.TagNumber(11)
  set status($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(11)
  $core.bool hasStatus() => $_has(9);
  @$pb.TagNumber(11)
  void clearStatus() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdby => $_getSZ(10);
  @$pb.TagNumber(12)
  set createdby($core.String value) => $_setString(10, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedby() => $_has(10);
  @$pb.TagNumber(12)
  void clearCreatedby() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(11);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(11, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(11);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updatedAt => $_getSZ(12);
  @$pb.TagNumber(14)
  set updatedAt($core.String value) => $_setString(12, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedAt() => $_has(12);
  @$pb.TagNumber(14)
  void clearUpdatedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get deletedAt => $_getSZ(13);
  @$pb.TagNumber(15)
  set deletedAt($core.String value) => $_setString(13, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedAt() => $_has(13);
  @$pb.TagNumber(15)
  void clearDeletedAt() => $_clearField(15);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
