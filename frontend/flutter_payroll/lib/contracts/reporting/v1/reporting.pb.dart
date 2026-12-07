// This is a generated file - do not edit.
//
// Generated from reporting/v1/reporting.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../common/v1/common.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ReportRequest extends $pb.GeneratedMessage {
  factory ReportRequest({
    $core.String? reportCode,
    $core.String? fromDate,
    $core.String? toDate,
    $fixnum.Int64? payrollRunId,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? branchId,
    $fixnum.Int64? departmentId,
    $fixnum.Int64? costCentreId,
    $fixnum.Int64? projectId,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? payrollGroupId,
    $core.String? employeeCategory,
    $fixnum.Int64? analysisDimensionId,
    $core.String? format,
  }) {
    final result = ReportRequest._();
    if (reportCode != null) result.reportCode = reportCode;
    if (fromDate != null) result.fromDate = fromDate;
    if (toDate != null) result.toDate = toDate;
    if (payrollRunId != null) result.payrollRunId = payrollRunId;
    if (organizationId != null) result.organizationId = organizationId;
    if (branchId != null) result.branchId = branchId;
    if (departmentId != null) result.departmentId = departmentId;
    if (costCentreId != null) result.costCentreId = costCentreId;
    if (projectId != null) result.projectId = projectId;
    if (employeeId != null) result.employeeId = employeeId;
    if (payrollGroupId != null) result.payrollGroupId = payrollGroupId;
    if (employeeCategory != null) result.employeeCategory = employeeCategory;
    if (analysisDimensionId != null)
      result.analysisDimensionId = analysisDimensionId;
    if (format != null) result.format = format;
    return result;
  }

  ReportRequest._();

  factory ReportRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportRequest()..mergeFromBuffer(data, registry);
  factory ReportRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: ReportRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'reportCode')
    ..aOS(2, _omitFieldNames ? '' : 'fromDate')
    ..aOS(3, _omitFieldNames ? '' : 'toDate')
    ..aInt64(4, _omitFieldNames ? '' : 'payrollRunId')
    ..aInt64(5, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(6, _omitFieldNames ? '' : 'branchId')
    ..aInt64(7, _omitFieldNames ? '' : 'departmentId')
    ..aInt64(8, _omitFieldNames ? '' : 'costCentreId')
    ..aInt64(9, _omitFieldNames ? '' : 'projectId')
    ..aInt64(10, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(11, _omitFieldNames ? '' : 'payrollGroupId')
    ..aOS(12, _omitFieldNames ? '' : 'employeeCategory')
    ..aInt64(13, _omitFieldNames ? '' : 'analysisDimensionId')
    ..aOS(14, _omitFieldNames ? '' : 'format')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportRequest copyWith(void Function(ReportRequest) updates) =>
      super.copyWith((message) => updates(message as ReportRequest))
          as ReportRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportRequest() / ReportRequest.new instead')
  static ReportRequest create() => ReportRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReportRequest._();
  @$core.override
  ReportRequest createEmptyInstance() => ReportRequest._();
  @$core.pragma('dart2js:noInline')
  static ReportRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportRequest>(
          ReportRequest.$_createMessage);
  static ReportRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get reportCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set reportCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fromDate => $_getSZ(1);
  @$pb.TagNumber(2)
  set fromDate($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromDate() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromDate() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toDate => $_getSZ(2);
  @$pb.TagNumber(3)
  set toDate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearToDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get payrollRunId => $_getI64(3);
  @$pb.TagNumber(4)
  set payrollRunId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPayrollRunId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayrollRunId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get organizationId => $_getI64(4);
  @$pb.TagNumber(5)
  set organizationId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOrganizationId() => $_has(4);
  @$pb.TagNumber(5)
  void clearOrganizationId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get branchId => $_getI64(5);
  @$pb.TagNumber(6)
  set branchId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBranchId() => $_has(5);
  @$pb.TagNumber(6)
  void clearBranchId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get departmentId => $_getI64(6);
  @$pb.TagNumber(7)
  set departmentId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDepartmentId() => $_has(6);
  @$pb.TagNumber(7)
  void clearDepartmentId() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get costCentreId => $_getI64(7);
  @$pb.TagNumber(8)
  set costCentreId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCostCentreId() => $_has(7);
  @$pb.TagNumber(8)
  void clearCostCentreId() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get projectId => $_getI64(8);
  @$pb.TagNumber(9)
  set projectId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProjectId() => $_has(8);
  @$pb.TagNumber(9)
  void clearProjectId() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get employeeId => $_getI64(9);
  @$pb.TagNumber(10)
  set employeeId($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEmployeeId() => $_has(9);
  @$pb.TagNumber(10)
  void clearEmployeeId() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get payrollGroupId => $_getI64(10);
  @$pb.TagNumber(11)
  set payrollGroupId($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasPayrollGroupId() => $_has(10);
  @$pb.TagNumber(11)
  void clearPayrollGroupId() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get employeeCategory => $_getSZ(11);
  @$pb.TagNumber(12)
  set employeeCategory($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasEmployeeCategory() => $_has(11);
  @$pb.TagNumber(12)
  void clearEmployeeCategory() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get analysisDimensionId => $_getI64(12);
  @$pb.TagNumber(13)
  set analysisDimensionId($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAnalysisDimensionId() => $_has(12);
  @$pb.TagNumber(13)
  void clearAnalysisDimensionId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get format => $_getSZ(13);
  @$pb.TagNumber(14)
  set format($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasFormat() => $_has(13);
  @$pb.TagNumber(14)
  void clearFormat() => $_clearField(14);
}

class ReportColumn extends $pb.GeneratedMessage {
  factory ReportColumn({
    $core.String? key,
    $core.String? label,
    $core.String? type,
  }) {
    final result = ReportColumn._();
    if (key != null) result.key = key;
    if (label != null) result.label = label;
    if (type != null) result.type = type;
    return result;
  }

  ReportColumn._();

  factory ReportColumn.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportColumn()..mergeFromBuffer(data, registry);
  factory ReportColumn.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportColumn()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportColumn',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: ReportColumn.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOS(3, _omitFieldNames ? '' : 'type')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportColumn clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportColumn copyWith(void Function(ReportColumn) updates) =>
      super.copyWith((message) => updates(message as ReportColumn))
          as ReportColumn;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportColumn() / ReportColumn.new instead')
  static ReportColumn create() => ReportColumn._();
  static $pb.GeneratedMessage $_createMessage() => ReportColumn._();
  @$core.override
  ReportColumn createEmptyInstance() => ReportColumn._();
  @$core.pragma('dart2js:noInline')
  static ReportColumn getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportColumn>(
          ReportColumn.$_createMessage);
  static ReportColumn? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get type => $_getSZ(2);
  @$pb.TagNumber(3)
  set type($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);
}

class ReportResult extends $pb.GeneratedMessage {
  factory ReportResult({
    $core.String? reportCode,
    $core.String? title,
    $core.Iterable<ReportColumn>? columns,
    $core.Iterable<ReportRow>? rows,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? totals,
    $core.String? generatedAt,
  }) {
    final result = ReportResult._();
    if (reportCode != null) result.reportCode = reportCode;
    if (title != null) result.title = title;
    if (columns != null) result.columns.addAll(columns);
    if (rows != null) result.rows.addAll(rows);
    if (totals != null) result.totals.addEntries(totals);
    if (generatedAt != null) result.generatedAt = generatedAt;
    return result;
  }

  ReportResult._();

  factory ReportResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportResult()..mergeFromBuffer(data, registry);
  factory ReportResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportResult',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: ReportResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'reportCode')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..pPM<ReportColumn>(3, _omitFieldNames ? '' : 'columns',
        subBuilder: ReportColumn.$_createMessage)
    ..pPM<ReportRow>(4, _omitFieldNames ? '' : 'rows',
        subBuilder: ReportRow.$_createMessage)
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'totals',
        entryClassName: 'ReportResult.TotalsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.reporting.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'generatedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportResult copyWith(void Function(ReportResult) updates) =>
      super.copyWith((message) => updates(message as ReportResult))
          as ReportResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportResult() / ReportResult.new instead')
  static ReportResult create() => ReportResult._();
  static $pb.GeneratedMessage $_createMessage() => ReportResult._();
  @$core.override
  ReportResult createEmptyInstance() => ReportResult._();
  @$core.pragma('dart2js:noInline')
  static ReportResult getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReportResult>(
          ReportResult.$_createMessage);
  static ReportResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get reportCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set reportCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<ReportColumn> get columns => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<ReportRow> get rows => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get totals => $_getMap(4);

  @$pb.TagNumber(6)
  $core.String get generatedAt => $_getSZ(5);
  @$pb.TagNumber(6)
  set generatedAt($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGeneratedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearGeneratedAt() => $_clearField(6);
}

class ReportRow extends $pb.GeneratedMessage {
  factory ReportRow({
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? values,
  }) {
    final result = ReportRow._();
    if (values != null) result.values.addEntries(values);
    return result;
  }

  ReportRow._();

  factory ReportRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportRow()..mergeFromBuffer(data, registry);
  factory ReportRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportRow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: ReportRow.$_createMessage)
    ..m<$core.String, $core.String>(1, _omitFieldNames ? '' : 'values',
        entryClassName: 'ReportRow.ValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.reporting.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportRow copyWith(void Function(ReportRow) updates) =>
      super.copyWith((message) => updates(message as ReportRow)) as ReportRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReportRow() / ReportRow.new instead')
  static ReportRow create() => ReportRow._();
  static $pb.GeneratedMessage $_createMessage() => ReportRow._();
  @$core.override
  ReportRow createEmptyInstance() => ReportRow._();
  @$core.pragma('dart2js:noInline')
  static ReportRow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportRow>(ReportRow.$_createMessage);
  static ReportRow? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, $core.String> get values => $_getMap(0);
}

class PayrollRegisterRow extends $pb.GeneratedMessage {
  factory PayrollRegisterRow({
    $core.String? employeeNumber,
    $core.String? employeeName,
    $core.String? department,
    $core.String? branch,
    $0.Money? basicSalary,
    $0.Money? gross,
    $0.Money? paye,
    $0.Money? pension,
    $0.Money? totalDeductions,
    $0.Money? netPay,
    $0.Money? employerCost,
  }) {
    final result = PayrollRegisterRow._();
    if (employeeNumber != null) result.employeeNumber = employeeNumber;
    if (employeeName != null) result.employeeName = employeeName;
    if (department != null) result.department = department;
    if (branch != null) result.branch = branch;
    if (basicSalary != null) result.basicSalary = basicSalary;
    if (gross != null) result.gross = gross;
    if (paye != null) result.paye = paye;
    if (pension != null) result.pension = pension;
    if (totalDeductions != null) result.totalDeductions = totalDeductions;
    if (netPay != null) result.netPay = netPay;
    if (employerCost != null) result.employerCost = employerCost;
    return result;
  }

  PayrollRegisterRow._();

  factory PayrollRegisterRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRegisterRow()..mergeFromBuffer(data, registry);
  factory PayrollRegisterRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRegisterRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollRegisterRow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: PayrollRegisterRow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'employeeNumber')
    ..aOS(2, _omitFieldNames ? '' : 'employeeName')
    ..aOS(3, _omitFieldNames ? '' : 'department')
    ..aOS(4, _omitFieldNames ? '' : 'branch')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'basicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'gross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'paye',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'pension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'totalDeductions',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'netPay',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'employerCost',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRegisterRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRegisterRow copyWith(void Function(PayrollRegisterRow) updates) =>
      super.copyWith((message) => updates(message as PayrollRegisterRow))
          as PayrollRegisterRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollRegisterRow() / PayrollRegisterRow.new instead')
  static PayrollRegisterRow create() => PayrollRegisterRow._();
  static $pb.GeneratedMessage $_createMessage() => PayrollRegisterRow._();
  @$core.override
  PayrollRegisterRow createEmptyInstance() => PayrollRegisterRow._();
  @$core.pragma('dart2js:noInline')
  static PayrollRegisterRow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PayrollRegisterRow>(
          PayrollRegisterRow.$_createMessage);
  static PayrollRegisterRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get employeeNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set employeeNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmployeeNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmployeeNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get employeeName => $_getSZ(1);
  @$pb.TagNumber(2)
  set employeeName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeName() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get department => $_getSZ(2);
  @$pb.TagNumber(3)
  set department($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDepartment() => $_has(2);
  @$pb.TagNumber(3)
  void clearDepartment() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get branch => $_getSZ(3);
  @$pb.TagNumber(4)
  set branch($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBranch() => $_has(3);
  @$pb.TagNumber(4)
  void clearBranch() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get basicSalary => $_getN(4);
  @$pb.TagNumber(5)
  set basicSalary($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasBasicSalary() => $_has(4);
  @$pb.TagNumber(5)
  void clearBasicSalary() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureBasicSalary() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get gross => $_getN(5);
  @$pb.TagNumber(6)
  set gross($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasGross() => $_has(5);
  @$pb.TagNumber(6)
  void clearGross() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureGross() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get paye => $_getN(6);
  @$pb.TagNumber(7)
  set paye($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPaye() => $_has(6);
  @$pb.TagNumber(7)
  void clearPaye() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensurePaye() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get pension => $_getN(7);
  @$pb.TagNumber(8)
  set pension($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasPension() => $_has(7);
  @$pb.TagNumber(8)
  void clearPension() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensurePension() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Money get totalDeductions => $_getN(8);
  @$pb.TagNumber(9)
  set totalDeductions($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTotalDeductions() => $_has(8);
  @$pb.TagNumber(9)
  void clearTotalDeductions() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureTotalDeductions() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get netPay => $_getN(9);
  @$pb.TagNumber(10)
  set netPay($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasNetPay() => $_has(9);
  @$pb.TagNumber(10)
  void clearNetPay() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureNetPay() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Money get employerCost => $_getN(10);
  @$pb.TagNumber(11)
  set employerCost($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasEmployerCost() => $_has(10);
  @$pb.TagNumber(11)
  void clearEmployerCost() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureEmployerCost() => $_ensure(10);
}

class StatutoryScheduleRow extends $pb.GeneratedMessage {
  factory StatutoryScheduleRow({
    $core.String? employeeNumber,
    $core.String? tinOrSsnit,
    $core.String? employeeName,
    $0.Money? taxableOrPensionable,
    $0.Money? employeeContribution,
    $0.Money? employerContribution,
    $0.Money? taxOrTotal,
  }) {
    final result = StatutoryScheduleRow._();
    if (employeeNumber != null) result.employeeNumber = employeeNumber;
    if (tinOrSsnit != null) result.tinOrSsnit = tinOrSsnit;
    if (employeeName != null) result.employeeName = employeeName;
    if (taxableOrPensionable != null)
      result.taxableOrPensionable = taxableOrPensionable;
    if (employeeContribution != null)
      result.employeeContribution = employeeContribution;
    if (employerContribution != null)
      result.employerContribution = employerContribution;
    if (taxOrTotal != null) result.taxOrTotal = taxOrTotal;
    return result;
  }

  StatutoryScheduleRow._();

  factory StatutoryScheduleRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatutoryScheduleRow()..mergeFromBuffer(data, registry);
  factory StatutoryScheduleRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatutoryScheduleRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatutoryScheduleRow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.reporting.v1'),
      createEmptyInstance: StatutoryScheduleRow.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'employeeNumber')
    ..aOS(2, _omitFieldNames ? '' : 'tinOrSsnit')
    ..aOS(3, _omitFieldNames ? '' : 'employeeName')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'taxableOrPensionable',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'employeeContribution',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'employerContribution',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'taxOrTotal',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatutoryScheduleRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatutoryScheduleRow copyWith(void Function(StatutoryScheduleRow) updates) =>
      super.copyWith((message) => updates(message as StatutoryScheduleRow))
          as StatutoryScheduleRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatutoryScheduleRow() / StatutoryScheduleRow.new instead')
  static StatutoryScheduleRow create() => StatutoryScheduleRow._();
  static $pb.GeneratedMessage $_createMessage() => StatutoryScheduleRow._();
  @$core.override
  StatutoryScheduleRow createEmptyInstance() => StatutoryScheduleRow._();
  @$core.pragma('dart2js:noInline')
  static StatutoryScheduleRow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatutoryScheduleRow>(
          StatutoryScheduleRow.$_createMessage);
  static StatutoryScheduleRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get employeeNumber => $_getSZ(0);
  @$pb.TagNumber(1)
  set employeeNumber($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmployeeNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmployeeNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tinOrSsnit => $_getSZ(1);
  @$pb.TagNumber(2)
  set tinOrSsnit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTinOrSsnit() => $_has(1);
  @$pb.TagNumber(2)
  void clearTinOrSsnit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get employeeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set employeeName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmployeeName() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmployeeName() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get taxableOrPensionable => $_getN(3);
  @$pb.TagNumber(4)
  set taxableOrPensionable($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTaxableOrPensionable() => $_has(3);
  @$pb.TagNumber(4)
  void clearTaxableOrPensionable() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureTaxableOrPensionable() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get employeeContribution => $_getN(4);
  @$pb.TagNumber(5)
  set employeeContribution($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEmployeeContribution() => $_has(4);
  @$pb.TagNumber(5)
  void clearEmployeeContribution() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureEmployeeContribution() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get employerContribution => $_getN(5);
  @$pb.TagNumber(6)
  set employerContribution($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasEmployerContribution() => $_has(5);
  @$pb.TagNumber(6)
  void clearEmployerContribution() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureEmployerContribution() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get taxOrTotal => $_getN(6);
  @$pb.TagNumber(7)
  set taxOrTotal($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTaxOrTotal() => $_has(6);
  @$pb.TagNumber(7)
  void clearTaxOrTotal() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureTaxOrTotal() => $_ensure(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
