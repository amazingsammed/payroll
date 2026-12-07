// This is a generated file - do not edit.
//
// Generated from statutory/v1/statutory.proto.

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

class StatutoryRuleSet extends $pb.GeneratedMessage {
  factory StatutoryRuleSet({
    $fixnum.Int64? id,
    $core.String? countryCode,
    $core.String? code,
    $core.String? name,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.String? status,
    $core.bool? isDefault,
    $core.Iterable<TaxBracket>? taxBrackets,
    $core.Iterable<PensionRule>? pensionRules,
    BonusRule? bonusRule,
    $core.Iterable<OvertimeRule>? overtimeRules,
    CasualWorkerRule? casualWorkerRule,
  }) {
    final result = StatutoryRuleSet._();
    if (id != null) result.id = id;
    if (countryCode != null) result.countryCode = countryCode;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (status != null) result.status = status;
    if (isDefault != null) result.isDefault = isDefault;
    if (taxBrackets != null) result.taxBrackets.addAll(taxBrackets);
    if (pensionRules != null) result.pensionRules.addAll(pensionRules);
    if (bonusRule != null) result.bonusRule = bonusRule;
    if (overtimeRules != null) result.overtimeRules.addAll(overtimeRules);
    if (casualWorkerRule != null) result.casualWorkerRule = casualWorkerRule;
    return result;
  }

  StatutoryRuleSet._();

