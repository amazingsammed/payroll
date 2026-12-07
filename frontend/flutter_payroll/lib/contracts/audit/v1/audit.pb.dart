// This is a generated file - do not edit.
//
// Generated from audit/v1/audit.proto.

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

class AuditLog extends $pb.GeneratedMessage {
  factory AuditLog({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? userId,
    $fixnum.Int64? employeeId,
    $core.String? module,
    $core.String? action,
    $core.String? auditableType,
    $fixnum.Int64? auditableId,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? oldValues,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? newValues,
    $core.String? ipAddress,
    $core.String? source,
    $core.String? createdAt,
  }) {
    final result = AuditLog._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (userId != null) result.userId = userId;
    if (employeeId != null) result.employeeId = employeeId;
    if (module != null) result.module = module;
    if (action != null) result.action = action;
    if (auditableType != null) result.auditableType = auditableType;
    if (auditableId != null) result.auditableId = auditableId;
    if (oldValues != null) result.oldValues.addEntries(oldValues);
    if (newValues != null) result.newValues.addEntries(newValues);
    if (ipAddress != null) result.ipAddress = ipAddress;
    if (source != null) result.source = source;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  AuditLog._();

  factory AuditLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuditLog()..mergeFromBuffer(data, registry);
  factory AuditLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AuditLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AuditLog',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.audit.v1'),
      createEmptyInstance: AuditLog.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'userId')
    ..aInt64(4, _omitFieldNames ? '' : 'employeeId')
    ..aOS(5, _omitFieldNames ? '' : 'module')
    ..aOS(6, _omitFieldNames ? '' : 'action')
    ..aOS(7, _omitFieldNames ? '' : 'auditableType')
    ..aInt64(8, _omitFieldNames ? '' : 'auditableId')
    ..m<$core.String, $core.String>(9, _omitFieldNames ? '' : 'oldValues',
        entryClassName: 'AuditLog.OldValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.audit.v1'))
    ..m<$core.String, $core.String>(10, _omitFieldNames ? '' : 'newValues',
        entryClassName: 'AuditLog.NewValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.audit.v1'))
    ..aOS(11, _omitFieldNames ? '' : 'ipAddress')
    ..aOS(12, _omitFieldNames ? '' : 'source')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuditLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AuditLog copyWith(void Function(AuditLog) updates) =>
      super.copyWith((message) => updates(message as AuditLog)) as AuditLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AuditLog() / AuditLog.new instead')
  static AuditLog create() => AuditLog._();
  static $pb.GeneratedMessage $_createMessage() => AuditLog._();
  @$core.override
  AuditLog createEmptyInstance() => AuditLog._();
  @$core.pragma('dart2js:noInline')
  static AuditLog getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AuditLog>(AuditLog.$_createMessage);
  static AuditLog? _defaultInstance;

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
  $fixnum.Int64 get userId => $_getI64(2);
  @$pb.TagNumber(3)
  set userId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get employeeId => $_getI64(3);
  @$pb.TagNumber(4)
  set employeeId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployeeId() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployeeId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get module => $_getSZ(4);
  @$pb.TagNumber(5)
  set module($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModule() => $_has(4);
  @$pb.TagNumber(5)
  void clearModule() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get action => $_getSZ(5);
  @$pb.TagNumber(6)
  set action($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAction() => $_has(5);
  @$pb.TagNumber(6)
  void clearAction() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get auditableType => $_getSZ(6);
  @$pb.TagNumber(7)
  set auditableType($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAuditableType() => $_has(6);
  @$pb.TagNumber(7)
  void clearAuditableType() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get auditableId => $_getI64(7);
  @$pb.TagNumber(8)
  set auditableId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAuditableId() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuditableId() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbMap<$core.String, $core.String> get oldValues => $_getMap(8);

  @$pb.TagNumber(10)
  $pb.PbMap<$core.String, $core.String> get newValues => $_getMap(9);

  @$pb.TagNumber(11)
  $core.String get ipAddress => $_getSZ(10);
  @$pb.TagNumber(11)
  set ipAddress($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIpAddress() => $_has(10);
  @$pb.TagNumber(11)
  void clearIpAddress() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get source => $_getSZ(11);
  @$pb.TagNumber(12)
  set source($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSource() => $_has(11);
  @$pb.TagNumber(12)
  void clearSource() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(12);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);
}

class ApprovalRequest extends $pb.GeneratedMessage {
  factory ApprovalRequest({
    $fixnum.Int64? id,
    $core.String? approvableType,
    $fixnum.Int64? approvableId,
    $core.String? status,
    $core.int? currentLevel,
    $fixnum.Int64? requestedBy,
    $core.Iterable<ApprovalAction>? actions,
  }) {
    final result = ApprovalRequest._();
    if (id != null) result.id = id;
    if (approvableType != null) result.approvableType = approvableType;
    if (approvableId != null) result.approvableId = approvableId;
    if (status != null) result.status = status;
    if (currentLevel != null) result.currentLevel = currentLevel;
    if (requestedBy != null) result.requestedBy = requestedBy;
    if (actions != null) result.actions.addAll(actions);
    return result;
  }

  ApprovalRequest._();

  factory ApprovalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequest()..mergeFromBuffer(data, registry);
  factory ApprovalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.audit.v1'),
      createEmptyInstance: ApprovalRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'approvableType')
    ..aInt64(3, _omitFieldNames ? '' : 'approvableId')
    ..aOS(4, _omitFieldNames ? '' : 'status')
    ..aI(5, _omitFieldNames ? '' : 'currentLevel')
    ..aInt64(6, _omitFieldNames ? '' : 'requestedBy')
    ..pPM<ApprovalAction>(7, _omitFieldNames ? '' : 'actions',
        subBuilder: ApprovalAction.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequest copyWith(void Function(ApprovalRequest) updates) =>
      super.copyWith((message) => updates(message as ApprovalRequest))
          as ApprovalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalRequest() / ApprovalRequest.new instead')
  static ApprovalRequest create() => ApprovalRequest._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalRequest._();
  @$core.override
  ApprovalRequest createEmptyInstance() => ApprovalRequest._();
  @$core.pragma('dart2js:noInline')
  static ApprovalRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalRequest>(
          ApprovalRequest.$_createMessage);
  static ApprovalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get approvableType => $_getSZ(1);
  @$pb.TagNumber(2)
  set approvableType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApprovableType() => $_has(1);
  @$pb.TagNumber(2)
  void clearApprovableType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get approvableId => $_getI64(2);
  @$pb.TagNumber(3)
  set approvableId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasApprovableId() => $_has(2);
  @$pb.TagNumber(3)
  void clearApprovableId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get status => $_getSZ(3);
  @$pb.TagNumber(4)
  set status($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get currentLevel => $_getIZ(4);
  @$pb.TagNumber(5)
  set currentLevel($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCurrentLevel() => $_has(4);
  @$pb.TagNumber(5)
  void clearCurrentLevel() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get requestedBy => $_getI64(5);
  @$pb.TagNumber(6)
  set requestedBy($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRequestedBy() => $_has(5);
  @$pb.TagNumber(6)
  void clearRequestedBy() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<ApprovalAction> get actions => $_getList(6);
}

class ApprovalAction extends $pb.GeneratedMessage {
  factory ApprovalAction({
    $fixnum.Int64? id,
    $core.int? level,
    $fixnum.Int64? actorId,
    $core.String? action,
    $core.String? comments,
    $core.String? actedAt,
  }) {
    final result = ApprovalAction._();
    if (id != null) result.id = id;
    if (level != null) result.level = level;
    if (actorId != null) result.actorId = actorId;
    if (action != null) result.action = action;
    if (comments != null) result.comments = comments;
    if (actedAt != null) result.actedAt = actedAt;
    return result;
  }

  ApprovalAction._();

  factory ApprovalAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalAction()..mergeFromBuffer(data, registry);
  factory ApprovalAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalAction',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.audit.v1'),
      createEmptyInstance: ApprovalAction.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'level')
    ..aInt64(3, _omitFieldNames ? '' : 'actorId')
    ..aOS(4, _omitFieldNames ? '' : 'action')
    ..aOS(5, _omitFieldNames ? '' : 'comments')
    ..aOS(6, _omitFieldNames ? '' : 'actedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalAction copyWith(void Function(ApprovalAction) updates) =>
      super.copyWith((message) => updates(message as ApprovalAction))
          as ApprovalAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalAction() / ApprovalAction.new instead')
  static ApprovalAction create() => ApprovalAction._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalAction._();
  @$core.override
  ApprovalAction createEmptyInstance() => ApprovalAction._();
  @$core.pragma('dart2js:noInline')
  static ApprovalAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalAction>(
          ApprovalAction.$_createMessage);
  static ApprovalAction? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get level => $_getIZ(1);
  @$pb.TagNumber(2)
  set level($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLevel() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get actorId => $_getI64(2);
  @$pb.TagNumber(3)
  set actorId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasActorId() => $_has(2);
  @$pb.TagNumber(3)
  void clearActorId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get action => $_getSZ(3);
  @$pb.TagNumber(4)
  set action($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearAction() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get comments => $_getSZ(4);
  @$pb.TagNumber(5)
  set comments($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasComments() => $_has(4);
  @$pb.TagNumber(5)
  void clearComments() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get actedAt => $_getSZ(5);
  @$pb.TagNumber(6)
  set actedAt($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasActedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearActedAt() => $_clearField(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
