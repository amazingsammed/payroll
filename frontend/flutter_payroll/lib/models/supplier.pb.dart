// This is a generated file - do not edit.
//
// Generated from supplier.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SupplierP extends $pb.GeneratedMessage {
  factory SupplierP({
    $core.String? id,
    $core.String? uuid,
    $core.String? code,
    $core.String? name,
    $core.int? type,
    $core.String? address,
    $core.String? email,
    $core.String? phone,
    $core.String? accountUuid,
    $core.double? creditLimit,
    $core.String? storeid,
    $core.String? busid,
    $core.int? status,
    $core.String? createdby,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
    $core.String? gender,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (type != null) result.type = type;
    if (address != null) result.address = address;
    if (email != null) result.email = email;
    if (phone != null) result.phone = phone;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (creditLimit != null) result.creditLimit = creditLimit;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (gender != null) result.gender = gender;
    return result;
  }

  SupplierP._();

  factory SupplierP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SupplierP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SupplierP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aI(5, _omitFieldNames ? '' : 'type')
    ..aOS(6, _omitFieldNames ? '' : 'address')
    ..aOS(7, _omitFieldNames ? '' : 'email')
    ..aOS(8, _omitFieldNames ? '' : 'phone')
    ..aOS(9, _omitFieldNames ? '' : 'account_uuid')
    ..aD(10, _omitFieldNames ? '' : 'creditLimit')
    ..aOS(11, _omitFieldNames ? '' : 'storeid')
    ..aOS(12, _omitFieldNames ? '' : 'busid')
    ..aI(13, _omitFieldNames ? '' : 'status')
    ..aOS(14, _omitFieldNames ? '' : 'createdby')
    ..aOS(15, _omitFieldNames ? '' : 'createdAt')
    ..aOS(16, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(17, _omitFieldNames ? '' : 'deletedAt')
    ..aOS(18, _omitFieldNames ? '' : 'gender')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SupplierP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SupplierP copyWith(void Function(SupplierP) updates) =>
      super.copyWith((message) => updates(message as SupplierP)) as SupplierP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SupplierP create() => SupplierP._();
  @$core.override
  SupplierP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SupplierP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SupplierP>(create);
  static SupplierP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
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
  $core.int get type => $_getIZ(4);
  @$pb.TagNumber(5)
  set type($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasType() => $_has(4);
  @$pb.TagNumber(5)
  void clearType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get address => $_getSZ(5);
  @$pb.TagNumber(6)
  set address($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAddress() => $_has(5);
  @$pb.TagNumber(6)
  void clearAddress() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get email => $_getSZ(6);
  @$pb.TagNumber(7)
  set email($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEmail() => $_has(6);
  @$pb.TagNumber(7)
  void clearEmail() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get phone => $_getSZ(7);
  @$pb.TagNumber(8)
  set phone($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPhone() => $_has(7);
  @$pb.TagNumber(8)
  void clearPhone() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get accountUuid => $_getSZ(8);
  @$pb.TagNumber(9)
  set accountUuid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAccountUuid() => $_has(8);
  @$pb.TagNumber(9)
  void clearAccountUuid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get creditLimit => $_getN(9);
  @$pb.TagNumber(10)
  set creditLimit($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCreditLimit() => $_has(9);
  @$pb.TagNumber(10)
  void clearCreditLimit() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get storeid => $_getSZ(10);
  @$pb.TagNumber(11)
  set storeid($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStoreid() => $_has(10);
  @$pb.TagNumber(11)
  void clearStoreid() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get busid => $_getSZ(11);
  @$pb.TagNumber(12)
  set busid($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasBusid() => $_has(11);
  @$pb.TagNumber(12)
  void clearBusid() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get status => $_getIZ(12);
  @$pb.TagNumber(13)
  set status($core.int value) => $_setSignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasStatus() => $_has(12);
  @$pb.TagNumber(13)
  void clearStatus() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get createdby => $_getSZ(13);
  @$pb.TagNumber(14)
  set createdby($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCreatedby() => $_has(13);
  @$pb.TagNumber(14)
  void clearCreatedby() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get createdAt => $_getSZ(14);
  @$pb.TagNumber(15)
  set createdAt($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCreatedAt() => $_has(14);
  @$pb.TagNumber(15)
  void clearCreatedAt() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get updatedAt => $_getSZ(15);
  @$pb.TagNumber(16)
  set updatedAt($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasUpdatedAt() => $_has(15);
  @$pb.TagNumber(16)
  void clearUpdatedAt() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get deletedAt => $_getSZ(16);
  @$pb.TagNumber(17)
  set deletedAt($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasDeletedAt() => $_has(16);
  @$pb.TagNumber(17)
  void clearDeletedAt() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get gender => $_getSZ(17);
  @$pb.TagNumber(18)
  set gender($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasGender() => $_has(17);
  @$pb.TagNumber(18)
  void clearGender() => $_clearField(18);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