  factory StatutoryRuleSet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatutoryRuleSet()..mergeFromBuffer(data, registry);
  factory StatutoryRuleSet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatutoryRuleSet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatutoryRuleSet',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: StatutoryRuleSet.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'countryCode')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(6, _omitFieldNames ? '' : 'effectiveTo')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aOB(8, _omitFieldNames ? '' : 'isDefault')
    ..pPM<TaxBracket>(9, _omitFieldNames ? '' : 'taxBrackets',
        subBuilder: TaxBracket.$_createMessage)
    ..pPM<PensionRule>(10, _omitFieldNames ? '' : 'pensionRules',
        subBuilder: PensionRule.$_createMessage)
    ..aOM<BonusRule>(11, _omitFieldNames ? '' : 'bonusRule',
        subBuilder: BonusRule.$_createMessage)
    ..pPM<OvertimeRule>(12, _omitFieldNames ? '' : 'overtimeRules',
        subBuilder: OvertimeRule.$_createMessage)
    ..aOM<CasualWorkerRule>(13, _omitFieldNames ? '' : 'casualWorkerRule',
        subBuilder: CasualWorkerRule.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatutoryRuleSet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatutoryRuleSet copyWith(void Function(StatutoryRuleSet) updates) =>
      super.copyWith((message) => updates(message as StatutoryRuleSet))
          as StatutoryRuleSet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StatutoryRuleSet() / StatutoryRuleSet.new instead')
  static StatutoryRuleSet create() => StatutoryRuleSet._();
  static $pb.GeneratedMessage $_createMessage() => StatutoryRuleSet._();
  @$core.override
  StatutoryRuleSet createEmptyInstance() => StatutoryRuleSet._();
  @$core.pragma('dart2js:noInline')
  static StatutoryRuleSet getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StatutoryRuleSet>(
          StatutoryRuleSet.$_createMessage);
  static StatutoryRuleSet? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get countryCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set countryCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCountryCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCountryCode() => $_clearField(2);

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
  $core.String get effectiveFrom => $_getSZ(4);
  @$pb.TagNumber(5)
  set effectiveFrom($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEffectiveFrom() => $_has(4);
  @$pb.TagNumber(5)
  void clearEffectiveFrom() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get effectiveTo => $_getSZ(5);
  @$pb.TagNumber(6)
  set effectiveTo($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEffectiveTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearEffectiveTo() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isDefault => $_getBF(7);
  @$pb.TagNumber(8)
  set isDefault($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsDefault() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsDefault() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<TaxBracket> get taxBrackets => $_getList(8);

  @$pb.TagNumber(10)
  $pb.PbList<PensionRule> get pensionRules => $_getList(9);

  @$pb.TagNumber(11)
  BonusRule get bonusRule => $_getN(10);
  @$pb.TagNumber(11)
  set bonusRule(BonusRule value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasBonusRule() => $_has(10);
  @$pb.TagNumber(11)
  void clearBonusRule() => $_clearField(11);
  @$pb.TagNumber(11)
  BonusRule ensureBonusRule() => $_ensure(10);

  @$pb.TagNumber(12)
  $pb.PbList<OvertimeRule> get overtimeRules => $_getList(11);

  @$pb.TagNumber(13)
  CasualWorkerRule get casualWorkerRule => $_getN(12);
  @$pb.TagNumber(13)
  set casualWorkerRule(CasualWorkerRule value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCasualWorkerRule() => $_has(12);
  @$pb.TagNumber(13)
  void clearCasualWorkerRule() => $_clearField(13);
  @$pb.TagNumber(13)
  CasualWorkerRule ensureCasualWorkerRule() => $_ensure(12);
}

class TaxBracket extends $pb.GeneratedMessage {
  factory TaxBracket({
    $fixnum.Int64? id,
    $core.int? sequence,
    $0.Money? lowerBound,
    $0.Money? upperBound,
    $core.double? rate,
    $core.String? employeeCategory,
    $core.String? description,
  }) {
    final result = TaxBracket._();
    if (id != null) result.id = id;
    if (sequence != null) result.sequence = sequence;
    if (lowerBound != null) result.lowerBound = lowerBound;
    if (upperBound != null) result.upperBound = upperBound;
    if (rate != null) result.rate = rate;
    if (employeeCategory != null) result.employeeCategory = employeeCategory;
    if (description != null) result.description = description;
    return result;
  }

  TaxBracket._();

  factory TaxBracket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaxBracket()..mergeFromBuffer(data, registry);
  factory TaxBracket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TaxBracket()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaxBracket',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: TaxBracket.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'sequence')
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'lowerBound',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'upperBound',
        subBuilder: $0.Money.$_createMessage)
    ..aD(5, _omitFieldNames ? '' : 'rate')
    ..aOS(6, _omitFieldNames ? '' : 'employeeCategory')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaxBracket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaxBracket copyWith(void Function(TaxBracket) updates) =>
      super.copyWith((message) => updates(message as TaxBracket)) as TaxBracket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TaxBracket() / TaxBracket.new instead')
  static TaxBracket create() => TaxBracket._();
  static $pb.GeneratedMessage $_createMessage() => TaxBracket._();
  @$core.override
  TaxBracket createEmptyInstance() => TaxBracket._();
  @$core.pragma('dart2js:noInline')
  static TaxBracket getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaxBracket>(TaxBracket.$_createMessage);
  static TaxBracket? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get sequence => $_getIZ(1);
  @$pb.TagNumber(2)
  set sequence($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSequence() => $_has(1);
  @$pb.TagNumber(2)
  void clearSequence() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Money get lowerBound => $_getN(2);
  @$pb.TagNumber(3)
  set lowerBound($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLowerBound() => $_has(2);
  @$pb.TagNumber(3)
  void clearLowerBound() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureLowerBound() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get upperBound => $_getN(3);
  @$pb.TagNumber(4)
  set upperBound($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasUpperBound() => $_has(3);
  @$pb.TagNumber(4)
  void clearUpperBound() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureUpperBound() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.double get rate => $_getN(4);
  @$pb.TagNumber(5)
  set rate($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get employeeCategory => $_getSZ(5);
  @$pb.TagNumber(6)
  set employeeCategory($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEmployeeCategory() => $_has(5);
  @$pb.TagNumber(6)
  void clearEmployeeCategory() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);
}

class PensionRule extends $pb.GeneratedMessage {
  factory PensionRule({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? schemeCode,
    $core.double? employeeRate,
    $core.double? employerRate,
    $core.double? tier1Rate,
    $core.double? tier2Rate,
    $core.double? tier3MaxRate,
    $0.Money? insurableEarningsMin,
    $0.Money? insurableEarningsMax,
    $core.double? employeeTier1Rate,
    $core.double? employeeTier2Rate,
  }) {
    final result = PensionRule._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (schemeCode != null) result.schemeCode = schemeCode;
    if (employeeRate != null) result.employeeRate = employeeRate;
    if (employerRate != null) result.employerRate = employerRate;
    if (tier1Rate != null) result.tier1Rate = tier1Rate;
    if (tier2Rate != null) result.tier2Rate = tier2Rate;
    if (tier3MaxRate != null) result.tier3MaxRate = tier3MaxRate;
    if (insurableEarningsMin != null)
      result.insurableEarningsMin = insurableEarningsMin;
    if (insurableEarningsMax != null)
      result.insurableEarningsMax = insurableEarningsMax;
    if (employeeTier1Rate != null) result.employeeTier1Rate = employeeTier1Rate;
    if (employeeTier2Rate != null) result.employeeTier2Rate = employeeTier2Rate;
    return result;
  }

  PensionRule._();

  factory PensionRule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PensionRule()..mergeFromBuffer(data, registry);
  factory PensionRule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PensionRule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PensionRule',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: PensionRule.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'schemeCode')
    ..aD(4, _omitFieldNames ? '' : 'employeeRate')
    ..aD(5, _omitFieldNames ? '' : 'employerRate')
    ..aD(6, _omitFieldNames ? '' : 'tier1Rate')
    ..aD(7, _omitFieldNames ? '' : 'tier2Rate')
    ..aD(8, _omitFieldNames ? '' : 'tier3MaxRate')
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'insurableEarningsMin',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'insurableEarningsMax',
        subBuilder: $0.Money.$_createMessage)
    ..aD(11, _omitFieldNames ? '' : 'employeeTier1Rate')
    ..aD(12, _omitFieldNames ? '' : 'employeeTier2Rate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PensionRule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PensionRule copyWith(void Function(PensionRule) updates) =>
      super.copyWith((message) => updates(message as PensionRule))
          as PensionRule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PensionRule() / PensionRule.new instead')
  static PensionRule create() => PensionRule._();
  static $pb.GeneratedMessage $_createMessage() => PensionRule._();
  @$core.override
  PensionRule createEmptyInstance() => PensionRule._();
  @$core.pragma('dart2js:noInline')
  static PensionRule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PensionRule>(
          PensionRule.$_createMessage);
  static PensionRule? _defaultInstance;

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
  $core.String get schemeCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set schemeCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSchemeCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearSchemeCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get employeeRate => $_getN(3);
  @$pb.TagNumber(4)
  set employeeRate($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployeeRate() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployeeRate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get employerRate => $_getN(4);
  @$pb.TagNumber(5)
  set employerRate($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEmployerRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearEmployerRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get tier1Rate => $_getN(5);
  @$pb.TagNumber(6)
  set tier1Rate($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTier1Rate() => $_has(5);
  @$pb.TagNumber(6)
  void clearTier1Rate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get tier2Rate => $_getN(6);
  @$pb.TagNumber(7)
  set tier2Rate($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTier2Rate() => $_has(6);
  @$pb.TagNumber(7)
  void clearTier2Rate() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get tier3MaxRate => $_getN(7);
  @$pb.TagNumber(8)
  set tier3MaxRate($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTier3MaxRate() => $_has(7);
  @$pb.TagNumber(8)
  void clearTier3MaxRate() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Money get insurableEarningsMin => $_getN(8);
  @$pb.TagNumber(9)
  set insurableEarningsMin($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasInsurableEarningsMin() => $_has(8);
  @$pb.TagNumber(9)
  void clearInsurableEarningsMin() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureInsurableEarningsMin() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get insurableEarningsMax => $_getN(9);
  @$pb.TagNumber(10)
  set insurableEarningsMax($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasInsurableEarningsMax() => $_has(9);
  @$pb.TagNumber(10)
  void clearInsurableEarningsMax() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureInsurableEarningsMax() => $_ensure(9);

  @$pb.TagNumber(11)
  $core.double get employeeTier1Rate => $_getN(10);
  @$pb.TagNumber(11)
  set employeeTier1Rate($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(11)
  $core.bool hasEmployeeTier1Rate() => $_has(10);
  @$pb.TagNumber(11)
  void clearEmployeeTier1Rate() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.double get employeeTier2Rate => $_getN(11);
  @$pb.TagNumber(12)
  set employeeTier2Rate($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(12)
  $core.bool hasEmployeeTier2Rate() => $_has(11);
  @$pb.TagNumber(12)
  void clearEmployeeTier2Rate() => $_clearField(12);
}

class BonusRule extends $pb.GeneratedMessage {
  factory BonusRule({
    $fixnum.Int64? id,
    $core.double? qualifyingPercentOfAnnualBasic,
    $core.double? bonusTaxRate,
    $core.String? excessTreatment,
  }) {
    final result = BonusRule._();
    if (id != null) result.id = id;
    if (qualifyingPercentOfAnnualBasic != null)
      result.qualifyingPercentOfAnnualBasic = qualifyingPercentOfAnnualBasic;
    if (bonusTaxRate != null) result.bonusTaxRate = bonusTaxRate;
    if (excessTreatment != null) result.excessTreatment = excessTreatment;
    return result;
  }

  BonusRule._();

  factory BonusRule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BonusRule()..mergeFromBuffer(data, registry);
  factory BonusRule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BonusRule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BonusRule',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: BonusRule.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aD(2, _omitFieldNames ? '' : 'qualifyingPercentOfAnnualBasic')
    ..aD(3, _omitFieldNames ? '' : 'bonusTaxRate')
    ..aOS(4, _omitFieldNames ? '' : 'excessTreatment')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BonusRule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BonusRule copyWith(void Function(BonusRule) updates) =>
      super.copyWith((message) => updates(message as BonusRule)) as BonusRule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BonusRule() / BonusRule.new instead')
  static BonusRule create() => BonusRule._();
  static $pb.GeneratedMessage $_createMessage() => BonusRule._();
  @$core.override
  BonusRule createEmptyInstance() => BonusRule._();
  @$core.pragma('dart2js:noInline')
  static BonusRule getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BonusRule>(BonusRule.$_createMessage);
  static BonusRule? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get qualifyingPercentOfAnnualBasic => $_getN(1);
  @$pb.TagNumber(2)
  set qualifyingPercentOfAnnualBasic($core.double value) =>
      $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQualifyingPercentOfAnnualBasic() => $_has(1);
  @$pb.TagNumber(2)
  void clearQualifyingPercentOfAnnualBasic() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get bonusTaxRate => $_getN(2);
  @$pb.TagNumber(3)
  set bonusTaxRate($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBonusTaxRate() => $_has(2);
  @$pb.TagNumber(3)
  void clearBonusTaxRate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get excessTreatment => $_getSZ(3);
  @$pb.TagNumber(4)
  set excessTreatment($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExcessTreatment() => $_has(3);
  @$pb.TagNumber(4)
  void clearExcessTreatment() => $_clearField(4);
}

class OvertimeRule extends $pb.GeneratedMessage {
  factory OvertimeRule({
    $fixnum.Int64? id,
    $core.String? category,
    $core.String? name,
    $core.double? multiplier,
    $core.String? taxTreatment,
    $core.double? specialTaxRate,
    $0.Money? incomeThreshold,
  }) {
    final result = OvertimeRule._();
    if (id != null) result.id = id;
    if (category != null) result.category = category;
    if (name != null) result.name = name;
    if (multiplier != null) result.multiplier = multiplier;
    if (taxTreatment != null) result.taxTreatment = taxTreatment;
    if (specialTaxRate != null) result.specialTaxRate = specialTaxRate;
    if (incomeThreshold != null) result.incomeThreshold = incomeThreshold;
    return result;
  }

  OvertimeRule._();

  factory OvertimeRule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OvertimeRule()..mergeFromBuffer(data, registry);
  factory OvertimeRule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OvertimeRule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OvertimeRule',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: OvertimeRule.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'category')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aD(4, _omitFieldNames ? '' : 'multiplier')
    ..aOS(5, _omitFieldNames ? '' : 'taxTreatment')
    ..aD(6, _omitFieldNames ? '' : 'specialTaxRate')
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'incomeThreshold',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OvertimeRule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OvertimeRule copyWith(void Function(OvertimeRule) updates) =>
      super.copyWith((message) => updates(message as OvertimeRule))
          as OvertimeRule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OvertimeRule() / OvertimeRule.new instead')
  static OvertimeRule create() => OvertimeRule._();
  static $pb.GeneratedMessage $_createMessage() => OvertimeRule._();
  @$core.override
  OvertimeRule createEmptyInstance() => OvertimeRule._();
  @$core.pragma('dart2js:noInline')
  static OvertimeRule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OvertimeRule>(
          OvertimeRule.$_createMessage);
  static OvertimeRule? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get category => $_getSZ(1);
  @$pb.TagNumber(2)
  set category($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCategory() => $_has(1);
  @$pb.TagNumber(2)
  void clearCategory() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get multiplier => $_getN(3);
  @$pb.TagNumber(4)
  set multiplier($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMultiplier() => $_has(3);
  @$pb.TagNumber(4)
  void clearMultiplier() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get taxTreatment => $_getSZ(4);
  @$pb.TagNumber(5)
  set taxTreatment($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTaxTreatment() => $_has(4);
  @$pb.TagNumber(5)
  void clearTaxTreatment() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get specialTaxRate => $_getN(5);
  @$pb.TagNumber(6)
  set specialTaxRate($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSpecialTaxRate() => $_has(5);
  @$pb.TagNumber(6)
  void clearSpecialTaxRate() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Money get incomeThreshold => $_getN(6);
  @$pb.TagNumber(7)
  set incomeThreshold($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasIncomeThreshold() => $_has(6);
  @$pb.TagNumber(7)
  void clearIncomeThreshold() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureIncomeThreshold() => $_ensure(6);
}

class CasualWorkerRule extends $pb.GeneratedMessage {
  factory CasualWorkerRule({
    $fixnum.Int64? id,
    $core.String? name,
    $core.double? withholdingRate,
    $0.Money? dailyThreshold,
    $core.bool? isFinalTax,
  }) {
    final result = CasualWorkerRule._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (withholdingRate != null) result.withholdingRate = withholdingRate;
    if (dailyThreshold != null) result.dailyThreshold = dailyThreshold;
    if (isFinalTax != null) result.isFinalTax = isFinalTax;
    return result;
  }

  CasualWorkerRule._();

  factory CasualWorkerRule.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CasualWorkerRule()..mergeFromBuffer(data, registry);
  factory CasualWorkerRule.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CasualWorkerRule()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CasualWorkerRule',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: CasualWorkerRule.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aD(3, _omitFieldNames ? '' : 'withholdingRate')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'dailyThreshold',
        subBuilder: $0.Money.$_createMessage)
    ..aOB(5, _omitFieldNames ? '' : 'isFinalTax')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CasualWorkerRule clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CasualWorkerRule copyWith(void Function(CasualWorkerRule) updates) =>
      super.copyWith((message) => updates(message as CasualWorkerRule))
          as CasualWorkerRule;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CasualWorkerRule() / CasualWorkerRule.new instead')
  static CasualWorkerRule create() => CasualWorkerRule._();
  static $pb.GeneratedMessage $_createMessage() => CasualWorkerRule._();
  @$core.override
  CasualWorkerRule createEmptyInstance() => CasualWorkerRule._();
  @$core.pragma('dart2js:noInline')
  static CasualWorkerRule getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CasualWorkerRule>(
          CasualWorkerRule.$_createMessage);
  static CasualWorkerRule? _defaultInstance;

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
  $core.double get withholdingRate => $_getN(2);
  @$pb.TagNumber(3)
  set withholdingRate($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWithholdingRate() => $_has(2);
  @$pb.TagNumber(3)
  void clearWithholdingRate() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get dailyThreshold => $_getN(3);
  @$pb.TagNumber(4)
  set dailyThreshold($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasDailyThreshold() => $_has(3);
  @$pb.TagNumber(4)
  void clearDailyThreshold() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureDailyThreshold() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.bool get isFinalTax => $_getBF(4);
  @$pb.TagNumber(5)
  set isFinalTax($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsFinalTax() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsFinalTax() => $_clearField(5);
}

class PayeCalculation extends $pb.GeneratedMessage {
  factory PayeCalculation({
    $0.Money? grossIncome,
    $0.Money? employeePension,
    $0.Money? chargeableIncome,
    $0.Money? paye,
    $core.double? effectiveRate,
    $core.Iterable<TaxBandResult>? bands,
    $core.String? ruleSetCode,
  }) {
    final result = PayeCalculation._();
    if (grossIncome != null) result.grossIncome = grossIncome;
    if (employeePension != null) result.employeePension = employeePension;
    if (chargeableIncome != null) result.chargeableIncome = chargeableIncome;
    if (paye != null) result.paye = paye;
    if (effectiveRate != null) result.effectiveRate = effectiveRate;
    if (bands != null) result.bands.addAll(bands);
    if (ruleSetCode != null) result.ruleSetCode = ruleSetCode;
    return result;
  }

  PayeCalculation._();

  factory PayeCalculation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayeCalculation()..mergeFromBuffer(data, registry);
  factory PayeCalculation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayeCalculation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayeCalculation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: PayeCalculation.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'grossIncome',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'employeePension',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'chargeableIncome',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'paye',
        subBuilder: $0.Money.$_createMessage)
    ..aD(5, _omitFieldNames ? '' : 'effectiveRate')
    ..pPM<TaxBandResult>(6, _omitFieldNames ? '' : 'bands',
        subBuilder: TaxBandResult.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'ruleSetCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayeCalculation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayeCalculation copyWith(void Function(PayeCalculation) updates) =>
      super.copyWith((message) => updates(message as PayeCalculation))
          as PayeCalculation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayeCalculation() / PayeCalculation.new instead')
  static PayeCalculation create() => PayeCalculation._();
  static $pb.GeneratedMessage $_createMessage() => PayeCalculation._();
  @$core.override
  PayeCalculation createEmptyInstance() => PayeCalculation._();
  @$core.pragma('dart2js:noInline')
  static PayeCalculation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayeCalculation>(
          PayeCalculation.$_createMessage);
  static PayeCalculation? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get grossIncome => $_getN(0);
  @$pb.TagNumber(1)
  set grossIncome($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGrossIncome() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrossIncome() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureGrossIncome() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get employeePension => $_getN(1);
  @$pb.TagNumber(2)
  set employeePension($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeePension() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeePension() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureEmployeePension() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get chargeableIncome => $_getN(2);
  @$pb.TagNumber(3)
  set chargeableIncome($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasChargeableIncome() => $_has(2);
  @$pb.TagNumber(3)
  void clearChargeableIncome() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureChargeableIncome() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get paye => $_getN(3);
  @$pb.TagNumber(4)
  set paye($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPaye() => $_has(3);
  @$pb.TagNumber(4)
  void clearPaye() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensurePaye() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.double get effectiveRate => $_getN(4);
  @$pb.TagNumber(5)
  set effectiveRate($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEffectiveRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearEffectiveRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<TaxBandResult> get bands => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get ruleSetCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set ruleSetCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRuleSetCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearRuleSetCode() => $_clearField(7);
}

class TaxBandResult extends $pb.GeneratedMessage {
  factory TaxBandResult({
    $core.int? sequence,
    $core.double? rate,
    $0.Money? taxableAmount,
    $0.Money? taxAmount,
  }) {
    final result = TaxBandResult._();
    if (sequence != null) result.sequence = sequence;
    if (rate != null) result.rate = rate;
    if (taxableAmount != null) result.taxableAmount = taxableAmount;
    if (taxAmount != null) result.taxAmount = taxAmount;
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
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: TaxBandResult.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'sequence')
    ..aD(2, _omitFieldNames ? '' : 'rate')
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'taxableAmount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'taxAmount',
        subBuilder: $0.Money.$_createMessage)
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
  $core.double get rate => $_getN(1);
  @$pb.TagNumber(2)
  set rate($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRate() => $_has(1);
  @$pb.TagNumber(2)
  void clearRate() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Money get taxableAmount => $_getN(2);
  @$pb.TagNumber(3)
  set taxableAmount($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTaxableAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTaxableAmount() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureTaxableAmount() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get taxAmount => $_getN(3);
  @$pb.TagNumber(4)
  set taxAmount($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTaxAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearTaxAmount() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureTaxAmount() => $_ensure(3);
}

class PensionCalculation extends $pb.GeneratedMessage {
  factory PensionCalculation({
    $0.Money? pensionableBase,
    $0.Money? employeeTier1,
    $0.Money? employeeTier2,
    $0.Money? employeeTier3,
    $0.Money? employeeTotal,
    $0.Money? employerTier1,
    $0.Money? employerTier2,
    $0.Money? employerTotal,
  }) {
    final result = PensionCalculation._();
    if (pensionableBase != null) result.pensionableBase = pensionableBase;
    if (employeeTier1 != null) result.employeeTier1 = employeeTier1;
    if (employeeTier2 != null) result.employeeTier2 = employeeTier2;
    if (employeeTier3 != null) result.employeeTier3 = employeeTier3;
    if (employeeTotal != null) result.employeeTotal = employeeTotal;
    if (employerTier1 != null) result.employerTier1 = employerTier1;
    if (employerTier2 != null) result.employerTier2 = employerTier2;
    if (employerTotal != null) result.employerTotal = employerTotal;
    return result;
  }

  PensionCalculation._();

  factory PensionCalculation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PensionCalculation()..mergeFromBuffer(data, registry);
  factory PensionCalculation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PensionCalculation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PensionCalculation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.statutory.v1'),
      createEmptyInstance: PensionCalculation.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'pensionableBase',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'employeeTier1',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'employeeTier2',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'employeeTier3',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'employeeTotal',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'employerTier1',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'employerTier2',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'employerTotal',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PensionCalculation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PensionCalculation copyWith(void Function(PensionCalculation) updates) =>
      super.copyWith((message) => updates(message as PensionCalculation))
          as PensionCalculation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PensionCalculation() / PensionCalculation.new instead')
  static PensionCalculation create() => PensionCalculation._();
  static $pb.GeneratedMessage $_createMessage() => PensionCalculation._();
  @$core.override
  PensionCalculation createEmptyInstance() => PensionCalculation._();
  @$core.pragma('dart2js:noInline')
  static PensionCalculation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PensionCalculation>(
          PensionCalculation.$_createMessage);
  static PensionCalculation? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get pensionableBase => $_getN(0);
  @$pb.TagNumber(1)
  set pensionableBase($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPensionableBase() => $_has(0);
  @$pb.TagNumber(1)
  void clearPensionableBase() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensurePensionableBase() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get employeeTier1 => $_getN(1);
  @$pb.TagNumber(2)
  set employeeTier1($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEmployeeTier1() => $_has(1);
  @$pb.TagNumber(2)
  void clearEmployeeTier1() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureEmployeeTier1() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get employeeTier2 => $_getN(2);
  @$pb.TagNumber(3)
  set employeeTier2($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEmployeeTier2() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmployeeTier2() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureEmployeeTier2() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get employeeTier3 => $_getN(3);
  @$pb.TagNumber(4)
  set employeeTier3($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployeeTier3() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployeeTier3() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureEmployeeTier3() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get employeeTotal => $_getN(4);
  @$pb.TagNumber(5)
  set employeeTotal($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEmployeeTotal() => $_has(4);
  @$pb.TagNumber(5)
  void clearEmployeeTotal() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureEmployeeTotal() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get employerTier1 => $_getN(5);
  @$pb.TagNumber(6)
  set employerTier1($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasEmployerTier1() => $_has(5);
  @$pb.TagNumber(6)
  void clearEmployerTier1() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureEmployerTier1() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get employerTier2 => $_getN(6);
  @$pb.TagNumber(7)
  set employerTier2($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasEmployerTier2() => $_has(6);
  @$pb.TagNumber(7)
  void clearEmployerTier2() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureEmployerTier2() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get employerTotal => $_getN(7);
  @$pb.TagNumber(8)
  set employerTotal($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasEmployerTotal() => $_has(7);
  @$pb.TagNumber(8)
  void clearEmployerTotal() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureEmployerTotal() => $_ensure(7);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
