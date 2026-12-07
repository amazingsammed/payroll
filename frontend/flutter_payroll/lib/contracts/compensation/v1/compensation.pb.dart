// This is a generated file - do not edit.
//
// Generated from compensation/v1/compensation.proto.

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

class JobGrade extends $pb.GeneratedMessage {
  factory JobGrade({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? code,
    $core.String? name,
    $core.String? description,
    $0.Money? minSalary,
    $0.Money? maxSalary,
    $0.Money? midpointSalary,
    $core.String? salaryFrequency,
    $core.int? level,
    $core.Iterable<$core.String>? employeeCategories,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.String? status,
    $core.Iterable<SalaryStep>? steps,
  }) {
    final result = JobGrade._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (minSalary != null) result.minSalary = minSalary;
    if (maxSalary != null) result.maxSalary = maxSalary;
    if (midpointSalary != null) result.midpointSalary = midpointSalary;
    if (salaryFrequency != null) result.salaryFrequency = salaryFrequency;
    if (level != null) result.level = level;
    if (employeeCategories != null)
      result.employeeCategories.addAll(employeeCategories);
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (status != null) result.status = status;
    if (steps != null) result.steps.addAll(steps);
    return result;
  }

  JobGrade._();

  factory JobGrade.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobGrade()..mergeFromBuffer(data, registry);
  factory JobGrade.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobGrade()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobGrade',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.compensation.v1'),
      createEmptyInstance: JobGrade.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'minSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'maxSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'midpointSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'salaryFrequency')
    ..aI(10, _omitFieldNames ? '' : 'level')
    ..pPS(11, _omitFieldNames ? '' : 'employeeCategories')
    ..aOS(12, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(13, _omitFieldNames ? '' : 'effectiveTo')
    ..aOS(14, _omitFieldNames ? '' : 'status')
    ..pPM<SalaryStep>(15, _omitFieldNames ? '' : 'steps',
        subBuilder: SalaryStep.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobGrade clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobGrade copyWith(void Function(JobGrade) updates) =>
      super.copyWith((message) => updates(message as JobGrade)) as JobGrade;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobGrade() / JobGrade.new instead')
  static JobGrade create() => JobGrade._();
  static $pb.GeneratedMessage $_createMessage() => JobGrade._();
  @$core.override
  JobGrade createEmptyInstance() => JobGrade._();
  @$core.pragma('dart2js:noInline')
  static JobGrade getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobGrade>(JobGrade.$_createMessage);
  static JobGrade? _defaultInstance;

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
  $core.String get description => $_getSZ(4);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(4);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Money get minSalary => $_getN(5);
  @$pb.TagNumber(6)
  set minSalary($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasMinSalary() => $_has(5);
  @$pb.TagNumber(6)
  void clearMinSalary() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureMinSalary() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get maxSalary => $_getN(6);
  @$pb.TagNumber(7)
  set maxSalary($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasMaxSalary() => $_has(6);
  @$pb.TagNumber(7)
  void clearMaxSalary() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureMaxSalary() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get midpointSalary => $_getN(7);
  @$pb.TagNumber(8)
  set midpointSalary($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasMidpointSalary() => $_has(7);
  @$pb.TagNumber(8)
  void clearMidpointSalary() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureMidpointSalary() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get salaryFrequency => $_getSZ(8);
  @$pb.TagNumber(9)
  set salaryFrequency($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSalaryFrequency() => $_has(8);
  @$pb.TagNumber(9)
  void clearSalaryFrequency() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get level => $_getIZ(9);
  @$pb.TagNumber(10)
  set level($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLevel() => $_has(9);
  @$pb.TagNumber(10)
  void clearLevel() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get employeeCategories => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get effectiveFrom => $_getSZ(11);
  @$pb.TagNumber(12)
  set effectiveFrom($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasEffectiveFrom() => $_has(11);
  @$pb.TagNumber(12)
  void clearEffectiveFrom() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get effectiveTo => $_getSZ(12);
  @$pb.TagNumber(13)
  set effectiveTo($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasEffectiveTo() => $_has(12);
  @$pb.TagNumber(13)
  void clearEffectiveTo() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get status => $_getSZ(13);
  @$pb.TagNumber(14)
  set status($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasStatus() => $_has(13);
  @$pb.TagNumber(14)
  void clearStatus() => $_clearField(14);

  @$pb.TagNumber(15)
  $pb.PbList<SalaryStep> get steps => $_getList(14);
}

class SalaryStep extends $pb.GeneratedMessage {
  factory SalaryStep({
    $fixnum.Int64? id,
    $fixnum.Int64? jobGradeId,
    $core.int? stepNumber,
    $core.String? name,
    $0.Money? basicSalary,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.bool? isActive,
  }) {
    final result = SalaryStep._();
    if (id != null) result.id = id;
    if (jobGradeId != null) result.jobGradeId = jobGradeId;
    if (stepNumber != null) result.stepNumber = stepNumber;
    if (name != null) result.name = name;
    if (basicSalary != null) result.basicSalary = basicSalary;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  SalaryStep._();

  factory SalaryStep.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryStep()..mergeFromBuffer(data, registry);
  factory SalaryStep.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryStep()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SalaryStep',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.compensation.v1'),
      createEmptyInstance: SalaryStep.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'jobGradeId')
    ..aI(3, _omitFieldNames ? '' : 'stepNumber')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'basicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(7, _omitFieldNames ? '' : 'effectiveTo')
    ..aOB(8, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryStep clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryStep copyWith(void Function(SalaryStep) updates) =>
      super.copyWith((message) => updates(message as SalaryStep)) as SalaryStep;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SalaryStep() / SalaryStep.new instead')
  static SalaryStep create() => SalaryStep._();
  static $pb.GeneratedMessage $_createMessage() => SalaryStep._();
  @$core.override
  SalaryStep createEmptyInstance() => SalaryStep._();
  @$core.pragma('dart2js:noInline')
  static SalaryStep getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SalaryStep>(SalaryStep.$_createMessage);
  static SalaryStep? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get jobGradeId => $_getI64(1);
  @$pb.TagNumber(2)
  set jobGradeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobGradeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobGradeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get stepNumber => $_getIZ(2);
  @$pb.TagNumber(3)
  set stepNumber($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStepNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearStepNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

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
  $core.String get effectiveFrom => $_getSZ(5);
  @$pb.TagNumber(6)
  set effectiveFrom($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEffectiveFrom() => $_has(5);
  @$pb.TagNumber(6)
  void clearEffectiveFrom() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get effectiveTo => $_getSZ(6);
  @$pb.TagNumber(7)
  set effectiveTo($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEffectiveTo() => $_has(6);
  @$pb.TagNumber(7)
  void clearEffectiveTo() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isActive => $_getBF(7);
  @$pb.TagNumber(8)
  set isActive($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsActive() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsActive() => $_clearField(8);
}

class SalaryStructure extends $pb.GeneratedMessage {
  factory SalaryStructure({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? jobGradeId,
    $fixnum.Int64? salaryStepId,
    $0.Money? basicSalary,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.String? reason,
  }) {
    final result = SalaryStructure._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (jobGradeId != null) result.jobGradeId = jobGradeId;
    if (salaryStepId != null) result.salaryStepId = salaryStepId;
    if (basicSalary != null) result.basicSalary = basicSalary;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (reason != null) result.reason = reason;
    return result;
  }

  SalaryStructure._();

  factory SalaryStructure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryStructure()..mergeFromBuffer(data, registry);
  factory SalaryStructure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryStructure()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SalaryStructure',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.compensation.v1'),
      createEmptyInstance: SalaryStructure.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'jobGradeId')
    ..aInt64(4, _omitFieldNames ? '' : 'salaryStepId')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'basicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(7, _omitFieldNames ? '' : 'effectiveTo')
    ..aOS(8, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryStructure clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryStructure copyWith(void Function(SalaryStructure) updates) =>
      super.copyWith((message) => updates(message as SalaryStructure))
          as SalaryStructure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SalaryStructure() / SalaryStructure.new instead')
  static SalaryStructure create() => SalaryStructure._();
  static $pb.GeneratedMessage $_createMessage() => SalaryStructure._();
  @$core.override
  SalaryStructure createEmptyInstance() => SalaryStructure._();
  @$core.pragma('dart2js:noInline')
  static SalaryStructure getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SalaryStructure>(
          SalaryStructure.$_createMessage);
  static SalaryStructure? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get employeeId => $_getI64(1);
  @$pb.TagNumber(2)
  set employeeId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get jobGradeId => $_getI64(2);
  @$pb.TagNumber(3)
  set jobGradeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasJobGradeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearJobGradeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get salaryStepId => $_getI64(3);
  @$pb.TagNumber(4)
  set salaryStepId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSalaryStepId() => $_has(3);
  @$pb.TagNumber(4)
  void clearSalaryStepId() => $_clearField(4);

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
  $core.String get effectiveFrom => $_getSZ(5);
  @$pb.TagNumber(6)
  set effectiveFrom($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEffectiveFrom() => $_has(5);
  @$pb.TagNumber(6)
  void clearEffectiveFrom() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get effectiveTo => $_getSZ(6);
  @$pb.TagNumber(7)
  set effectiveTo($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEffectiveTo() => $_has(6);
  @$pb.TagNumber(7)
  void clearEffectiveTo() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get reason => $_getSZ(7);
  @$pb.TagNumber(8)
  set reason($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReason() => $_has(7);
  @$pb.TagNumber(8)
  void clearReason() => $_clearField(8);
}

class EarningType extends $pb.GeneratedMessage {
  factory EarningType({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? code,
    $core.String? name,
    $core.String? calculationMethod,
    $0.Money? amount,
    $core.double? percentage,
    $core.String? formula,
    $core.bool? isTaxable,
    $core.bool? isPensionable,
    $core.bool? includeInGross,
    $core.bool? isBasic,
    $core.bool? isBonus,
    $core.bool? isOvertime,
    $core.bool? isCommission,
    $core.bool? requiresApproval,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.bool? isActive,
  }) {
    final result = EarningType._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (calculationMethod != null) result.calculationMethod = calculationMethod;
    if (amount != null) result.amount = amount;
    if (percentage != null) result.percentage = percentage;
    if (formula != null) result.formula = formula;
    if (isTaxable != null) result.isTaxable = isTaxable;
    if (isPensionable != null) result.isPensionable = isPensionable;
    if (includeInGross != null) result.includeInGross = includeInGross;
    if (isBasic != null) result.isBasic = isBasic;
    if (isBonus != null) result.isBonus = isBonus;
    if (isOvertime != null) result.isOvertime = isOvertime;
    if (isCommission != null) result.isCommission = isCommission;
    if (requiresApproval != null) result.requiresApproval = requiresApproval;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  EarningType._();

  factory EarningType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EarningType()..mergeFromBuffer(data, registry);
  factory EarningType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EarningType()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EarningType',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.compensation.v1'),
      createEmptyInstance: EarningType.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'calculationMethod')
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aD(7, _omitFieldNames ? '' : 'percentage')
    ..aOS(8, _omitFieldNames ? '' : 'formula')
    ..aOB(9, _omitFieldNames ? '' : 'isTaxable')
    ..aOB(10, _omitFieldNames ? '' : 'isPensionable')
    ..aOB(11, _omitFieldNames ? '' : 'includeInGross')
    ..aOB(12, _omitFieldNames ? '' : 'isBasic')
    ..aOB(13, _omitFieldNames ? '' : 'isBonus')
    ..aOB(14, _omitFieldNames ? '' : 'isOvertime')
    ..aOB(15, _omitFieldNames ? '' : 'isCommission')
    ..aOB(16, _omitFieldNames ? '' : 'requiresApproval')
    ..aOS(17, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(18, _omitFieldNames ? '' : 'effectiveTo')
    ..aOB(19, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EarningType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EarningType copyWith(void Function(EarningType) updates) =>
      super.copyWith((message) => updates(message as EarningType))
          as EarningType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EarningType() / EarningType.new instead')
  static EarningType create() => EarningType._();
  static $pb.GeneratedMessage $_createMessage() => EarningType._();
  @$core.override
  EarningType createEmptyInstance() => EarningType._();
  @$core.pragma('dart2js:noInline')
  static EarningType getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EarningType>(
          EarningType.$_createMessage);
  static EarningType? _defaultInstance;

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
  $core.String get calculationMethod => $_getSZ(4);
  @$pb.TagNumber(5)
  set calculationMethod($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCalculationMethod() => $_has(4);
  @$pb.TagNumber(5)
  void clearCalculationMethod() => $_clearField(5);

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
  $core.double get percentage => $_getN(6);
  @$pb.TagNumber(7)
  set percentage($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPercentage() => $_has(6);
  @$pb.TagNumber(7)
  void clearPercentage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get formula => $_getSZ(7);
  @$pb.TagNumber(8)
  set formula($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFormula() => $_has(7);
  @$pb.TagNumber(8)
  void clearFormula() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get isTaxable => $_getBF(8);
  @$pb.TagNumber(9)
  set isTaxable($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsTaxable() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsTaxable() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get isPensionable => $_getBF(9);
  @$pb.TagNumber(10)
  set isPensionable($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasIsPensionable() => $_has(9);
  @$pb.TagNumber(10)
  void clearIsPensionable() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get includeInGross => $_getBF(10);
  @$pb.TagNumber(11)
  set includeInGross($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIncludeInGross() => $_has(10);
  @$pb.TagNumber(11)
  void clearIncludeInGross() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get isBasic => $_getBF(11);
  @$pb.TagNumber(12)
  set isBasic($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasIsBasic() => $_has(11);
  @$pb.TagNumber(12)
  void clearIsBasic() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get isBonus => $_getBF(12);
  @$pb.TagNumber(13)
  set isBonus($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIsBonus() => $_has(12);
  @$pb.TagNumber(13)
  void clearIsBonus() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get isOvertime => $_getBF(13);
  @$pb.TagNumber(14)
  set isOvertime($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasIsOvertime() => $_has(13);
  @$pb.TagNumber(14)
  void clearIsOvertime() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get isCommission => $_getBF(14);
  @$pb.TagNumber(15)
  set isCommission($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasIsCommission() => $_has(14);
  @$pb.TagNumber(15)
  void clearIsCommission() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get requiresApproval => $_getBF(15);
  @$pb.TagNumber(16)
  set requiresApproval($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasRequiresApproval() => $_has(15);
  @$pb.TagNumber(16)
  void clearRequiresApproval() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get effectiveFrom => $_getSZ(16);
  @$pb.TagNumber(17)
  set effectiveFrom($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasEffectiveFrom() => $_has(16);
  @$pb.TagNumber(17)
  void clearEffectiveFrom() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get effectiveTo => $_getSZ(17);
  @$pb.TagNumber(18)
  set effectiveTo($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasEffectiveTo() => $_has(17);
  @$pb.TagNumber(18)
  void clearEffectiveTo() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get isActive => $_getBF(18);
  @$pb.TagNumber(19)
  set isActive($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasIsActive() => $_has(18);
  @$pb.TagNumber(19)
  void clearIsActive() => $_clearField(19);
}

class DeductionType extends $pb.GeneratedMessage {
  factory DeductionType({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? code,
    $core.String? name,
    $core.String? calculationMethod,
    $0.Money? amount,
    $core.double? percentage,
    $0.Money? maxAmount,
    $0.Money? minAmount,
    $core.int? priority,
    $core.bool? isStatutory,
    $core.bool? isRecurring,
    $core.bool? isActive,
  }) {
    final result = DeductionType._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (calculationMethod != null) result.calculationMethod = calculationMethod;
    if (amount != null) result.amount = amount;
    if (percentage != null) result.percentage = percentage;
    if (maxAmount != null) result.maxAmount = maxAmount;
    if (minAmount != null) result.minAmount = minAmount;
    if (priority != null) result.priority = priority;
    if (isStatutory != null) result.isStatutory = isStatutory;
    if (isRecurring != null) result.isRecurring = isRecurring;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  DeductionType._();

  factory DeductionType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeductionType()..mergeFromBuffer(data, registry);
  factory DeductionType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeductionType()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeductionType',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.compensation.v1'),
      createEmptyInstance: DeductionType.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'calculationMethod')
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aD(7, _omitFieldNames ? '' : 'percentage')
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'maxAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'minAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aI(10, _omitFieldNames ? '' : 'priority')
    ..aOB(11, _omitFieldNames ? '' : 'isStatutory')
    ..aOB(12, _omitFieldNames ? '' : 'isRecurring')
    ..aOB(13, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeductionType clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeductionType copyWith(void Function(DeductionType) updates) =>
      super.copyWith((message) => updates(message as DeductionType))
          as DeductionType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeductionType() / DeductionType.new instead')
  static DeductionType create() => DeductionType._();
  static $pb.GeneratedMessage $_createMessage() => DeductionType._();
  @$core.override
  DeductionType createEmptyInstance() => DeductionType._();
  @$core.pragma('dart2js:noInline')
  static DeductionType getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeductionType>(
          DeductionType.$_createMessage);
  static DeductionType? _defaultInstance;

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
  $core.String get calculationMethod => $_getSZ(4);
  @$pb.TagNumber(5)
  set calculationMethod($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCalculationMethod() => $_has(4);
  @$pb.TagNumber(5)
  void clearCalculationMethod() => $_clearField(5);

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
  $core.double get percentage => $_getN(6);
  @$pb.TagNumber(7)
  set percentage($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPercentage() => $_has(6);
  @$pb.TagNumber(7)
  void clearPercentage() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Money get maxAmount => $_getN(7);
  @$pb.TagNumber(8)
  set maxAmount($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasMaxAmount() => $_has(7);
  @$pb.TagNumber(8)
  void clearMaxAmount() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureMaxAmount() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Money get minAmount => $_getN(8);
  @$pb.TagNumber(9)
  set minAmount($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasMinAmount() => $_has(8);
  @$pb.TagNumber(9)
  void clearMinAmount() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureMinAmount() => $_ensure(8);

  @$pb.TagNumber(10)
  $core.int get priority => $_getIZ(9);
  @$pb.TagNumber(10)
  set priority($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPriority() => $_has(9);
  @$pb.TagNumber(10)
  void clearPriority() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isStatutory => $_getBF(10);
  @$pb.TagNumber(11)
  set isStatutory($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIsStatutory() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsStatutory() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get isRecurring => $_getBF(11);
  @$pb.TagNumber(12)
  set isRecurring($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasIsRecurring() => $_has(11);
  @$pb.TagNumber(12)
  void clearIsRecurring() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get isActive => $_getBF(12);
  @$pb.TagNumber(13)
  set isActive($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIsActive() => $_has(12);
  @$pb.TagNumber(13)
  void clearIsActive() => $_clearField(13);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
