// This is a generated file - do not edit.
//
// Generated from value_labels.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ValueLabelsP extends $pb.GeneratedMessage {
  factory ValueLabelsP({
    $core.int? id,
    $core.String? code,
    $core.String? name,
    $core.String? desc,
    $core.String? createdby,
    $core.String? storeid,
    $core.String? busid,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (desc != null) result.desc = desc;
    if (createdby != null) result.createdby = createdby;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    return result;
  }

  ValueLabelsP._();

  factory ValueLabelsP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ValueLabelsP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ValueLabelsP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..aOS(6, _omitFieldNames ? '' : 'desc')
    ..aOS(7, _omitFieldNames ? '' : 'createdby')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ValueLabelsP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ValueLabelsP copyWith(void Function(ValueLabelsP) updates) =>
      super.copyWith((message) => updates(message as ValueLabelsP))
          as ValueLabelsP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ValueLabelsP create() => ValueLabelsP._();
  @$core.override
  ValueLabelsP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ValueLabelsP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ValueLabelsP>(create);
  static ValueLabelsP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(4)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(4)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(4)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(4)
  void clearCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get desc => $_getSZ(3);
  @$pb.TagNumber(6)
  set desc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(6)
  $core.bool hasDesc() => $_has(3);
  @$pb.TagNumber(6)
  void clearDesc() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get createdby => $_getSZ(4);
  @$pb.TagNumber(7)
  set createdby($core.String value) => $_setString(4, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedby() => $_has(4);
  @$pb.TagNumber(7)
  void clearCreatedby() => $_clearField(7);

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

class FormulaeP extends $pb.GeneratedMessage {
  factory FormulaeP({
    $core.int? id,
    $core.String? code,
    $core.String? formulae,
    $core.String? createdby,
    $core.String? storeid,
    $core.String? busid,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (formulae != null) result.formulae = formulae;
    if (createdby != null) result.createdby = createdby;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    return result;
  }

  FormulaeP._();

  factory FormulaeP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FormulaeP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FormulaeP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'formulae')
    ..aOS(7, _omitFieldNames ? '' : 'createdby')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FormulaeP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FormulaeP copyWith(void Function(FormulaeP) updates) =>
      super.copyWith((message) => updates(message as FormulaeP)) as FormulaeP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FormulaeP create() => FormulaeP._();
  @$core.override
  FormulaeP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static FormulaeP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FormulaeP>(create);
  static FormulaeP? _defaultInstance;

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
  $core.String get formulae => $_getSZ(2);
  @$pb.TagNumber(3)
  set formulae($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFormulae() => $_has(2);
  @$pb.TagNumber(3)
  void clearFormulae() => $_clearField(3);

  @$pb.TagNumber(7)
  $core.String get createdby => $_getSZ(3);
  @$pb.TagNumber(7)
  set createdby($core.String value) => $_setString(3, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedby() => $_has(3);
  @$pb.TagNumber(7)
  void clearCreatedby() => $_clearField(7);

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
}

class FormValuesP extends $pb.GeneratedMessage {
  factory FormValuesP({
    $core.int? id,
    $core.String? formCode,
    $core.int? index,
    $core.String? valueCode,
    $core.String? formulaeCode,
    $core.String? accountUuid,
    $core.String? createdby,
    $core.String? storeid,
    $core.String? busid,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (formCode != null) result.formCode = formCode;
    if (index != null) result.index = index;
    if (valueCode != null) result.valueCode = valueCode;
    if (formulaeCode != null) result.formulaeCode = formulaeCode;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (createdby != null) result.createdby = createdby;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    return result;
  }

  FormValuesP._();

  factory FormValuesP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FormValuesP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FormValuesP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'form_code', protoName: 'formCode')
    ..aI(3, _omitFieldNames ? '' : 'index')
    ..aOS(4, _omitFieldNames ? '' : 'value_code', protoName: 'valueCode')
    ..aOS(5, _omitFieldNames ? '' : 'formulae_code', protoName: 'formulaeCode')
    ..aOS(6, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(7, _omitFieldNames ? '' : 'createdby')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FormValuesP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FormValuesP copyWith(void Function(FormValuesP) updates) =>
      super.copyWith((message) => updates(message as FormValuesP))
          as FormValuesP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FormValuesP create() => FormValuesP._();
  @$core.override
  FormValuesP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static FormValuesP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FormValuesP>(create);
  static FormValuesP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get formCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set formCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFormCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearFormCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get index => $_getIZ(2);
  @$pb.TagNumber(3)
  set index($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearIndex() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get valueCode => $_getSZ(3);
  @$pb.TagNumber(4)
  set valueCode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasValueCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearValueCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get formulaeCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set formulaeCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFormulaeCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearFormulaeCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get accountUuid => $_getSZ(5);
  @$pb.TagNumber(6)
  set accountUuid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAccountUuid() => $_has(5);
  @$pb.TagNumber(6)
  void clearAccountUuid() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get createdby => $_getSZ(6);
  @$pb.TagNumber(7)
  set createdby($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedby() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedby() => $_clearField(7);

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
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
