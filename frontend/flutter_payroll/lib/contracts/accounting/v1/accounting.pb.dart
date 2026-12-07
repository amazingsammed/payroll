// This is a generated file - do not edit.
//
// Generated from accounting/v1/accounting.proto.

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

class Account extends $pb.GeneratedMessage {
  factory Account({
    $fixnum.Int64? id,
    $core.String? code,
    $core.String? name,
    $core.String? type,
    $core.String? normalBalance,
    $fixnum.Int64? parentId,
    $core.bool? isGroup,
    $core.bool? isActive,
  }) {
    final result = Account._();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (type != null) result.type = type;
    if (normalBalance != null) result.normalBalance = normalBalance;
    if (parentId != null) result.parentId = parentId;
    if (isGroup != null) result.isGroup = isGroup;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  Account._();

  factory Account.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromBuffer(data, registry);
  factory Account.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Account',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: Account.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..aOS(5, _omitFieldNames ? '' : 'normalBalance')
    ..aInt64(6, _omitFieldNames ? '' : 'parentId')
    ..aOB(7, _omitFieldNames ? '' : 'isGroup')
    ..aOB(8, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account copyWith(void Function(Account) updates) =>
      super.copyWith((message) => updates(message as Account)) as Account;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Account() / Account.new instead')
  static Account create() => Account._();
  static $pb.GeneratedMessage $_createMessage() => Account._();
  @$core.override
  Account createEmptyInstance() => Account._();
  @$core.pragma('dart2js:noInline')
  static Account getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Account>(Account.$_createMessage);
  static Account? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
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
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get normalBalance => $_getSZ(4);
  @$pb.TagNumber(5)
  set normalBalance($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNormalBalance() => $_has(4);
  @$pb.TagNumber(5)
  void clearNormalBalance() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get parentId => $_getI64(5);
  @$pb.TagNumber(6)
  set parentId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasParentId() => $_has(5);
  @$pb.TagNumber(6)
  void clearParentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isGroup => $_getBF(6);
  @$pb.TagNumber(7)
  set isGroup($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsGroup() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsGroup() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isActive => $_getBF(7);
  @$pb.TagNumber(8)
  set isActive($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsActive() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsActive() => $_clearField(8);
}

class Journal extends $pb.GeneratedMessage {
  factory Journal({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? accountingPeriodId,
    $core.String? journalNumber,
    $core.String? type,
    $core.String? journalDate,
    $core.String? description,
    $core.String? reference,
    $0.Money? totalDebit,
    $0.Money? totalCredit,
    $core.String? status,
    $core.Iterable<JournalLine>? lines,
  }) {
    final result = Journal._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (accountingPeriodId != null)
      result.accountingPeriodId = accountingPeriodId;
    if (journalNumber != null) result.journalNumber = journalNumber;
    if (type != null) result.type = type;
    if (journalDate != null) result.journalDate = journalDate;
    if (description != null) result.description = description;
    if (reference != null) result.reference = reference;
    if (totalDebit != null) result.totalDebit = totalDebit;
    if (totalCredit != null) result.totalCredit = totalCredit;
    if (status != null) result.status = status;
    if (lines != null) result.lines.addAll(lines);
    return result;
  }

  Journal._();

  factory Journal.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Journal()..mergeFromBuffer(data, registry);
  factory Journal.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Journal()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Journal',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: Journal.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'accountingPeriodId')
    ..aOS(4, _omitFieldNames ? '' : 'journalNumber')
    ..aOS(5, _omitFieldNames ? '' : 'type')
    ..aOS(6, _omitFieldNames ? '' : 'journalDate')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOS(8, _omitFieldNames ? '' : 'reference')
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'totalDebit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'totalCredit',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(11, _omitFieldNames ? '' : 'status')
    ..pPM<JournalLine>(12, _omitFieldNames ? '' : 'lines',
        subBuilder: JournalLine.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Journal clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Journal copyWith(void Function(Journal) updates) =>
      super.copyWith((message) => updates(message as Journal)) as Journal;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Journal() / Journal.new instead')
  static Journal create() => Journal._();
  static $pb.GeneratedMessage $_createMessage() => Journal._();
  @$core.override
  Journal createEmptyInstance() => Journal._();
  @$core.pragma('dart2js:noInline')
  static Journal getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Journal>(Journal.$_createMessage);
  static Journal? _defaultInstance;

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
  $fixnum.Int64 get accountingPeriodId => $_getI64(2);
  @$pb.TagNumber(3)
  set accountingPeriodId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountingPeriodId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountingPeriodId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get journalNumber => $_getSZ(3);
  @$pb.TagNumber(4)
  set journalNumber($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasJournalNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearJournalNumber() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get type => $_getSZ(4);
  @$pb.TagNumber(5)
  set type($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasType() => $_has(4);
  @$pb.TagNumber(5)
  void clearType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get journalDate => $_getSZ(5);
  @$pb.TagNumber(6)
  set journalDate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasJournalDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearJournalDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get reference => $_getSZ(7);
  @$pb.TagNumber(8)
  set reference($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasReference() => $_has(7);
  @$pb.TagNumber(8)
  void clearReference() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Money get totalDebit => $_getN(8);
  @$pb.TagNumber(9)
  set totalDebit($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasTotalDebit() => $_has(8);
  @$pb.TagNumber(9)
  void clearTotalDebit() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureTotalDebit() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get totalCredit => $_getN(9);
  @$pb.TagNumber(10)
  set totalCredit($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasTotalCredit() => $_has(9);
  @$pb.TagNumber(10)
  void clearTotalCredit() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureTotalCredit() => $_ensure(9);

  @$pb.TagNumber(11)
  $core.String get status => $_getSZ(10);
  @$pb.TagNumber(11)
  set status($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStatus() => $_has(10);
  @$pb.TagNumber(11)
  void clearStatus() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<JournalLine> get lines => $_getList(11);
}

class JournalLine extends $pb.GeneratedMessage {
  factory JournalLine({
    $fixnum.Int64? id,
    $core.int? lineNumber,
    $fixnum.Int64? accountId,
    $0.Money? debit,
    $0.Money? credit,
    $core.String? description,
    $fixnum.Int64? employeeId,
    $core.double? allocationPercentage,
    $core.Iterable<AnalysisAssignment>? analysis,
  }) {
    final result = JournalLine._();
    if (id != null) result.id = id;
    if (lineNumber != null) result.lineNumber = lineNumber;
    if (accountId != null) result.accountId = accountId;
    if (debit != null) result.debit = debit;
    if (credit != null) result.credit = credit;
    if (description != null) result.description = description;
    if (employeeId != null) result.employeeId = employeeId;
    if (allocationPercentage != null)
      result.allocationPercentage = allocationPercentage;
    if (analysis != null) result.analysis.addAll(analysis);
    return result;
  }

  JournalLine._();

  factory JournalLine.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JournalLine()..mergeFromBuffer(data, registry);
  factory JournalLine.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JournalLine()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JournalLine',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: JournalLine.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'lineNumber')
    ..aInt64(3, _omitFieldNames ? '' : 'accountId')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'debit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'credit',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'description')
    ..aInt64(7, _omitFieldNames ? '' : 'employeeId')
    ..aD(8, _omitFieldNames ? '' : 'allocationPercentage')
    ..pPM<AnalysisAssignment>(9, _omitFieldNames ? '' : 'analysis',
        subBuilder: AnalysisAssignment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLine clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JournalLine copyWith(void Function(JournalLine) updates) =>
      super.copyWith((message) => updates(message as JournalLine))
          as JournalLine;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JournalLine() / JournalLine.new instead')
  static JournalLine create() => JournalLine._();
  static $pb.GeneratedMessage $_createMessage() => JournalLine._();
  @$core.override
  JournalLine createEmptyInstance() => JournalLine._();
  @$core.pragma('dart2js:noInline')
  static JournalLine getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JournalLine>(
          JournalLine.$_createMessage);
  static JournalLine? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get lineNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set lineNumber($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLineNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearLineNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get accountId => $_getI64(2);
  @$pb.TagNumber(3)
  set accountId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountId() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get debit => $_getN(3);
  @$pb.TagNumber(4)
  set debit($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasDebit() => $_has(3);
  @$pb.TagNumber(4)
  void clearDebit() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureDebit() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get credit => $_getN(4);
  @$pb.TagNumber(5)
  set credit($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCredit() => $_has(4);
  @$pb.TagNumber(5)
  void clearCredit() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureCredit() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.String get description => $_getSZ(5);
  @$pb.TagNumber(6)
  set description($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescription() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescription() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get employeeId => $_getI64(6);
  @$pb.TagNumber(7)
  set employeeId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEmployeeId() => $_has(6);
  @$pb.TagNumber(7)
  void clearEmployeeId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get allocationPercentage => $_getN(7);
  @$pb.TagNumber(8)
  set allocationPercentage($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAllocationPercentage() => $_has(7);
  @$pb.TagNumber(8)
  void clearAllocationPercentage() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<AnalysisAssignment> get analysis => $_getList(8);
}

class AnalysisDimension extends $pb.GeneratedMessage {
  factory AnalysisDimension({
    $fixnum.Int64? id,
    $core.int? slotNumber,
    $core.String? code,
    $core.String? name,
    $core.String? dimensionType,
    $core.bool? isActive,
    $core.bool? isRequired,
  }) {
    final result = AnalysisDimension._();
    if (id != null) result.id = id;
    if (slotNumber != null) result.slotNumber = slotNumber;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (dimensionType != null) result.dimensionType = dimensionType;
    if (isActive != null) result.isActive = isActive;
    if (isRequired != null) result.isRequired = isRequired;
    return result;
  }

  AnalysisDimension._();

  factory AnalysisDimension.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisDimension()..mergeFromBuffer(data, registry);
  factory AnalysisDimension.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisDimension()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisDimension',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: AnalysisDimension.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'slotNumber')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'dimensionType')
    ..aOB(6, _omitFieldNames ? '' : 'isActive')
    ..aOB(7, _omitFieldNames ? '' : 'isRequired')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimension clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimension copyWith(void Function(AnalysisDimension) updates) =>
      super.copyWith((message) => updates(message as AnalysisDimension))
          as AnalysisDimension;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AnalysisDimension() / AnalysisDimension.new instead')
  static AnalysisDimension create() => AnalysisDimension._();
  static $pb.GeneratedMessage $_createMessage() => AnalysisDimension._();
  @$core.override
  AnalysisDimension createEmptyInstance() => AnalysisDimension._();
  @$core.pragma('dart2js:noInline')
  static AnalysisDimension getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalysisDimension>(
          AnalysisDimension.$_createMessage);
  static AnalysisDimension? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get slotNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set slotNumber($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotNumber() => $_clearField(2);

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
  $core.String get dimensionType => $_getSZ(4);
  @$pb.TagNumber(5)
  set dimensionType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDimensionType() => $_has(4);
  @$pb.TagNumber(5)
  void clearDimensionType() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isActive => $_getBF(5);
  @$pb.TagNumber(6)
  set isActive($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsActive() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsActive() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isRequired => $_getBF(6);
  @$pb.TagNumber(7)
  set isRequired($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsRequired() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsRequired() => $_clearField(7);
}

class AnalysisDimensionValue extends $pb.GeneratedMessage {
  factory AnalysisDimensionValue({
    $fixnum.Int64? id,
    $fixnum.Int64? analysisDimensionId,
    $core.String? code,
    $core.String? name,
    $fixnum.Int64? parentId,
    $core.bool? isActive,
  }) {
    final result = AnalysisDimensionValue._();
    if (id != null) result.id = id;
    if (analysisDimensionId != null)
      result.analysisDimensionId = analysisDimensionId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (parentId != null) result.parentId = parentId;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  AnalysisDimensionValue._();

  factory AnalysisDimensionValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisDimensionValue()..mergeFromBuffer(data, registry);
  factory AnalysisDimensionValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisDimensionValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisDimensionValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: AnalysisDimensionValue.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'analysisDimensionId')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aInt64(5, _omitFieldNames ? '' : 'parentId')
    ..aOB(6, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimensionValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisDimensionValue copyWith(
          void Function(AnalysisDimensionValue) updates) =>
      super.copyWith((message) => updates(message as AnalysisDimensionValue))
          as AnalysisDimensionValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AnalysisDimensionValue() / AnalysisDimensionValue.new instead')
  static AnalysisDimensionValue create() => AnalysisDimensionValue._();
  static $pb.GeneratedMessage $_createMessage() => AnalysisDimensionValue._();
  @$core.override
  AnalysisDimensionValue createEmptyInstance() => AnalysisDimensionValue._();
  @$core.pragma('dart2js:noInline')
  static AnalysisDimensionValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalysisDimensionValue>(
          AnalysisDimensionValue.$_createMessage);
  static AnalysisDimensionValue? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get analysisDimensionId => $_getI64(1);
  @$pb.TagNumber(2)
  set analysisDimensionId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAnalysisDimensionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAnalysisDimensionId() => $_clearField(2);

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
  $fixnum.Int64 get parentId => $_getI64(4);
  @$pb.TagNumber(5)
  set parentId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasParentId() => $_has(4);
  @$pb.TagNumber(5)
  void clearParentId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isActive => $_getBF(5);
  @$pb.TagNumber(6)
  set isActive($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsActive() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsActive() => $_clearField(6);
}

class AnalysisAssignment extends $pb.GeneratedMessage {
  factory AnalysisAssignment({
    $fixnum.Int64? analysisDimensionId,
    $core.int? slotNumber,
    $fixnum.Int64? analysisDimensionValueId,
    $core.String? dimensionCode,
    $core.String? valueCode,
  }) {
    final result = AnalysisAssignment._();
    if (analysisDimensionId != null)
      result.analysisDimensionId = analysisDimensionId;
    if (slotNumber != null) result.slotNumber = slotNumber;
    if (analysisDimensionValueId != null)
      result.analysisDimensionValueId = analysisDimensionValueId;
    if (dimensionCode != null) result.dimensionCode = dimensionCode;
    if (valueCode != null) result.valueCode = valueCode;
    return result;
  }

  AnalysisAssignment._();

  factory AnalysisAssignment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisAssignment()..mergeFromBuffer(data, registry);
  factory AnalysisAssignment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisAssignment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisAssignment',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: AnalysisAssignment.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'analysisDimensionId')
    ..aI(2, _omitFieldNames ? '' : 'slotNumber')
    ..aInt64(3, _omitFieldNames ? '' : 'analysisDimensionValueId')
    ..aOS(4, _omitFieldNames ? '' : 'dimensionCode')
    ..aOS(5, _omitFieldNames ? '' : 'valueCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisAssignment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisAssignment copyWith(void Function(AnalysisAssignment) updates) =>
      super.copyWith((message) => updates(message as AnalysisAssignment))
          as AnalysisAssignment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AnalysisAssignment() / AnalysisAssignment.new instead')
  static AnalysisAssignment create() => AnalysisAssignment._();
  static $pb.GeneratedMessage $_createMessage() => AnalysisAssignment._();
  @$core.override
  AnalysisAssignment createEmptyInstance() => AnalysisAssignment._();
  @$core.pragma('dart2js:noInline')
  static AnalysisAssignment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalysisAssignment>(
          AnalysisAssignment.$_createMessage);
  static AnalysisAssignment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get analysisDimensionId => $_getI64(0);
  @$pb.TagNumber(1)
  set analysisDimensionId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAnalysisDimensionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAnalysisDimensionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get slotNumber => $_getIZ(1);
  @$pb.TagNumber(2)
  set slotNumber($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlotNumber() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlotNumber() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get analysisDimensionValueId => $_getI64(2);
  @$pb.TagNumber(3)
  set analysisDimensionValueId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAnalysisDimensionValueId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAnalysisDimensionValueId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get dimensionCode => $_getSZ(3);
  @$pb.TagNumber(4)
  set dimensionCode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDimensionCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearDimensionCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get valueCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set valueCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasValueCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearValueCode() => $_clearField(5);
}

class AccountMapping extends $pb.GeneratedMessage {
  factory AccountMapping({
    $fixnum.Int64? id,
    $core.String? componentType,
    $fixnum.Int64? componentId,
    $fixnum.Int64? debitAccountId,
    $fixnum.Int64? creditAccountId,
    $fixnum.Int64? payrollGroupId,
    $core.String? employeeCategory,
    $core.int? priority,
  }) {
    final result = AccountMapping._();
    if (id != null) result.id = id;
    if (componentType != null) result.componentType = componentType;
    if (componentId != null) result.componentId = componentId;
    if (debitAccountId != null) result.debitAccountId = debitAccountId;
    if (creditAccountId != null) result.creditAccountId = creditAccountId;
    if (payrollGroupId != null) result.payrollGroupId = payrollGroupId;
    if (employeeCategory != null) result.employeeCategory = employeeCategory;
    if (priority != null) result.priority = priority;
    return result;
  }

  AccountMapping._();

  factory AccountMapping.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AccountMapping()..mergeFromBuffer(data, registry);
  factory AccountMapping.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AccountMapping()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AccountMapping',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: AccountMapping.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'componentType')
    ..aInt64(3, _omitFieldNames ? '' : 'componentId')
    ..aInt64(4, _omitFieldNames ? '' : 'debitAccountId')
    ..aInt64(5, _omitFieldNames ? '' : 'creditAccountId')
    ..aInt64(6, _omitFieldNames ? '' : 'payrollGroupId')
    ..aOS(7, _omitFieldNames ? '' : 'employeeCategory')
    ..aI(8, _omitFieldNames ? '' : 'priority')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AccountMapping clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AccountMapping copyWith(void Function(AccountMapping) updates) =>
      super.copyWith((message) => updates(message as AccountMapping))
          as AccountMapping;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AccountMapping() / AccountMapping.new instead')
  static AccountMapping create() => AccountMapping._();
  static $pb.GeneratedMessage $_createMessage() => AccountMapping._();
  @$core.override
  AccountMapping createEmptyInstance() => AccountMapping._();
  @$core.pragma('dart2js:noInline')
  static AccountMapping getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AccountMapping>(
          AccountMapping.$_createMessage);
  static AccountMapping? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get componentType => $_getSZ(1);
  @$pb.TagNumber(2)
  set componentType($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasComponentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearComponentType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get componentId => $_getI64(2);
  @$pb.TagNumber(3)
  set componentId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasComponentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearComponentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get debitAccountId => $_getI64(3);
  @$pb.TagNumber(4)
  set debitAccountId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDebitAccountId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDebitAccountId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get creditAccountId => $_getI64(4);
  @$pb.TagNumber(5)
  set creditAccountId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreditAccountId() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreditAccountId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get payrollGroupId => $_getI64(5);
  @$pb.TagNumber(6)
  set payrollGroupId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPayrollGroupId() => $_has(5);
  @$pb.TagNumber(6)
  void clearPayrollGroupId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get employeeCategory => $_getSZ(6);
  @$pb.TagNumber(7)
  set employeeCategory($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEmployeeCategory() => $_has(6);
  @$pb.TagNumber(7)
  void clearEmployeeCategory() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get priority => $_getIZ(7);
  @$pb.TagNumber(8)
  set priority($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPriority() => $_has(7);
  @$pb.TagNumber(8)
  void clearPriority() => $_clearField(8);
}

class TrialBalanceRow extends $pb.GeneratedMessage {
  factory TrialBalanceRow({
    $fixnum.Int64? accountId,
    $core.String? code,
    $core.String? name,
    $core.String? type,
    $0.Money? debit,
    $0.Money? credit,
    $0.Money? balance,
  }) {
    final result = TrialBalanceRow._();
    if (accountId != null) result.accountId = accountId;
    if (code != null) result.code = code;
    if (name != null) result.name = name;
    if (type != null) result.type = type;
    if (debit != null) result.debit = debit;
    if (credit != null) result.credit = credit;
    if (balance != null) result.balance = balance;
    return result;
  }

  TrialBalanceRow._();

  factory TrialBalanceRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrialBalanceRow()..mergeFromBuffer(data, registry);
  factory TrialBalanceRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TrialBalanceRow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TrialBalanceRow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.accounting.v1'),
      createEmptyInstance: TrialBalanceRow.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'accountId')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'debit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'credit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'balance',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrialBalanceRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TrialBalanceRow copyWith(void Function(TrialBalanceRow) updates) =>
      super.copyWith((message) => updates(message as TrialBalanceRow))
          as TrialBalanceRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TrialBalanceRow() / TrialBalanceRow.new instead')
  static TrialBalanceRow create() => TrialBalanceRow._();
  static $pb.GeneratedMessage $_createMessage() => TrialBalanceRow._();
  @$core.override
  TrialBalanceRow createEmptyInstance() => TrialBalanceRow._();
  @$core.pragma('dart2js:noInline')
  static TrialBalanceRow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TrialBalanceRow>(
          TrialBalanceRow.$_createMessage);
  static TrialBalanceRow? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get accountId => $_getI64(0);
  @$pb.TagNumber(1)
  set accountId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccountId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccountId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get code => $_getSZ(1);
  @$pb.TagNumber(2)
  set code($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get debit => $_getN(4);
  @$pb.TagNumber(5)
  set debit($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDebit() => $_has(4);
  @$pb.TagNumber(5)
  void clearDebit() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureDebit() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get credit => $_getN(5);
  @$pb.TagNumber(6)
  set credit($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCredit() => $_has(5);
  @$pb.TagNumber(6)
  void clearCredit() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureCredit() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get balance => $_getN(6);
  @$pb.TagNumber(7)
  set balance($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasBalance() => $_has(6);
  @$pb.TagNumber(7)
  void clearBalance() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureBalance() => $_ensure(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
