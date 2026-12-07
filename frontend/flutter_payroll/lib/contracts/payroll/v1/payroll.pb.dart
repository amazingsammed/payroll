// This is a generated file - do not edit.
//
// Generated from payroll/v1/payroll.proto.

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
import 'payroll.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'payroll.pbenum.dart';

class PayrollPeriod extends $pb.GeneratedMessage {
  factory PayrollPeriod({
    $fixnum.Int64? id,
    $fixnum.Int64? payrollGroupId,
    $core.String? code,
    $core.String? startDate,
    $core.String? endDate,
    $core.String? paymentDate,
    $core.String? status,
    $core.int? workingDays,
    $fixnum.Int64? statutoryRuleSetId,
  }) {
    final result = PayrollPeriod._();
    if (id != null) result.id = id;
    if (payrollGroupId != null) result.payrollGroupId = payrollGroupId;
    if (code != null) result.code = code;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (paymentDate != null) result.paymentDate = paymentDate;
    if (status != null) result.status = status;
    if (workingDays != null) result.workingDays = workingDays;
    if (statutoryRuleSetId != null)
      result.statutoryRuleSetId = statutoryRuleSetId;
    return result;
  }

  PayrollPeriod._();

  factory PayrollPeriod.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollPeriod()..mergeFromBuffer(data, registry);
  factory PayrollPeriod.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollPeriod()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollPeriod',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollPeriod.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'payrollGroupId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'startDate')
    ..aOS(5, _omitFieldNames ? '' : 'endDate')
    ..aOS(6, _omitFieldNames ? '' : 'paymentDate')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aI(8, _omitFieldNames ? '' : 'workingDays')
    ..aInt64(9, _omitFieldNames ? '' : 'statutoryRuleSetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollPeriod clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollPeriod copyWith(void Function(PayrollPeriod) updates) =>
      super.copyWith((message) => updates(message as PayrollPeriod))
          as PayrollPeriod;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollPeriod() / PayrollPeriod.new instead')
  static PayrollPeriod create() => PayrollPeriod._();
  static $pb.GeneratedMessage $_createMessage() => PayrollPeriod._();
  @$core.override
  PayrollPeriod createEmptyInstance() => PayrollPeriod._();
  @$core.pragma('dart2js:noInline')
  static PayrollPeriod getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayrollPeriod>(
          PayrollPeriod.$_createMessage);
  static PayrollPeriod? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get payrollGroupId => $_getI64(1);
  @$pb.TagNumber(2)
  set payrollGroupId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPayrollGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayrollGroupId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get code => $_getSZ(2);
  @$pb.TagNumber(3)
  set code($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get startDate => $_getSZ(3);
  @$pb.TagNumber(4)
  set startDate($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get endDate => $_getSZ(4);
  @$pb.TagNumber(5)
  set endDate($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndDate() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndDate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get paymentDate => $_getSZ(5);
  @$pb.TagNumber(6)
  set paymentDate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPaymentDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearPaymentDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get workingDays => $_getIZ(7);
  @$pb.TagNumber(8)
  set workingDays($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasWorkingDays() => $_has(7);
  @$pb.TagNumber(8)
  void clearWorkingDays() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get statutoryRuleSetId => $_getI64(8);
  @$pb.TagNumber(9)
  set statutoryRuleSetId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStatutoryRuleSetId() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatutoryRuleSetId() => $_clearField(9);
}

class PayrollRun extends $pb.GeneratedMessage {
  factory PayrollRun({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? payrollGroupId,
    $fixnum.Int64? payrollPeriodId,
    $fixnum.Int64? statutoryRuleSetId,
    $core.String? runNumber,
    $core.String? type,
    PayrollRunStatus? status,
    $core.int? employeeCount,
    $0.Money? totalGross,
    $0.Money? totalDeductions,
    $0.Money? totalPaye,
    $0.Money? totalEmployeePension,
    $0.Money? totalEmployerPension,
    $0.Money? totalNetPay,
    $0.Money? totalEmployerCost,
    $core.int? exceptionCount,
    $core.Iterable<PayrollException>? exceptions,
    PayrollPeriod? period,
    $core.String? calculatedAt,
    $core.String? approvedAt,
    $core.String? postedAt,
  }) {
    final result = PayrollRun._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (payrollGroupId != null) result.payrollGroupId = payrollGroupId;
    if (payrollPeriodId != null) result.payrollPeriodId = payrollPeriodId;
    if (statutoryRuleSetId != null)
      result.statutoryRuleSetId = statutoryRuleSetId;
    if (runNumber != null) result.runNumber = runNumber;
    if (type != null) result.type = type;
    if (status != null) result.status = status;
    if (employeeCount != null) result.employeeCount = employeeCount;
    if (totalGross != null) result.totalGross = totalGross;
    if (totalDeductions != null) result.totalDeductions = totalDeductions;
    if (totalPaye != null) result.totalPaye = totalPaye;
    if (totalEmployeePension != null)
      result.totalEmployeePension = totalEmployeePension;
    if (totalEmployerPension != null)
      result.totalEmployerPension = totalEmployerPension;
    if (totalNetPay != null) result.totalNetPay = totalNetPay;
    if (totalEmployerCost != null) result.totalEmployerCost = totalEmployerCost;
    if (exceptionCount != null) result.exceptionCount = exceptionCount;
    if (exceptions != null) result.exceptions.addAll(exceptions);
    if (period != null) result.period = period;
    if (calculatedAt != null) result.calculatedAt = calculatedAt;
    if (approvedAt != null) result.approvedAt = approvedAt;
    if (postedAt != null) result.postedAt = postedAt;
    return result;
  }

  PayrollRun._();

  factory PayrollRun.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRun()..mergeFromBuffer(data, registry);
  factory PayrollRun.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRun()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollRun',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollRun.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'payrollGroupId')
    ..aInt64(4, _omitFieldNames ? '' : 'payrollPeriodId')
    ..aInt64(5, _omitFieldNames ? '' : 'statutoryRuleSetId')
    ..aOS(6, _omitFieldNames ? '' : 'runNumber')
    ..aOS(7, _omitFieldNames ? '' : 'type')
    ..aE<PayrollRunStatus>(8, _omitFieldNames ? '' : 'status',
        enumValues: PayrollRunStatus.values)
    ..aI(9, _omitFieldNames ? '' : 'employeeCount')
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'totalGross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'totalDeductions',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(12, _omitFieldNames ? '' : 'totalPaye',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(13, _omitFieldNames ? '' : 'totalEmployeePension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(14, _omitFieldNames ? '' : 'totalEmployerPension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(15, _omitFieldNames ? '' : 'totalNetPay',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(16, _omitFieldNames ? '' : 'totalEmployerCost',
        subBuilder: $0.Money.$_createMessage)
    ..aI(17, _omitFieldNames ? '' : 'exceptionCount')
    ..pPM<PayrollException>(18, _omitFieldNames ? '' : 'exceptions',
        subBuilder: PayrollException.$_createMessage)
    ..aOM<PayrollPeriod>(19, _omitFieldNames ? '' : 'period',
        subBuilder: PayrollPeriod.$_createMessage)
    ..aOS(20, _omitFieldNames ? '' : 'calculatedAt')
    ..aOS(21, _omitFieldNames ? '' : 'approvedAt')
    ..aOS(22, _omitFieldNames ? '' : 'postedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRun clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRun copyWith(void Function(PayrollRun) updates) =>
      super.copyWith((message) => updates(message as PayrollRun)) as PayrollRun;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollRun() / PayrollRun.new instead')
  static PayrollRun create() => PayrollRun._();
  static $pb.GeneratedMessage $_createMessage() => PayrollRun._();
  @$core.override
  PayrollRun createEmptyInstance() => PayrollRun._();
  @$core.pragma('dart2js:noInline')
  static PayrollRun getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PayrollRun>(PayrollRun.$_createMessage);
  static PayrollRun? _defaultInstance;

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
  $fixnum.Int64 get payrollGroupId => $_getI64(2);
  @$pb.TagNumber(3)
  set payrollGroupId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPayrollGroupId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayrollGroupId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get payrollPeriodId => $_getI64(3);
  @$pb.TagNumber(4)
  set payrollPeriodId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPayrollPeriodId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayrollPeriodId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get statutoryRuleSetId => $_getI64(4);
  @$pb.TagNumber(5)
  set statutoryRuleSetId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStatutoryRuleSetId() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatutoryRuleSetId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get runNumber => $_getSZ(5);
  @$pb.TagNumber(6)
  set runNumber($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRunNumber() => $_has(5);
  @$pb.TagNumber(6)
  void clearRunNumber() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get type => $_getSZ(6);
  @$pb.TagNumber(7)
  set type($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasType() => $_has(6);
  @$pb.TagNumber(7)
  void clearType() => $_clearField(7);

  @$pb.TagNumber(8)
  PayrollRunStatus get status => $_getN(7);
  @$pb.TagNumber(8)
  set status(PayrollRunStatus value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get employeeCount => $_getIZ(8);
  @$pb.TagNumber(9)
  set employeeCount($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasEmployeeCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearEmployeeCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $0.Money get totalGross => $_getN(9);
  @$pb.TagNumber(10)
  set totalGross($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasTotalGross() => $_has(9);
  @$pb.TagNumber(10)
  void clearTotalGross() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureTotalGross() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Money get totalDeductions => $_getN(10);
  @$pb.TagNumber(11)
  set totalDeductions($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasTotalDeductions() => $_has(10);
  @$pb.TagNumber(11)
  void clearTotalDeductions() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureTotalDeductions() => $_ensure(10);

  @$pb.TagNumber(12)
  $0.Money get totalPaye => $_getN(11);
  @$pb.TagNumber(12)
  set totalPaye($0.Money value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasTotalPaye() => $_has(11);
  @$pb.TagNumber(12)
  void clearTotalPaye() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Money ensureTotalPaye() => $_ensure(11);

  @$pb.TagNumber(13)
  $0.Money get totalEmployeePension => $_getN(12);
  @$pb.TagNumber(13)
  set totalEmployeePension($0.Money value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasTotalEmployeePension() => $_has(12);
  @$pb.TagNumber(13)
  void clearTotalEmployeePension() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.Money ensureTotalEmployeePension() => $_ensure(12);

  @$pb.TagNumber(14)
  $0.Money get totalEmployerPension => $_getN(13);
  @$pb.TagNumber(14)
  set totalEmployerPension($0.Money value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasTotalEmployerPension() => $_has(13);
  @$pb.TagNumber(14)
  void clearTotalEmployerPension() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Money ensureTotalEmployerPension() => $_ensure(13);

  @$pb.TagNumber(15)
  $0.Money get totalNetPay => $_getN(14);
  @$pb.TagNumber(15)
  set totalNetPay($0.Money value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasTotalNetPay() => $_has(14);
  @$pb.TagNumber(15)
  void clearTotalNetPay() => $_clearField(15);
  @$pb.TagNumber(15)
  $0.Money ensureTotalNetPay() => $_ensure(14);

  @$pb.TagNumber(16)
  $0.Money get totalEmployerCost => $_getN(15);
  @$pb.TagNumber(16)
  set totalEmployerCost($0.Money value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasTotalEmployerCost() => $_has(15);
  @$pb.TagNumber(16)
  void clearTotalEmployerCost() => $_clearField(16);
  @$pb.TagNumber(16)
  $0.Money ensureTotalEmployerCost() => $_ensure(15);

  @$pb.TagNumber(17)
  $core.int get exceptionCount => $_getIZ(16);
  @$pb.TagNumber(17)
  set exceptionCount($core.int value) => $_setSignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasExceptionCount() => $_has(16);
  @$pb.TagNumber(17)
  void clearExceptionCount() => $_clearField(17);

  @$pb.TagNumber(18)
  $pb.PbList<PayrollException> get exceptions => $_getList(17);

  @$pb.TagNumber(19)
  PayrollPeriod get period => $_getN(18);
  @$pb.TagNumber(19)
  set period(PayrollPeriod value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasPeriod() => $_has(18);
  @$pb.TagNumber(19)
  void clearPeriod() => $_clearField(19);
  @$pb.TagNumber(19)
  PayrollPeriod ensurePeriod() => $_ensure(18);

  @$pb.TagNumber(20)
  $core.String get calculatedAt => $_getSZ(19);
  @$pb.TagNumber(20)
  set calculatedAt($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasCalculatedAt() => $_has(19);
  @$pb.TagNumber(20)
  void clearCalculatedAt() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get approvedAt => $_getSZ(20);
  @$pb.TagNumber(21)
  set approvedAt($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasApprovedAt() => $_has(20);
  @$pb.TagNumber(21)
  void clearApprovedAt() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get postedAt => $_getSZ(21);
  @$pb.TagNumber(22)
  set postedAt($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasPostedAt() => $_has(21);
  @$pb.TagNumber(22)
  void clearPostedAt() => $_clearField(22);
}

class PayrollRunEmployee extends $pb.GeneratedMessage {
  factory PayrollRunEmployee({
    $fixnum.Int64? id,
    $fixnum.Int64? payrollRunId,
    $fixnum.Int64? employeeId,
    $0.Money? basicSalary,
    $0.Money? proratedBasic,
    $core.double? payableDays,
    $core.double? periodDays,
    $0.Money? grossEarnings,
    $0.Money? taxableEarnings,
    $0.Money? pensionableEarnings,
    $0.Money? employeePension,
    $0.Money? employerPension,
    $0.Money? paye,
    $0.Money? totalDeductions,
    $0.Money? netPay,
    $0.Money? employerCost,
    $core.Iterable<PayrollEarning>? earnings,
    $core.Iterable<PayrollDeduction>? deductions,
    $core.Iterable<TaxBandResult>? taxDetails,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = PayrollRunEmployee._();
    if (id != null) result.id = id;
    if (payrollRunId != null) result.payrollRunId = payrollRunId;
    if (employeeId != null) result.employeeId = employeeId;
    if (basicSalary != null) result.basicSalary = basicSalary;
    if (proratedBasic != null) result.proratedBasic = proratedBasic;
    if (payableDays != null) result.payableDays = payableDays;
    if (periodDays != null) result.periodDays = periodDays;
    if (grossEarnings != null) result.grossEarnings = grossEarnings;
    if (taxableEarnings != null) result.taxableEarnings = taxableEarnings;
    if (pensionableEarnings != null)
      result.pensionableEarnings = pensionableEarnings;
    if (employeePension != null) result.employeePension = employeePension;
    if (employerPension != null) result.employerPension = employerPension;
    if (paye != null) result.paye = paye;
    if (totalDeductions != null) result.totalDeductions = totalDeductions;
    if (netPay != null) result.netPay = netPay;
    if (employerCost != null) result.employerCost = employerCost;
    if (earnings != null) result.earnings.addAll(earnings);
    if (deductions != null) result.deductions.addAll(deductions);
    if (taxDetails != null) result.taxDetails.addAll(taxDetails);
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  PayrollRunEmployee._();

  factory PayrollRunEmployee.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRunEmployee()..mergeFromBuffer(data, registry);
  factory PayrollRunEmployee.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollRunEmployee()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollRunEmployee',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollRunEmployee.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'payrollRunId')
    ..aInt64(3, _omitFieldNames ? '' : 'employeeId')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'basicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'proratedBasic',
        subBuilder: $0.Money.$_createMessage)
    ..aD(6, _omitFieldNames ? '' : 'payableDays')
    ..aD(7, _omitFieldNames ? '' : 'periodDays')
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'grossEarnings',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'taxableEarnings',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'pensionableEarnings',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'employeePension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(12, _omitFieldNames ? '' : 'employerPension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(13, _omitFieldNames ? '' : 'paye',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(14, _omitFieldNames ? '' : 'totalDeductions',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(15, _omitFieldNames ? '' : 'netPay',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(16, _omitFieldNames ? '' : 'employerCost',
        subBuilder: $0.Money.$_createMessage)
    ..pPM<PayrollEarning>(17, _omitFieldNames ? '' : 'earnings',
        subBuilder: PayrollEarning.$_createMessage)
    ..pPM<PayrollDeduction>(18, _omitFieldNames ? '' : 'deductions',
        subBuilder: PayrollDeduction.$_createMessage)
    ..pPM<TaxBandResult>(19, _omitFieldNames ? '' : 'taxDetails',
        subBuilder: TaxBandResult.$_createMessage)
    ..pPS(20, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRunEmployee clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollRunEmployee copyWith(void Function(PayrollRunEmployee) updates) =>
      super.copyWith((message) => updates(message as PayrollRunEmployee))
          as PayrollRunEmployee;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollRunEmployee() / PayrollRunEmployee.new instead')
  static PayrollRunEmployee create() => PayrollRunEmployee._();
  static $pb.GeneratedMessage $_createMessage() => PayrollRunEmployee._();
  @$core.override
  PayrollRunEmployee createEmptyInstance() => PayrollRunEmployee._();
  @$core.pragma('dart2js:noInline')
  static PayrollRunEmployee getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PayrollRunEmployee>(
          PayrollRunEmployee.$_createMessage);
  static PayrollRunEmployee? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get payrollRunId => $_getI64(1);
  @$pb.TagNumber(2)
  set payrollRunId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPayrollRunId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayrollRunId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get employeeId => $_getI64(2);
  @$pb.TagNumber(3)
  set employeeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmployeeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmployeeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get basicSalary => $_getN(3);
  @$pb.TagNumber(4)
  set basicSalary($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBasicSalary() => $_has(3);
  @$pb.TagNumber(4)
  void clearBasicSalary() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureBasicSalary() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get proratedBasic => $_getN(4);
  @$pb.TagNumber(5)
  set proratedBasic($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasProratedBasic() => $_has(4);
  @$pb.TagNumber(5)
  void clearProratedBasic() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureProratedBasic() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.double get payableDays => $_getN(5);
  @$pb.TagNumber(6)
  set payableDays($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPayableDays() => $_has(5);
  @$pb.TagNumber(6)
  void clearPayableDays() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get periodDays => $_getN(6);
  @$pb.TagNumber(7)
  set periodDays($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPeriodDays() => $_has(6);
  @$pb.TagNumber(7)
  void clearPeriodDays() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Money get grossEarnings => $_getN(7);
  @$pb.TagNumber(8)
  set grossEarnings($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasGrossEarnings() => $_has(7);
  @$pb.TagNumber(8)
  void clearGrossEarnings() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureGrossEarnings() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Money get taxableEarnings => $_getN(8);
  @$pb.TagNumber(9)
  set taxableEarnings($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTaxableEarnings() => $_has(8);
  @$pb.TagNumber(9)
  void clearTaxableEarnings() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureTaxableEarnings() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get pensionableEarnings => $_getN(9);
  @$pb.TagNumber(10)
  set pensionableEarnings($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPensionableEarnings() => $_has(9);
  @$pb.TagNumber(10)
  void clearPensionableEarnings() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensurePensionableEarnings() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Money get employeePension => $_getN(10);
  @$pb.TagNumber(11)
  set employeePension($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasEmployeePension() => $_has(10);
  @$pb.TagNumber(11)
  void clearEmployeePension() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureEmployeePension() => $_ensure(10);

  @$pb.TagNumber(12)
  $0.Money get employerPension => $_getN(11);
  @$pb.TagNumber(12)
  set employerPension($0.Money value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasEmployerPension() => $_has(11);
  @$pb.TagNumber(12)
  void clearEmployerPension() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Money ensureEmployerPension() => $_ensure(11);

  @$pb.TagNumber(13)
  $0.Money get paye => $_getN(12);
  @$pb.TagNumber(13)
  set paye($0.Money value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasPaye() => $_has(12);
  @$pb.TagNumber(13)
  void clearPaye() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.Money ensurePaye() => $_ensure(12);

  @$pb.TagNumber(14)
  $0.Money get totalDeductions => $_getN(13);
  @$pb.TagNumber(14)
  set totalDeductions($0.Money value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasTotalDeductions() => $_has(13);
  @$pb.TagNumber(14)
  void clearTotalDeductions() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Money ensureTotalDeductions() => $_ensure(13);

  @$pb.TagNumber(15)
  $0.Money get netPay => $_getN(14);
  @$pb.TagNumber(15)
  set netPay($0.Money value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasNetPay() => $_has(14);
  @$pb.TagNumber(15)
  void clearNetPay() => $_clearField(15);
  @$pb.TagNumber(15)
  $0.Money ensureNetPay() => $_ensure(14);

  @$pb.TagNumber(16)
  $0.Money get employerCost => $_getN(15);
  @$pb.TagNumber(16)
  set employerCost($0.Money value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasEmployerCost() => $_has(15);
  @$pb.TagNumber(16)
  void clearEmployerCost() => $_clearField(16);
  @$pb.TagNumber(16)
  $0.Money ensureEmployerCost() => $_ensure(15);

  @$pb.TagNumber(17)
  $pb.PbList<PayrollEarning> get earnings => $_getList(16);

  @$pb.TagNumber(18)
  $pb.PbList<PayrollDeduction> get deductions => $_getList(17);

  @$pb.TagNumber(19)
  $pb.PbList<TaxBandResult> get taxDetails => $_getList(18);

  @$pb.TagNumber(20)
  $pb.PbList<$core.String> get warnings => $_getList(19);
}

class PayrollEarning extends $pb.GeneratedMessage {
  factory PayrollEarning({
    $fixnum.Int64? id,
    $fixnum.Int64? earningTypeId,
    $core.String? code,
    $core.String? name,
    $0.Money? amount,
    $core.double? quantity,
    $0.Money? rate,
    $core.bool? isTaxable,
    $core.bool? isPensionable,
    $core.String? source,
  }) {
    final result = PayrollEarning._();
    if (id != null) result.id = id;
    if (earningTypeId != null) result.earningTypeId = earningTypeId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (amount != null) result.amount = amount;
    if (quantity != null) result.quantity = quantity;
    if (rate != null) result.rate = rate;
    if (isTaxable != null) result.isTaxable = isTaxable;
    if (isPensionable != null) result.isPensionable = isPensionable;
    if (source != null) result.source = source;
    return result;
  }

  PayrollEarning._();

  factory PayrollEarning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollEarning()..mergeFromBuffer(data, registry);
  factory PayrollEarning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollEarning()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollEarning',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollEarning.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'earningTypeId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aD(6, _omitFieldNames ? '' : 'quantity')
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'rate',
        subBuilder: $0.Money.$_createMessage)
    ..aOB(8, _omitFieldNames ? '' : 'isTaxable')
    ..aOB(9, _omitFieldNames ? '' : 'isPensionable')
    ..aOS(10, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollEarning clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollEarning copyWith(void Function(PayrollEarning) updates) =>
      super.copyWith((message) => updates(message as PayrollEarning))
          as PayrollEarning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollEarning() / PayrollEarning.new instead')
  static PayrollEarning create() => PayrollEarning._();
  static $pb.GeneratedMessage $_createMessage() => PayrollEarning._();
  @$core.override
  PayrollEarning createEmptyInstance() => PayrollEarning._();
  @$core.pragma('dart2js:noInline')
  static PayrollEarning getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayrollEarning>(
          PayrollEarning.$_createMessage);
  static PayrollEarning? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get earningTypeId => $_getI64(1);
  @$pb.TagNumber(2)
  set earningTypeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEarningTypeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEarningTypeId() => $_clearField(2);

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
  $0.Money get amount => $_getN(4);
  @$pb.TagNumber(5)
  set amount($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearAmount() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureAmount() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.double get quantity => $_getN(5);
  @$pb.TagNumber(6)
  set quantity($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuantity() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuantity() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Money get rate => $_getN(6);
  @$pb.TagNumber(7)
  set rate($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRate() => $_has(6);
  @$pb.TagNumber(7)
  void clearRate() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureRate() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.bool get isTaxable => $_getBF(7);
  @$pb.TagNumber(8)
  set isTaxable($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsTaxable() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsTaxable() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get isPensionable => $_getBF(8);
  @$pb.TagNumber(9)
  set isPensionable($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsPensionable() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsPensionable() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get source => $_getSZ(9);
  @$pb.TagNumber(10)
  set source($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSource() => $_has(9);
  @$pb.TagNumber(10)
  void clearSource() => $_clearField(10);
}

class PayrollDeduction extends $pb.GeneratedMessage {
  factory PayrollDeduction({
    $fixnum.Int64? id,
    $fixnum.Int64? deductionTypeId,
    $fixnum.Int64? loanId,
    $core.String? code,
    $core.String? name,
    $0.Money? amount,
    $core.bool? isStatutory,
    $core.bool? isLoanRepayment,
    $core.int? priority,
  }) {
    final result = PayrollDeduction._();
    if (id != null) result.id = id;
    if (deductionTypeId != null) result.deductionTypeId = deductionTypeId;
    if (loanId != null) result.loanId = loanId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (amount != null) result.amount = amount;
    if (isStatutory != null) result.isStatutory = isStatutory;
    if (isLoanRepayment != null) result.isLoanRepayment = isLoanRepayment;
    if (priority != null) result.priority = priority;
    return result;
  }

  PayrollDeduction._();

  factory PayrollDeduction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollDeduction()..mergeFromBuffer(data, registry);
  factory PayrollDeduction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollDeduction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollDeduction',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollDeduction.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'deductionTypeId')
    ..aInt64(3, _omitFieldNames ? '' : 'loanId')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'isStatutory')
    ..aOB(8, _omitFieldNames ? '' : 'isLoanRepayment')
    ..aI(9, _omitFieldNames ? '' : 'priority')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollDeduction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollDeduction copyWith(void Function(PayrollDeduction) updates) =>
      super.copyWith((message) => updates(message as PayrollDeduction))
          as PayrollDeduction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollDeduction() / PayrollDeduction.new instead')
  static PayrollDeduction create() => PayrollDeduction._();
  static $pb.GeneratedMessage $_createMessage() => PayrollDeduction._();
  @$core.override
  PayrollDeduction createEmptyInstance() => PayrollDeduction._();
  @$core.pragma('dart2js:noInline')
  static PayrollDeduction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayrollDeduction>(
          PayrollDeduction.$_createMessage);
  static PayrollDeduction? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get deductionTypeId => $_getI64(1);
  @$pb.TagNumber(2)
  set deductionTypeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeductionTypeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeductionTypeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get loanId => $_getI64(2);
  @$pb.TagNumber(3)
  set loanId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLoanId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLoanId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get code => $_getSZ(3);
  @$pb.TagNumber(4)
  set code($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(4);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Money get amount => $_getN(5);
  @$pb.TagNumber(6)
  set amount($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasAmount() => $_has(5);
  @$pb.TagNumber(6)
  void clearAmount() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureAmount() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.bool get isStatutory => $_getBF(6);
  @$pb.TagNumber(7)
  set isStatutory($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsStatutory() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsStatutory() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isLoanRepayment => $_getBF(7);
  @$pb.TagNumber(8)
  set isLoanRepayment($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsLoanRepayment() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsLoanRepayment() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get priority => $_getIZ(8);
  @$pb.TagNumber(9)
  set priority($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPriority() => $_has(8);
  @$pb.TagNumber(9)
  void clearPriority() => $_clearField(9);
}

class TaxBandResult extends $pb.GeneratedMessage {
  factory TaxBandResult({
    $core.int? sequence,
    $0.Money? bracketFrom,
    $0.Money? bracketTo,
    $core.double? rate,
    $0.Money? taxableAmount,
    $0.Money? taxAmount,
    $core.String? kind,
  }) {
    final result = TaxBandResult._();
    if (sequence != null) result.sequence = sequence;
    if (bracketFrom != null) result.bracketFrom = bracketFrom;
    if (bracketTo != null) result.bracketTo = bracketTo;
    if (rate != null) result.rate = rate;
    if (taxableAmount != null) result.taxableAmount = taxableAmount;
    if (taxAmount != null) result.taxAmount = taxAmount;
    if (kind != null) result.kind = kind;
    return result;
  }

  TaxBandResult._();

  factory TaxBandResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaxBandResult()..mergeFromBuffer(data, registry);
  factory TaxBandResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaxBandResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaxBandResult',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: TaxBandResult.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'sequence')
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'bracketFrom',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'bracketTo',
        subBuilder: $0.Money.$_createMessage)
    ..aD(4, _omitFieldNames ? '' : 'rate')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'taxableAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'taxAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'kind')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaxBandResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaxBandResult copyWith(void Function(TaxBandResult) updates) =>
      super.copyWith((message) => updates(message as TaxBandResult))
          as TaxBandResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaxBandResult() / TaxBandResult.new instead')
  static TaxBandResult create() => TaxBandResult._();
  static $pb.GeneratedMessage $_createMessage() => TaxBandResult._();
  @$core.override
  TaxBandResult createEmptyInstance() => TaxBandResult._();
  @$core.pragma('dart2js:noInline')
  static TaxBandResult getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaxBandResult>(
          TaxBandResult.$_createMessage);
  static TaxBandResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get sequence => $_getIZ(0);
  @$pb.TagNumber(1)
  set sequence($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSequence() => $_has(0);
  @$pb.TagNumber(1)
  void clearSequence() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Money get bracketFrom => $_getN(1);
  @$pb.TagNumber(2)
  set bracketFrom($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBracketFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearBracketFrom() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureBracketFrom() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get bracketTo => $_getN(2);
  @$pb.TagNumber(3)
  set bracketTo($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBracketTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearBracketTo() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureBracketTo() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.double get rate => $_getN(3);
  @$pb.TagNumber(4)
  set rate($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRate() => $_has(3);
  @$pb.TagNumber(4)
  void clearRate() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get taxableAmount => $_getN(4);
  @$pb.TagNumber(5)
  set taxableAmount($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTaxableAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearTaxableAmount() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureTaxableAmount() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get taxAmount => $_getN(5);
  @$pb.TagNumber(6)
  set taxAmount($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTaxAmount() => $_has(5);
  @$pb.TagNumber(6)
  void clearTaxAmount() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureTaxAmount() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.String get kind => $_getSZ(6);
  @$pb.TagNumber(7)
  set kind($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasKind() => $_has(6);
  @$pb.TagNumber(7)
  void clearKind() => $_clearField(7);
}

class PayrollException extends $pb.GeneratedMessage {
  factory PayrollException({
    $fixnum.Int64? employeeId,
    $core.String? employeeNumber,
    $core.String? employeeName,
    $core.String? message,
  }) {
    final result = PayrollException._();
    if (employeeId != null) result.employeeId = employeeId;
    if (employeeNumber != null) result.employeeNumber = employeeNumber;
    if (employeeName != null) result.employeeName = employeeName;
    if (message != null) result.message = message;
    return result;
  }

  PayrollException._();

  factory PayrollException.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollException()..mergeFromBuffer(data, registry);
  factory PayrollException.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollException()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollException',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: PayrollException.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'employeeId')
    ..aOS(2, _omitFieldNames ? '' : 'employeeNumber')
    ..aOS(3, _omitFieldNames ? '' : 'employeeName')
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollException clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollException copyWith(void Function(PayrollException) updates) =>
      super.copyWith((message) => updates(message as PayrollException))
          as PayrollException;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollException() / PayrollException.new instead')
  static PayrollException create() => PayrollException._();
  static $pb.GeneratedMessage $_createMessage() => PayrollException._();
  @$core.override
  PayrollException createEmptyInstance() => PayrollException._();
  @$core.pragma('dart2js:noInline')
  static PayrollException getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayrollException>(
          PayrollException.$_createMessage);
  static PayrollException? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get employeeId => $_getI64(0);
  @$pb.TagNumber(1)
  set employeeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmployeeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmployeeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get employeeNumber => $_getSZ(1);
  @$pb.TagNumber(2)
  set employeeNumber($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get employeeName => $_getSZ(2);
  @$pb.TagNumber(3)
  set employeeName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmployeeName() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmployeeName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get message => $_getSZ(3);
  @$pb.TagNumber(4)
  set message($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => $_clearField(4);
}

class Payslip extends $pb.GeneratedMessage {
  factory Payslip({
    $fixnum.Int64? id,
    $core.String? payslipNumber,
    $core.String? periodCode,
    $fixnum.Int64? employeeId,
    $0.Money? grossPay,
    $0.Money? totalDeductions,
    $0.Money? netPay,
    $core.Iterable<PayrollEarning>? earnings,
    $core.Iterable<PayrollDeduction>? deductions,
    $0.Money? ytdGross,
    $0.Money? ytdPaye,
    $core.String? publishedAt,
  }) {
    final result = Payslip._();
    if (id != null) result.id = id;
    if (payslipNumber != null) result.payslipNumber = payslipNumber;
    if (periodCode != null) result.periodCode = periodCode;
    if (employeeId != null) result.employeeId = employeeId;
    if (grossPay != null) result.grossPay = grossPay;
    if (totalDeductions != null) result.totalDeductions = totalDeductions;
    if (netPay != null) result.netPay = netPay;
    if (earnings != null) result.earnings.addAll(earnings);
    if (deductions != null) result.deductions.addAll(deductions);
    if (ytdGross != null) result.ytdGross = ytdGross;
    if (ytdPaye != null) result.ytdPaye = ytdPaye;
    if (publishedAt != null) result.publishedAt = publishedAt;
    return result;
  }

  Payslip._();

  factory Payslip.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Payslip()..mergeFromBuffer(data, registry);
  factory Payslip.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Payslip()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Payslip',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.payroll.v1'),
      createEmptyInstance: Payslip.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'payslipNumber')
    ..aOS(3, _omitFieldNames ? '' : 'periodCode')
    ..aInt64(4, _omitFieldNames ? '' : 'employeeId')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'grossPay',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'totalDeductions',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'netPay',
        subBuilder: $0.Money.$_createMessage)
    ..pPM<PayrollEarning>(8, _omitFieldNames ? '' : 'earnings',
        subBuilder: PayrollEarning.$_createMessage)
    ..pPM<PayrollDeduction>(9, _omitFieldNames ? '' : 'deductions',
        subBuilder: PayrollDeduction.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'ytdGross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'ytdPaye',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(12, _omitFieldNames ? '' : 'publishedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Payslip clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Payslip copyWith(void Function(Payslip) updates) =>
      super.copyWith((message) => updates(message as Payslip)) as Payslip;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Payslip() / Payslip.new instead')
  static Payslip create() => Payslip._();
  static $pb.GeneratedMessage $_createMessage() => Payslip._();
  @$core.override
  Payslip createEmptyInstance() => Payslip._();
  @$core.pragma('dart2js:noInline')
  static Payslip getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Payslip>(Payslip.$_createMessage);
  static Payslip? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get payslipNumber => $_getSZ(1);
  @$pb.TagNumber(2)
  set payslipNumber($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPayslipNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayslipNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get periodCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set periodCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPeriodCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearPeriodCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get employeeId => $_getI64(3);
  @$pb.TagNumber(4)
  set employeeId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployeeId() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployeeId() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get grossPay => $_getN(4);
  @$pb.TagNumber(5)
  set grossPay($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasGrossPay() => $_has(4);
  @$pb.TagNumber(5)
  void clearGrossPay() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureGrossPay() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get totalDeductions => $_getN(5);
  @$pb.TagNumber(6)
  set totalDeductions($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalDeductions() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalDeductions() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureTotalDeductions() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get netPay => $_getN(6);
  @$pb.TagNumber(7)
  set netPay($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasNetPay() => $_has(6);
  @$pb.TagNumber(7)
  void clearNetPay() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureNetPay() => $_ensure(6);

  @$pb.TagNumber(8)
  $pb.PbList<PayrollEarning> get earnings => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<PayrollDeduction> get deductions => $_getList(8);

  @$pb.TagNumber(10)
  $0.Money get ytdGross => $_getN(9);
  @$pb.TagNumber(10)
  set ytdGross($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasYtdGross() => $_has(9);
  @$pb.TagNumber(10)
  void clearYtdGross() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureYtdGross() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Money get ytdPaye => $_getN(10);
  @$pb.TagNumber(11)
  set ytdPaye($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasYtdPaye() => $_has(10);
  @$pb.TagNumber(11)
  void clearYtdPaye() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureYtdPaye() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.String get publishedAt => $_getSZ(11);
  @$pb.TagNumber(12)
  set publishedAt($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasPublishedAt() => $_has(11);
  @$pb.TagNumber(12)
  void clearPublishedAt() => $_clearField(12);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
