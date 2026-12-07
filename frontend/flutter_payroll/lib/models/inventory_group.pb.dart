// This is a generated file - do not edit.
//
// Generated from inventory_group.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class InventoryItemGroup extends $pb.GeneratedMessage {
  factory InventoryItemGroup({
    $core.String? code,
    $core.String? name,
    $core.String? category,
    $core.String? description,
    $core.String? storeid,
    $core.String? busid,
    $core.int? status,
    $core.String? createdby,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
    $core.int? id,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (category != null) result.category = category;
    if (description != null) result.description = description;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (id != null) result.id = id;
    return result;
  }

  InventoryItemGroup._();

  factory InventoryItemGroup.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryItemGroup.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryItemGroup',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'category')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aI(11, _omitFieldNames ? '' : 'status')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..aI(90, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryItemGroup clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryItemGroup copyWith(void Function(InventoryItemGroup) updates) =>
      super.copyWith((message) => updates(message as InventoryItemGroup))
          as InventoryItemGroup;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryItemGroup create() => InventoryItemGroup._();
  @$core.override
  InventoryItemGroup createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryItemGroup getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryItemGroup>(create);
  static InventoryItemGroup? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get category => $_getSZ(2);
  @$pb.TagNumber(3)
  set category($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCategory() => $_has(2);
  @$pb.TagNumber(3)
  void clearCategory() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(4);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(4);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(5);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(5);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get status => $_getIZ(6);
  @$pb.TagNumber(11)
  set status($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(11)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(11)
  void clearStatus() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdby => $_getSZ(7);
  @$pb.TagNumber(12)
  set createdby($core.String value) => $_setString(7, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedby() => $_has(7);
  @$pb.TagNumber(12)
  void clearCreatedby() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(8);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(8, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(8);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updatedAt => $_getSZ(9);
  @$pb.TagNumber(14)
  set updatedAt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedAt() => $_has(9);
  @$pb.TagNumber(14)
  void clearUpdatedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get deletedAt => $_getSZ(10);
  @$pb.TagNumber(15)
  set deletedAt($core.String value) => $_setString(10, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedAt() => $_has(10);
  @$pb.TagNumber(15)
  void clearDeletedAt() => $_clearField(15);

  @$pb.TagNumber(90)
  $core.int get id => $_getIZ(11);
  @$pb.TagNumber(90)
  set id($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(90)
  $core.bool hasId() => $_has(11);
  @$pb.TagNumber(90)
  void clearId() => $_clearField(90);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
