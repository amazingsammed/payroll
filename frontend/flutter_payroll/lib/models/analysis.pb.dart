// This is a generated file - do not edit.
//
// Generated from analysis.proto.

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

class AnalysisCodeP extends $pb.GeneratedMessage {
  factory AnalysisCodeP({
    $fixnum.Int64? id,
    $core.String? categoryCode,
    $core.String? name,
    $core.String? code,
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
    if (categoryCode != null) result.categoryCode = categoryCode;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    return result;
  }

  AnalysisCodeP._();

  factory AnalysisCodeP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AnalysisCodeP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisCodeP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'categoryCode')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aI(11, _omitFieldNames ? '' : 'status')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisCodeP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisCodeP copyWith(void Function(AnalysisCodeP) updates) =>
      super.copyWith((message) => updates(message as AnalysisCodeP))
          as AnalysisCodeP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalysisCodeP create() => AnalysisCodeP._();
  @$core.override
  AnalysisCodeP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AnalysisCodeP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalysisCodeP>(create);
  static AnalysisCodeP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get categoryCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set categoryCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCategoryCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCategoryCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get code => $_getSZ(3);
  @$pb.TagNumber(4)
  set code($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearCode() => $_clearField(4);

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
}

class AnalysisCategoryP extends $pb.GeneratedMessage {
  factory AnalysisCategoryP({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? code,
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
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    return result;
  }

  AnalysisCategoryP._();

  factory AnalysisCategoryP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AnalysisCategoryP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisCategoryP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'id', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aI(11, _omitFieldNames ? '' : 'status')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisCategoryP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisCategoryP copyWith(void Function(AnalysisCategoryP) updates) =>
      super.copyWith((message) => updates(message as AnalysisCategoryP))
          as AnalysisCategoryP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalysisCategoryP create() => AnalysisCategoryP._();
  @$core.override
  AnalysisCategoryP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AnalysisCategoryP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalysisCategoryP>(create);
  static AnalysisCategoryP? _defaultInstance;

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

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(3);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(3);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(4);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(4);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get status => $_getIZ(5);
  @$pb.TagNumber(11)
  set status($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(11)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(11)
  void clearStatus() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdby => $_getSZ(6);
  @$pb.TagNumber(12)
  set createdby($core.String value) => $_setString(6, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedby() => $_has(6);
  @$pb.TagNumber(12)
  void clearCreatedby() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(7);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(7, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(7);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updatedAt => $_getSZ(8);
  @$pb.TagNumber(14)
  set updatedAt($core.String value) => $_setString(8, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedAt() => $_has(8);
  @$pb.TagNumber(14)
  void clearUpdatedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get deletedAt => $_getSZ(9);
  @$pb.TagNumber(15)
  set deletedAt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedAt() => $_has(9);
  @$pb.TagNumber(15)
  void clearDeletedAt() => $_clearField(15);
}

enum AnalysisDimensionP_Value { text, number, date, option, flag, notSet }

class AnalysisDimensionP extends $pb.GeneratedMessage {
  factory AnalysisDimensionP({
    $core.String? uuid,
    $core.String? name,
    $core.String? module,
    $core.String? text,
    $core.double? number,
    $core.String? date,
    $core.String? option,
    $core.bool? flag,
  }) {
    final result = create();
    if (uuid != null) result.uuid = uuid;
    if (name != null) result.name = name;
    if (module != null) result.module = module;
    if (text != null) result.text = text;
    if (number != null) result.number = number;
    if (date != null) result.date = date;
    if (option != null) result.option = option;
    if (flag != null) result.flag = flag;
    return result;
  }

  AnalysisDimensionP._();

  factory AnalysisDimensionP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AnalysisDimensionP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, AnalysisDimensionP_Value>
      _AnalysisDimensionP_ValueByTag = {
    4: AnalysisDimensionP_Value.text,
    5: AnalysisDimensionP_Value.number,
    6: AnalysisDimensionP_Value.date,
    7: AnalysisDimensionP_Value.option,
    8: AnalysisDimensionP_Value.flag,
    0: AnalysisDimensionP_Value.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisDimensionP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..oo(0, [4, 5, 6, 7, 8])
    ..aOS(1, _omitFieldNames ? '' : 'uuid')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'module')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aD(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'date')
    ..aOS(7, _omitFieldNames ? '' : 'option')
    ..aOB(8, _omitFieldNames ? '' : 'flag')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimensionP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimensionP copyWith(void Function(AnalysisDimensionP) updates) =>
      super.copyWith((message) => updates(message as AnalysisDimensionP))
          as AnalysisDimensionP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalysisDimensionP create() => AnalysisDimensionP._();
  @$core.override
  AnalysisDimensionP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AnalysisDimensionP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalysisDimensionP>(create);
  static AnalysisDimensionP? _defaultInstance;

  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  AnalysisDimensionP_Value whichValue() =>
      _AnalysisDimensionP_ValueByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  void clearValue() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get uuid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uuid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUuid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUuid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get module => $_getSZ(2);
  @$pb.TagNumber(3)
  set module($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModule() => $_has(2);
  @$pb.TagNumber(3)
  void clearModule() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get number => $_getN(4);
  @$pb.TagNumber(5)
  set number($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNumber() => $_has(4);
  @$pb.TagNumber(5)
  void clearNumber() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get date => $_getSZ(5);
  @$pb.TagNumber(6)
  set date($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get option => $_getSZ(6);
  @$pb.TagNumber(7)
  set option($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOption() => $_has(6);
  @$pb.TagNumber(7)
  void clearOption() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get flag => $_getBF(7);
  @$pb.TagNumber(8)
  set flag($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFlag() => $_has(7);
  @$pb.TagNumber(8)
  void clearFlag() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
