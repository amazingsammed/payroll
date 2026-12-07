// This is a generated file - do not edit.
//
// Generated from import_export/v1/data.proto.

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

class ImportBatch extends $pb.GeneratedMessage {
  factory ImportBatch({
    $fixnum.Int64? id,
    $core.String? type,
    $core.String? originalFilename,
    $core.String? status,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? mapping,
    $core.int? rowsTotal,
    $core.int? rowsValid,
    $core.int? rowsFailed,
    $core.int? rowsImported,
    $core.String? createdAt,
  }) {
    final result = ImportBatch._();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (originalFilename != null) result.originalFilename = originalFilename;
    if (status != null) result.status = status;
    if (mapping != null) result.mapping.addEntries(mapping);
    if (rowsTotal != null) result.rowsTotal = rowsTotal;
    if (rowsValid != null) result.rowsValid = rowsValid;
    if (rowsFailed != null) result.rowsFailed = rowsFailed;
    if (rowsImported != null) result.rowsImported = rowsImported;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  ImportBatch._();

  factory ImportBatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportBatch()..mergeFromBuffer(data, registry);
  factory ImportBatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportBatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportBatch',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ImportBatch.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'type')
    ..aOS(3, _omitFieldNames ? '' : 'originalFilename')
    ..aOS(4, _omitFieldNames ? '' : 'status')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'mapping',
        entryClassName: 'ImportBatch.MappingEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.data.v1'))
    ..aI(6, _omitFieldNames ? '' : 'rowsTotal')
    ..aI(7, _omitFieldNames ? '' : 'rowsValid')
    ..aI(8, _omitFieldNames ? '' : 'rowsFailed')
    ..aI(9, _omitFieldNames ? '' : 'rowsImported')
    ..aOS(10, _omitFieldNames ? '' : 'createdAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportBatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportBatch copyWith(void Function(ImportBatch) updates) =>
      super.copyWith((message) => updates(message as ImportBatch))
          as ImportBatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ImportBatch() / ImportBatch.new instead')
  static ImportBatch create() => ImportBatch._();
  static $pb.GeneratedMessage $_createMessage() => ImportBatch._();
  @$core.override
  ImportBatch createEmptyInstance() => ImportBatch._();
  @$core.pragma('dart2js:noInline')
  static ImportBatch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImportBatch>(
          ImportBatch.$_createMessage);
  static ImportBatch? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get type => $_getSZ(1);
  @$pb.TagNumber(2)
  set type($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get originalFilename => $_getSZ(2);
  @$pb.TagNumber(3)
  set originalFilename($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOriginalFilename() => $_has(2);
  @$pb.TagNumber(3)
  void clearOriginalFilename() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get status => $_getSZ(3);
  @$pb.TagNumber(4)
  set status($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get mapping => $_getMap(4);

  @$pb.TagNumber(6)
  $core.int get rowsTotal => $_getIZ(5);
  @$pb.TagNumber(6)
  set rowsTotal($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRowsTotal() => $_has(5);
  @$pb.TagNumber(6)
  void clearRowsTotal() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get rowsValid => $_getIZ(6);
  @$pb.TagNumber(7)
  set rowsValid($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRowsValid() => $_has(6);
  @$pb.TagNumber(7)
  void clearRowsValid() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get rowsFailed => $_getIZ(7);
  @$pb.TagNumber(8)
  set rowsFailed($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRowsFailed() => $_has(7);
  @$pb.TagNumber(8)
  void clearRowsFailed() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get rowsImported => $_getIZ(8);
  @$pb.TagNumber(9)
  set rowsImported($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRowsImported() => $_has(8);
  @$pb.TagNumber(9)
  void clearRowsImported() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get createdAt => $_getSZ(9);
  @$pb.TagNumber(10)
  set createdAt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCreatedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearCreatedAt() => $_clearField(10);
}

class ImportPreview extends $pb.GeneratedMessage {
  factory ImportPreview({
    ImportBatch? batch,
    $core.Iterable<ImportRowPreview>? preview,
    $core.Iterable<ImportRowError>? errors,
  }) {
    final result = ImportPreview._();
    if (batch != null) result.batch = batch;
    if (preview != null) result.preview.addAll(preview);
    if (errors != null) result.errors.addAll(errors);
    return result;
  }

  ImportPreview._();

  factory ImportPreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportPreview()..mergeFromBuffer(data, registry);
  factory ImportPreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportPreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportPreview',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ImportPreview.$_createMessage)
    ..aOM<ImportBatch>(1, _omitFieldNames ? '' : 'batch',
        subBuilder: ImportBatch.$_createMessage)
    ..pPM<ImportRowPreview>(2, _omitFieldNames ? '' : 'preview',
        subBuilder: ImportRowPreview.$_createMessage)
    ..pPM<ImportRowError>(3, _omitFieldNames ? '' : 'errors',
        subBuilder: ImportRowError.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportPreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportPreview copyWith(void Function(ImportPreview) updates) =>
      super.copyWith((message) => updates(message as ImportPreview))
          as ImportPreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ImportPreview() / ImportPreview.new instead')
  static ImportPreview create() => ImportPreview._();
  static $pb.GeneratedMessage $_createMessage() => ImportPreview._();
  @$core.override
  ImportPreview createEmptyInstance() => ImportPreview._();
  @$core.pragma('dart2js:noInline')
  static ImportPreview getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImportPreview>(
          ImportPreview.$_createMessage);
  static ImportPreview? _defaultInstance;

  @$pb.TagNumber(1)
  ImportBatch get batch => $_getN(0);
  @$pb.TagNumber(1)
  set batch(ImportBatch value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBatch() => $_has(0);
  @$pb.TagNumber(1)
  void clearBatch() => $_clearField(1);
  @$pb.TagNumber(1)
  ImportBatch ensureBatch() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ImportRowPreview> get preview => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<ImportRowError> get errors => $_getList(2);
}

class ImportRowPreview extends $pb.GeneratedMessage {
  factory ImportRowPreview({
    $core.int? rowNumber,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? values,
  }) {
    final result = ImportRowPreview._();
    if (rowNumber != null) result.rowNumber = rowNumber;
    if (values != null) result.values.addEntries(values);
    return result;
  }

  ImportRowPreview._();

  factory ImportRowPreview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportRowPreview()..mergeFromBuffer(data, registry);
  factory ImportRowPreview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportRowPreview()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportRowPreview',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ImportRowPreview.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'rowNumber')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'values',
        entryClassName: 'ImportRowPreview.ValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.data.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportRowPreview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportRowPreview copyWith(void Function(ImportRowPreview) updates) =>
      super.copyWith((message) => updates(message as ImportRowPreview))
          as ImportRowPreview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ImportRowPreview() / ImportRowPreview.new instead')
  static ImportRowPreview create() => ImportRowPreview._();
  static $pb.GeneratedMessage $_createMessage() => ImportRowPreview._();
  @$core.override
  ImportRowPreview createEmptyInstance() => ImportRowPreview._();
  @$core.pragma('dart2js:noInline')
  static ImportRowPreview getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImportRowPreview>(
          ImportRowPreview.$_createMessage);
  static ImportRowPreview? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get rowNumber => $_getIZ(0);
  @$pb.TagNumber(1)
  set rowNumber($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRowNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearRowNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbMap<$core.String, $core.String> get values => $_getMap(1);
}

class ImportRowError extends $pb.GeneratedMessage {
  factory ImportRowError({
    $core.int? rowNumber,
    $core.String? column,
    $core.String? message,
  }) {
    final result = ImportRowError._();
    if (rowNumber != null) result.rowNumber = rowNumber;
    if (column != null) result.column = column;
    if (message != null) result.message = message;
    return result;
  }

  ImportRowError._();

  factory ImportRowError.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportRowError()..mergeFromBuffer(data, registry);
  factory ImportRowError.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ImportRowError()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportRowError',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ImportRowError.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'rowNumber')
    ..aOS(2, _omitFieldNames ? '' : 'column')
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportRowError clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportRowError copyWith(void Function(ImportRowError) updates) =>
      super.copyWith((message) => updates(message as ImportRowError))
          as ImportRowError;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ImportRowError() / ImportRowError.new instead')
  static ImportRowError create() => ImportRowError._();
  static $pb.GeneratedMessage $_createMessage() => ImportRowError._();
  @$core.override
  ImportRowError createEmptyInstance() => ImportRowError._();
  @$core.pragma('dart2js:noInline')
  static ImportRowError getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImportRowError>(
          ImportRowError.$_createMessage);
  static ImportRowError? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get rowNumber => $_getIZ(0);
  @$pb.TagNumber(1)
  set rowNumber($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRowNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearRowNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get column => $_getSZ(1);
  @$pb.TagNumber(2)
  set column($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasColumn() => $_has(1);
  @$pb.TagNumber(2)
  void clearColumn() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);
}

class ExportJob extends $pb.GeneratedMessage {
  factory ExportJob({
    $fixnum.Int64? id,
    $core.String? type,
    $core.String? format,
    $core.String? status,
    $core.String? filePath,
    $fixnum.Int64? rowCount,
    $core.String? createdAt,
  }) {
    final result = ExportJob._();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (format != null) result.format = format;
    if (status != null) result.status = status;
    if (filePath != null) result.filePath = filePath;
    if (rowCount != null) result.rowCount = rowCount;
    if (createdAt != null) result.createdAt = createdAt;
    return result;
  }

  ExportJob._();

  factory ExportJob.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportJob()..mergeFromBuffer(data, registry);
  factory ExportJob.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportJob()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportJob',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ExportJob.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'type')
    ..aOS(3, _omitFieldNames ? '' : 'format')
    ..aOS(4, _omitFieldNames ? '' : 'status')
    ..aOS(5, _omitFieldNames ? '' : 'filePath')
    ..aInt64(6, _omitFieldNames ? '' : 'rowCount')
    ..aOS(7, _omitFieldNames ? '' : 'createdAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportJob clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportJob copyWith(void Function(ExportJob) updates) =>
      super.copyWith((message) => updates(message as ExportJob)) as ExportJob;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExportJob() / ExportJob.new instead')
  static ExportJob create() => ExportJob._();
  static $pb.GeneratedMessage $_createMessage() => ExportJob._();
  @$core.override
  ExportJob createEmptyInstance() => ExportJob._();
  @$core.pragma('dart2js:noInline')
  static ExportJob getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExportJob>(ExportJob.$_createMessage);
  static ExportJob? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get type => $_getSZ(1);
  @$pb.TagNumber(2)
  set type($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get format => $_getSZ(2);
  @$pb.TagNumber(3)
  set format($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFormat() => $_has(2);
  @$pb.TagNumber(3)
  void clearFormat() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get status => $_getSZ(3);
  @$pb.TagNumber(4)
  set status($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get filePath => $_getSZ(4);
  @$pb.TagNumber(5)
  set filePath($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFilePath() => $_has(4);
  @$pb.TagNumber(5)
  void clearFilePath() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get rowCount => $_getI64(5);
  @$pb.TagNumber(6)
  set rowCount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRowCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearRowCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get createdAt => $_getSZ(6);
  @$pb.TagNumber(7)
  set createdAt($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedAt() => $_clearField(7);
}

class ExportTemplate extends $pb.GeneratedMessage {
  factory ExportTemplate({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? type,
    $core.Iterable<$core.String>? columns,
    $core.String? schedule,
  }) {
    final result = ExportTemplate._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (type != null) result.type = type;
    if (columns != null) result.columns.addAll(columns);
    if (schedule != null) result.schedule = schedule;
    return result;
  }

  ExportTemplate._();

  factory ExportTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTemplate()..mergeFromBuffer(data, registry);
  factory ExportTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExportTemplate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExportTemplate',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.data.v1'),
      createEmptyInstance: ExportTemplate.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'type')
    ..pPS(4, _omitFieldNames ? '' : 'columns')
    ..aOS(5, _omitFieldNames ? '' : 'schedule')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTemplate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExportTemplate copyWith(void Function(ExportTemplate) updates) =>
      super.copyWith((message) => updates(message as ExportTemplate))
          as ExportTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExportTemplate() / ExportTemplate.new instead')
  static ExportTemplate create() => ExportTemplate._();
  static $pb.GeneratedMessage $_createMessage() => ExportTemplate._();
  @$core.override
  ExportTemplate createEmptyInstance() => ExportTemplate._();
  @$core.pragma('dart2js:noInline')
  static ExportTemplate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ExportTemplate>(
          ExportTemplate.$_createMessage);
  static ExportTemplate? _defaultInstance;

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
  $core.String get type => $_getSZ(2);
  @$pb.TagNumber(3)
  set type($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get columns => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get schedule => $_getSZ(4);
  @$pb.TagNumber(5)
  set schedule($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSchedule() => $_has(4);
  @$pb.TagNumber(5)
  void clearSchedule() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
