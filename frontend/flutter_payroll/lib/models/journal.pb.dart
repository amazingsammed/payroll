// This is a generated file - do not edit.
//
// Generated from journal.proto.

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

class JournalP extends $pb.GeneratedMessage {
  factory JournalP({
    $fixnum.Int64? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $fixnum.Int64? number,
    $core.String? type,
    $core.String? source,
    $core.String? storeid,
    $core.Iterable<JournalLineP>? journalLines,
    $core.Iterable<JournalAnalysisP>? analysis,
    $core.double? amount,
    $core.String? reference,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (desc != null) result.desc = desc;
    if (number != null) result.number = number;
    if (type != null) result.type = type;
    if (source != null) result.source = source;
    if (storeid != null) result.storeid = storeid;
    if (journalLines != null) result.journalLines.addAll(journalLines);
    if (analysis != null) result.analysis.addAll(analysis);
    if (amount != null) result.amount = amount;
    if (reference != null) result.reference = reference;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    return result;
  }

  JournalP._();

  factory JournalP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JournalP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JournalP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aInt64(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'type')
    ..aOS(7, _omitFieldNames ? '' : 'source')
    ..aOS(8, _omitFieldNames ? '' : 'storeid')
    ..pPM<JournalLineP>(9, _omitFieldNames ? '' : 'journalLines',
        protoName: 'journalLines', subBuilder: JournalLineP.create)
    ..pPM<JournalAnalysisP>(10, _omitFieldNames ? '' : 'analysis',
        subBuilder: JournalAnalysisP.create)
    ..aD(11, _omitFieldNames ? '' : 'amount')
    ..aOS(12, _omitFieldNames ? '' : 'reference')
    ..aOS(13, _omitFieldNames ? '' : 'createdby')
    ..aOS(14, _omitFieldNames ? '' : 'busid')
    ..aI(15, _omitFieldNames ? '' : 'status')
    ..aOS(16, _omitFieldNames ? '' : 'createdAt')
    ..aOS(17, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(18, _omitFieldNames ? '' : 'deletedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalP copyWith(void Function(JournalP) updates) =>
      super.copyWith((message) => updates(message as JournalP)) as JournalP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JournalP create() => JournalP._();
  @$core.override
  JournalP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static JournalP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JournalP>(create);
  static JournalP? _defaultInstance;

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
  $core.String get date => $_getSZ(2);
  @$pb.TagNumber(3)
  set date($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get desc => $_getSZ(3);
  @$pb.TagNumber(4)
  set desc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDesc() => $_has(3);
  @$pb.TagNumber(4)
  void clearDesc() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get number => $_getI64(4);
  @$pb.TagNumber(5)
  set number($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNumber() => $_has(4);
  @$pb.TagNumber(5)
  void clearNumber() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get type => $_getSZ(5);
  @$pb.TagNumber(6)
  set type($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get source => $_getSZ(6);
  @$pb.TagNumber(7)
  set source($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSource() => $_has(6);
  @$pb.TagNumber(7)
  void clearSource() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get storeid => $_getSZ(7);
  @$pb.TagNumber(8)
  set storeid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStoreid() => $_has(7);
  @$pb.TagNumber(8)
  void clearStoreid() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<JournalLineP> get journalLines => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<JournalAnalysisP> get analysis => $_getList(9);

  @$pb.TagNumber(11)
  $core.double get amount => $_getN(10);
  @$pb.TagNumber(11)
  set amount($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAmount() => $_has(10);
  @$pb.TagNumber(11)
  void clearAmount() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get reference => $_getSZ(11);
  @$pb.TagNumber(12)
  set reference($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasReference() => $_has(11);
  @$pb.TagNumber(12)
  void clearReference() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdby => $_getSZ(12);
  @$pb.TagNumber(13)
  set createdby($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedby() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedby() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get busid => $_getSZ(13);
  @$pb.TagNumber(14)
  set busid($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasBusid() => $_has(13);
  @$pb.TagNumber(14)
  void clearBusid() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get status => $_getIZ(14);
  @$pb.TagNumber(15)
  set status($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasStatus() => $_has(14);
  @$pb.TagNumber(15)
  void clearStatus() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get createdAt => $_getSZ(15);
  @$pb.TagNumber(16)
  set createdAt($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasCreatedAt() => $_has(15);
  @$pb.TagNumber(16)
  void clearCreatedAt() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get updatedAt => $_getSZ(16);
  @$pb.TagNumber(17)
  set updatedAt($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasUpdatedAt() => $_has(16);
  @$pb.TagNumber(17)
  void clearUpdatedAt() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get deletedAt => $_getSZ(17);
  @$pb.TagNumber(18)
  set deletedAt($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasDeletedAt() => $_has(17);
  @$pb.TagNumber(18)
  void clearDeletedAt() => $_clearField(18);
}

class JournalLineP extends $pb.GeneratedMessage {
  factory JournalLineP({
    $fixnum.Int64? id,
    $fixnum.Int64? journalId,
    $core.String? desc,
    $core.String? accountUuid,
    $core.double? amount,
    $core.int? status,
    $core.Iterable<JournalLineAnalysisP>? analysis,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (journalId != null) result.journalId = journalId;
    if (desc != null) result.desc = desc;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (amount != null) result.amount = amount;
    if (status != null) result.status = status;
    if (analysis != null) result.analysis.addAll(analysis);
    return result;
  }

  JournalLineP._();

  factory JournalLineP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JournalLineP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JournalLineP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'journalId')
    ..aOS(3, _omitFieldNames ? '' : 'desc')
    ..aOS(4, _omitFieldNames ? '' : 'account_uuid')
    ..aD(5, _omitFieldNames ? '' : 'amount')
    ..aI(6, _omitFieldNames ? '' : 'status')
    ..pPM<JournalLineAnalysisP>(7, _omitFieldNames ? '' : 'analysis',
        subBuilder: JournalLineAnalysisP.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLineP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLineP copyWith(void Function(JournalLineP) updates) =>
      super.copyWith((message) => updates(message as JournalLineP))
          as JournalLineP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JournalLineP create() => JournalLineP._();
  @$core.override
  JournalLineP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static JournalLineP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JournalLineP>(create);
  static JournalLineP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get journalId => $_getI64(1);
  @$pb.TagNumber(2)
  set journalId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJournalId() => $_has(1);
  @$pb.TagNumber(2)
  void clearJournalId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get desc => $_getSZ(2);
  @$pb.TagNumber(3)
  set desc($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDesc() => $_has(2);
  @$pb.TagNumber(3)
  void clearDesc() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get accountUuid => $_getSZ(3);
  @$pb.TagNumber(4)
  set accountUuid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountUuid() => $_has(3);
  @$pb.TagNumber(4)
  void clearAccountUuid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get amount => $_getN(4);
  @$pb.TagNumber(5)
  set amount($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearAmount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get status => $_getIZ(5);
  @$pb.TagNumber(6)
  set status($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<JournalLineAnalysisP> get analysis => $_getList(6);
}

class JournalAnalysisP extends $pb.GeneratedMessage {
  factory JournalAnalysisP({
    $core.String? dimensionUuid,
    $core.String? text,
    $core.double? number,
    $core.String? date,
    $core.String? option,
  }) {
    final result = create();
    if (dimensionUuid != null) result.dimensionUuid = dimensionUuid;
    if (text != null) result.text = text;
    if (number != null) result.number = number;
    if (date != null) result.date = date;
    if (option != null) result.option = option;
    return result;
  }

  JournalAnalysisP._();

  factory JournalAnalysisP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JournalAnalysisP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JournalAnalysisP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'dimension_uuid')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aD(3, _omitFieldNames ? '' : 'number')
    ..aOS(4, _omitFieldNames ? '' : 'date')
    ..aOS(5, _omitFieldNames ? '' : 'option')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalAnalysisP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalAnalysisP copyWith(void Function(JournalAnalysisP) updates) =>
      super.copyWith((message) => updates(message as JournalAnalysisP))
          as JournalAnalysisP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JournalAnalysisP create() => JournalAnalysisP._();
  @$core.override
  JournalAnalysisP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static JournalAnalysisP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JournalAnalysisP>(create);
  static JournalAnalysisP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dimensionUuid => $_getSZ(0);
  @$pb.TagNumber(1)
  set dimensionUuid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDimensionUuid() => $_has(0);
  @$pb.TagNumber(1)
  void clearDimensionUuid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get number => $_getN(2);
  @$pb.TagNumber(3)
  set number($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get date => $_getSZ(3);
  @$pb.TagNumber(4)
  set date($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get option => $_getSZ(4);
  @$pb.TagNumber(5)
  set option($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearOption() => $_clearField(5);
}

class JournalLineAnalysisP extends $pb.GeneratedMessage {
  factory JournalLineAnalysisP({
    $core.String? dimensionUuid,
    $core.String? text,
    $core.double? number,
    $core.String? date,
    $core.String? option,
  }) {
    final result = create();
    if (dimensionUuid != null) result.dimensionUuid = dimensionUuid;
    if (text != null) result.text = text;
    if (number != null) result.number = number;
    if (date != null) result.date = date;
    if (option != null) result.option = option;
    return result;
  }

  JournalLineAnalysisP._();

  factory JournalLineAnalysisP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JournalLineAnalysisP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JournalLineAnalysisP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'dimension_uuid')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aD(3, _omitFieldNames ? '' : 'number')
    ..aOS(4, _omitFieldNames ? '' : 'date')
    ..aOS(5, _omitFieldNames ? '' : 'option')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLineAnalysisP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLineAnalysisP copyWith(void Function(JournalLineAnalysisP) updates) =>
      super.copyWith((message) => updates(message as JournalLineAnalysisP))
          as JournalLineAnalysisP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JournalLineAnalysisP create() => JournalLineAnalysisP._();
  @$core.override
  JournalLineAnalysisP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static JournalLineAnalysisP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JournalLineAnalysisP>(create);
  static JournalLineAnalysisP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dimensionUuid => $_getSZ(0);
  @$pb.TagNumber(1)
  set dimensionUuid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDimensionUuid() => $_has(0);
  @$pb.TagNumber(1)
  void clearDimensionUuid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get number => $_getN(2);
  @$pb.TagNumber(3)
  set number($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get date => $_getSZ(3);
  @$pb.TagNumber(4)
  set date($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get option => $_getSZ(4);
  @$pb.TagNumber(5)
  set option($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearOption() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
