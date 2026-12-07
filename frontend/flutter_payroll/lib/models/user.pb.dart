// This is a generated file - do not edit.
//
// Generated from user.proto.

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

class UserP extends $pb.GeneratedMessage {
  factory UserP({
    $fixnum.Int64? id,
    $core.String? userid,
    $core.String? name,
    $core.String? email,
    $core.String? password,
    $core.String? imageurl,
    $core.String? phone,
    $core.String? type,
    $core.String? storeid,
    $core.String? busid,
    $core.int? status,
    $core.String? createdby,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
    $core.String? editedBy,
    $core.String? oldpassword,
    $core.Iterable<$core.String>? permissions,
    $core.Iterable<$core.String>? roles,
    $core.String? newpassword,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (userid != null) result.userid = userid;
    if (name != null) result.name = name;
    if (email != null) result.email = email;
    if (password != null) result.password = password;
    if (imageurl != null) result.imageurl = imageurl;
    if (phone != null) result.phone = phone;
    if (type != null) result.type = type;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (editedBy != null) result.editedBy = editedBy;
    if (oldpassword != null) result.oldpassword = oldpassword;
    if (permissions != null) result.permissions.addAll(permissions);
    if (roles != null) result.roles.addAll(roles);
    if (newpassword != null) result.newpassword = newpassword;
    return result;
  }

  UserP._();

  factory UserP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UserP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'email')
    ..aOS(5, _omitFieldNames ? '' : 'password')
    ..aOS(6, _omitFieldNames ? '' : 'imageurl')
    ..aOS(7, _omitFieldNames ? '' : 'phone')
    ..aOS(8, _omitFieldNames ? '' : 'type')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aI(11, _omitFieldNames ? '' : 'status')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..aOS(16, _omitFieldNames ? '' : 'editedBy')
    ..aOS(17, _omitFieldNames ? '' : 'oldpassword')
    ..pPS(18, _omitFieldNames ? '' : 'permissions')
    ..pPS(19, _omitFieldNames ? '' : 'roles')
    ..aOS(20, _omitFieldNames ? '' : 'newpassword')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserP copyWith(void Function(UserP) updates) =>
      super.copyWith((message) => updates(message as UserP)) as UserP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserP create() => UserP._();
  @$core.override
  UserP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UserP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserP>(create);
  static UserP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get email => $_getSZ(3);
  @$pb.TagNumber(4)
  set email($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmail() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmail() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get password => $_getSZ(4);
  @$pb.TagNumber(5)
  set password($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPassword() => $_has(4);
  @$pb.TagNumber(5)
  void clearPassword() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get imageurl => $_getSZ(5);
  @$pb.TagNumber(6)
  set imageurl($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasImageurl() => $_has(5);
  @$pb.TagNumber(6)
  void clearImageurl() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get phone => $_getSZ(6);
  @$pb.TagNumber(7)
  set phone($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPhone() => $_has(6);
  @$pb.TagNumber(7)
  void clearPhone() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get type => $_getSZ(7);
  @$pb.TagNumber(8)
  set type($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasType() => $_has(7);
  @$pb.TagNumber(8)
  void clearType() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(8);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(8);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(9);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(9);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get status => $_getIZ(10);
  @$pb.TagNumber(11)
  set status($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStatus() => $_has(10);
  @$pb.TagNumber(11)
  void clearStatus() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdby => $_getSZ(11);
  @$pb.TagNumber(12)
  set createdby($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedby() => $_has(11);
  @$pb.TagNumber(12)
  void clearCreatedby() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(12);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updatedAt => $_getSZ(13);
  @$pb.TagNumber(14)
  set updatedAt($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedAt() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdatedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get deletedAt => $_getSZ(14);
  @$pb.TagNumber(15)
  set deletedAt($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedAt() => $_has(14);
  @$pb.TagNumber(15)
  void clearDeletedAt() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get editedBy => $_getSZ(15);
  @$pb.TagNumber(16)
  set editedBy($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasEditedBy() => $_has(15);
  @$pb.TagNumber(16)
  void clearEditedBy() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get oldpassword => $_getSZ(16);
  @$pb.TagNumber(17)
  set oldpassword($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasOldpassword() => $_has(16);
  @$pb.TagNumber(17)
  void clearOldpassword() => $_clearField(17);

  @$pb.TagNumber(18)
  $pb.PbList<$core.String> get permissions => $_getList(17);

  @$pb.TagNumber(19)
  $pb.PbList<$core.String> get roles => $_getList(18);

  @$pb.TagNumber(20)
  $core.String get newpassword => $_getSZ(19);
  @$pb.TagNumber(20)
  set newpassword($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasNewpassword() => $_has(19);
  @$pb.TagNumber(20)
  void clearNewpassword() => $_clearField(20);
}

class RolesP extends $pb.GeneratedMessage {
  factory RolesP({
    $fixnum.Int64? id,
    $core.String? userid,
    $core.String? name,
    $core.String? guardName,
    $core.Iterable<$core.String>? permissions,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (userid != null) result.userid = userid;
    if (name != null) result.name = name;
    if (guardName != null) result.guardName = guardName;
    if (permissions != null) result.permissions.addAll(permissions);
    return result;
  }

  RolesP._();

  factory RolesP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RolesP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RolesP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'guardName')
    ..pPS(5, _omitFieldNames ? '' : 'permissions')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RolesP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RolesP copyWith(void Function(RolesP) updates) =>
      super.copyWith((message) => updates(message as RolesP)) as RolesP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RolesP create() => RolesP._();
  @$core.override
  RolesP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RolesP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RolesP>(create);
  static RolesP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get guardName => $_getSZ(3);
  @$pb.TagNumber(4)
  set guardName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGuardName() => $_has(3);
  @$pb.TagNumber(4)
  void clearGuardName() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get permissions => $_getList(4);
}

class PermissionP extends $pb.GeneratedMessage {
  factory PermissionP({
    $fixnum.Int64? id,
    $core.String? userid,
    $core.String? name,
    $core.String? guardName,
    $core.String? moduleId,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (userid != null) result.userid = userid;
    if (name != null) result.name = name;
    if (guardName != null) result.guardName = guardName;
    if (moduleId != null) result.moduleId = moduleId;
    return result;
  }

  PermissionP._();

  factory PermissionP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PermissionP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PermissionP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'guardName')
    ..aOS(5, _omitFieldNames ? '' : 'moduleId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PermissionP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PermissionP copyWith(void Function(PermissionP) updates) =>
      super.copyWith((message) => updates(message as PermissionP))
          as PermissionP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PermissionP create() => PermissionP._();
  @$core.override
  PermissionP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PermissionP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PermissionP>(create);
  static PermissionP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get guardName => $_getSZ(3);
  @$pb.TagNumber(4)
  set guardName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGuardName() => $_has(3);
  @$pb.TagNumber(4)
  void clearGuardName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get moduleId => $_getSZ(4);
  @$pb.TagNumber(5)
  set moduleId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModuleId() => $_has(4);
  @$pb.TagNumber(5)
  void clearModuleId() => $_clearField(5);
}

class ModulesP extends $pb.GeneratedMessage {
  factory ModulesP({
    $fixnum.Int64? id,
    $core.String? userid,
    $core.String? name,
    $core.String? slug,
    $core.String? desc,
    $core.String? storeid,
    $core.String? busid,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (userid != null) result.userid = userid;
    if (name != null) result.name = name;
    if (slug != null) result.slug = slug;
    if (desc != null) result.desc = desc;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    return result;
  }

  ModulesP._();

  factory ModulesP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ModulesP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModulesP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'slug')
    ..aOS(5, _omitFieldNames ? '' : 'desc')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModulesP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModulesP copyWith(void Function(ModulesP) updates) =>
      super.copyWith((message) => updates(message as ModulesP)) as ModulesP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ModulesP create() => ModulesP._();
  @$core.override
  ModulesP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ModulesP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModulesP>(create);
  static ModulesP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get slug => $_getSZ(3);
  @$pb.TagNumber(4)
  set slug($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSlug() => $_has(3);
  @$pb.TagNumber(4)
  void clearSlug() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get desc => $_getSZ(4);
  @$pb.TagNumber(5)
  set desc($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDesc() => $_has(4);
  @$pb.TagNumber(5)
  void clearDesc() => $_clearField(5);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(5);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(5);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(6);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(6);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
