// This is a generated file - do not edit.
//
// Generated from organization/v1/organization.proto.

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

class Organization extends $pb.GeneratedMessage {
  factory Organization({
    $fixnum.Int64? id,
    $core.String? name,
    $core.String? code,
    $core.String? slug,
    $core.String? countryCode,
    $core.String? baseCurrency,
    $core.String? timezone,
    $core.String? status,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? settings,
    $0.AuditInfo? audit,
  }) {
    final result = Organization._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (slug != null) result.slug = slug;
    if (countryCode != null) result.countryCode = countryCode;
    if (baseCurrency != null) result.baseCurrency = baseCurrency;
    if (timezone != null) result.timezone = timezone;
    if (status != null) result.status = status;
    if (settings != null) result.settings.addEntries(settings);
    if (audit != null) result.audit = audit;
    return result;
  }

  Organization._();

  factory Organization.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Organization()..mergeFromBuffer(data, registry);
  factory Organization.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Organization()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Organization',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: Organization.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'code')
    ..aOS(4, _omitFieldNames ? '' : 'slug')
    ..aOS(5, _omitFieldNames ? '' : 'countryCode')
    ..aOS(6, _omitFieldNames ? '' : 'baseCurrency')
    ..aOS(7, _omitFieldNames ? '' : 'timezone')
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..m<$core.String, $core.String>(9, _omitFieldNames ? '' : 'settings',
        entryClassName: 'Organization.SettingsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.organization.v1'))
    ..aOM<$0.AuditInfo>(10, _omitFieldNames ? '' : 'audit',
        subBuilder: $0.AuditInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Organization clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Organization copyWith(void Function(Organization) updates) =>
      super.copyWith((message) => updates(message as Organization))
          as Organization;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Organization() / Organization.new instead')
  static Organization create() => Organization._();
  static $pb.GeneratedMessage $_createMessage() => Organization._();
  @$core.override
  Organization createEmptyInstance() => Organization._();
  @$core.pragma('dart2js:noInline')
  static Organization getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Organization>(
          Organization.$_createMessage);
  static Organization? _defaultInstance;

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

  @$pb.TagNumber(4)
  $core.String get slug => $_getSZ(3);
  @$pb.TagNumber(4)
  set slug($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSlug() => $_has(3);
  @$pb.TagNumber(4)
  void clearSlug() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get countryCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set countryCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCountryCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearCountryCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get baseCurrency => $_getSZ(5);
  @$pb.TagNumber(6)
  set baseCurrency($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBaseCurrency() => $_has(5);
  @$pb.TagNumber(6)
  void clearBaseCurrency() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get timezone => $_getSZ(6);
  @$pb.TagNumber(7)
  set timezone($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTimezone() => $_has(6);
  @$pb.TagNumber(7)
  void clearTimezone() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbMap<$core.String, $core.String> get settings => $_getMap(8);

  @$pb.TagNumber(10)
  $0.AuditInfo get audit => $_getN(9);
  @$pb.TagNumber(10)
  set audit($0.AuditInfo value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasAudit() => $_has(9);
  @$pb.TagNumber(10)
  void clearAudit() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.AuditInfo ensureAudit() => $_ensure(9);
}

class LegalEntity extends $pb.GeneratedMessage {
  factory LegalEntity({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? name,
    $core.String? code,
    $core.String? tin,
    $core.String? ssnitEmployerNumber,
    $core.String? currency,
    $core.int? fiscalYearStartMonth,
    $core.String? status,
  }) {
    final result = LegalEntity._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (tin != null) result.tin = tin;
    if (ssnitEmployerNumber != null)
      result.ssnitEmployerNumber = ssnitEmployerNumber;
    if (currency != null) result.currency = currency;
    if (fiscalYearStartMonth != null)
      result.fiscalYearStartMonth = fiscalYearStartMonth;
    if (status != null) result.status = status;
    return result;
  }

  LegalEntity._();

  factory LegalEntity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LegalEntity()..mergeFromBuffer(data, registry);
  factory LegalEntity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LegalEntity()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LegalEntity',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: LegalEntity.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(5, _omitFieldNames ? '' : 'tin')
    ..aOS(6, _omitFieldNames ? '' : 'ssnitEmployerNumber')
    ..aOS(7, _omitFieldNames ? '' : 'currency')
    ..aI(8, _omitFieldNames ? '' : 'fiscalYearStartMonth')
    ..aOS(9, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LegalEntity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LegalEntity copyWith(void Function(LegalEntity) updates) =>
      super.copyWith((message) => updates(message as LegalEntity))
          as LegalEntity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LegalEntity() / LegalEntity.new instead')
  static LegalEntity create() => LegalEntity._();
  static $pb.GeneratedMessage $_createMessage() => LegalEntity._();
  @$core.override
  LegalEntity createEmptyInstance() => LegalEntity._();
  @$core.pragma('dart2js:noInline')
  static LegalEntity getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LegalEntity>(
          LegalEntity.$_createMessage);
  static LegalEntity? _defaultInstance;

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

  @$pb.TagNumber(5)
  $core.String get tin => $_getSZ(4);
  @$pb.TagNumber(5)
  set tin($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTin() => $_has(4);
  @$pb.TagNumber(5)
  void clearTin() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get ssnitEmployerNumber => $_getSZ(5);
  @$pb.TagNumber(6)
  set ssnitEmployerNumber($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSsnitEmployerNumber() => $_has(5);
  @$pb.TagNumber(6)
  void clearSsnitEmployerNumber() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get currency => $_getSZ(6);
  @$pb.TagNumber(7)
  set currency($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCurrency() => $_has(6);
  @$pb.TagNumber(7)
  void clearCurrency() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get fiscalYearStartMonth => $_getIZ(7);
  @$pb.TagNumber(8)
  set fiscalYearStartMonth($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFiscalYearStartMonth() => $_has(7);
  @$pb.TagNumber(8)
  void clearFiscalYearStartMonth() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get status => $_getSZ(8);
  @$pb.TagNumber(9)
  set status($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStatus() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatus() => $_clearField(9);
}

class Branch extends $pb.GeneratedMessage {
  factory Branch({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? legalEntityId,
    $core.String? name,
    $core.String? code,
    $core.String? city,
    $core.String? region,
    $core.bool? isHeadOffice,
    $core.String? status,
  }) {
    final result = Branch._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (legalEntityId != null) result.legalEntityId = legalEntityId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (city != null) result.city = city;
    if (region != null) result.region = region;
    if (isHeadOffice != null) result.isHeadOffice = isHeadOffice;
    if (status != null) result.status = status;
    return result;
  }

  Branch._();

  factory Branch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Branch()..mergeFromBuffer(data, registry);
  factory Branch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Branch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Branch',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: Branch.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'legalEntityId')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'code')
    ..aOS(6, _omitFieldNames ? '' : 'city')
    ..aOS(7, _omitFieldNames ? '' : 'region')
    ..aOB(8, _omitFieldNames ? '' : 'isHeadOffice')
    ..aOS(9, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Branch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Branch copyWith(void Function(Branch) updates) =>
      super.copyWith((message) => updates(message as Branch)) as Branch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Branch() / Branch.new instead')
  static Branch create() => Branch._();
  static $pb.GeneratedMessage $_createMessage() => Branch._();
  @$core.override
  Branch createEmptyInstance() => Branch._();
  @$core.pragma('dart2js:noInline')
  static Branch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Branch>(Branch.$_createMessage);
  static Branch? _defaultInstance;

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
  $fixnum.Int64 get legalEntityId => $_getI64(2);
  @$pb.TagNumber(3)
  set legalEntityId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLegalEntityId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLegalEntityId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get code => $_getSZ(4);
  @$pb.TagNumber(5)
  set code($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get city => $_getSZ(5);
  @$pb.TagNumber(6)
  set city($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCity() => $_has(5);
  @$pb.TagNumber(6)
  void clearCity() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get region => $_getSZ(6);
  @$pb.TagNumber(7)
  set region($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRegion() => $_has(6);
  @$pb.TagNumber(7)
  void clearRegion() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isHeadOffice => $_getBF(7);
  @$pb.TagNumber(8)
  set isHeadOffice($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsHeadOffice() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsHeadOffice() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get status => $_getSZ(8);
  @$pb.TagNumber(9)
  set status($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStatus() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatus() => $_clearField(9);
}

class Department extends $pb.GeneratedMessage {
  factory Department({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? branchId,
    $fixnum.Int64? parentId,
    $core.String? name,
    $core.String? code,
    $fixnum.Int64? managerEmployeeId,
    $core.String? status,
  }) {
    final result = Department._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (branchId != null) result.branchId = branchId;
    if (parentId != null) result.parentId = parentId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (managerEmployeeId != null) result.managerEmployeeId = managerEmployeeId;
    if (status != null) result.status = status;
    return result;
  }

  Department._();

  factory Department.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Department()..mergeFromBuffer(data, registry);
  factory Department.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Department()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Department',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: Department.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'branchId')
    ..aInt64(4, _omitFieldNames ? '' : 'parentId')
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..aOS(6, _omitFieldNames ? '' : 'code')
    ..aInt64(7, _omitFieldNames ? '' : 'managerEmployeeId')
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Department clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Department copyWith(void Function(Department) updates) =>
      super.copyWith((message) => updates(message as Department)) as Department;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Department() / Department.new instead')
  static Department create() => Department._();
  static $pb.GeneratedMessage $_createMessage() => Department._();
  @$core.override
  Department createEmptyInstance() => Department._();
  @$core.pragma('dart2js:noInline')
  static Department getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Department>(Department.$_createMessage);
  static Department? _defaultInstance;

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
  $fixnum.Int64 get branchId => $_getI64(2);
  @$pb.TagNumber(3)
  set branchId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBranchId() => $_has(2);
  @$pb.TagNumber(3)
  void clearBranchId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get parentId => $_getI64(3);
  @$pb.TagNumber(4)
  set parentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearParentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(4);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get code => $_getSZ(5);
  @$pb.TagNumber(6)
  set code($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearCode() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get managerEmployeeId => $_getI64(6);
  @$pb.TagNumber(7)
  set managerEmployeeId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasManagerEmployeeId() => $_has(6);
  @$pb.TagNumber(7)
  void clearManagerEmployeeId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);
}

class CostCentre extends $pb.GeneratedMessage {
  factory CostCentre({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? branchId,
    $fixnum.Int64? departmentId,
    $core.String? name,
    $core.String? code,
    $core.bool? isActive,
  }) {
    final result = CostCentre._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (branchId != null) result.branchId = branchId;
    if (departmentId != null) result.departmentId = departmentId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  CostCentre._();

  factory CostCentre.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CostCentre()..mergeFromBuffer(data, registry);
  factory CostCentre.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CostCentre()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CostCentre',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: CostCentre.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'branchId')
    ..aInt64(4, _omitFieldNames ? '' : 'departmentId')
    ..aOS(5, _omitFieldNames ? '' : 'name')
    ..aOS(6, _omitFieldNames ? '' : 'code')
    ..aOB(7, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CostCentre clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CostCentre copyWith(void Function(CostCentre) updates) =>
      super.copyWith((message) => updates(message as CostCentre)) as CostCentre;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CostCentre() / CostCentre.new instead')
  static CostCentre create() => CostCentre._();
  static $pb.GeneratedMessage $_createMessage() => CostCentre._();
  @$core.override
  CostCentre createEmptyInstance() => CostCentre._();
  @$core.pragma('dart2js:noInline')
  static CostCentre getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CostCentre>(CostCentre.$_createMessage);
  static CostCentre? _defaultInstance;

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
  $fixnum.Int64 get branchId => $_getI64(2);
  @$pb.TagNumber(3)
  set branchId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBranchId() => $_has(2);
  @$pb.TagNumber(3)
  void clearBranchId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get departmentId => $_getI64(3);
  @$pb.TagNumber(4)
  set departmentId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDepartmentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDepartmentId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get name => $_getSZ(4);
  @$pb.TagNumber(5)
  set name($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasName() => $_has(4);
  @$pb.TagNumber(5)
  void clearName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get code => $_getSZ(5);
  @$pb.TagNumber(6)
  set code($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearCode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isActive => $_getBF(6);
  @$pb.TagNumber(7)
  set isActive($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsActive() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsActive() => $_clearField(7);
}

class Project extends $pb.GeneratedMessage {
  factory Project({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? name,
    $core.String? code,
    $core.String? startDate,
    $core.String? endDate,
    $core.String? status,
  }) {
    final result = Project._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (status != null) result.status = status;
    return result;
  }

  Project._();

  factory Project.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Project()..mergeFromBuffer(data, registry);
  factory Project.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Project()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Project',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: Project.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(5, _omitFieldNames ? '' : 'startDate')
    ..aOS(6, _omitFieldNames ? '' : 'endDate')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Project clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Project copyWith(void Function(Project) updates) =>
      super.copyWith((message) => updates(message as Project)) as Project;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Project() / Project.new instead')
  static Project create() => Project._();
  static $pb.GeneratedMessage $_createMessage() => Project._();
  @$core.override
  Project createEmptyInstance() => Project._();
  @$core.pragma('dart2js:noInline')
  static Project getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Project>(Project.$_createMessage);
  static Project? _defaultInstance;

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

  @$pb.TagNumber(5)
  $core.String get startDate => $_getSZ(4);
  @$pb.TagNumber(5)
  set startDate($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStartDate() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartDate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get endDate => $_getSZ(5);
  @$pb.TagNumber(6)
  set endDate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEndDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);
}

class BusinessUnit extends $pb.GeneratedMessage {
  factory BusinessUnit({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? name,
    $core.String? code,
  }) {
    final result = BusinessUnit._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    return result;
  }

  BusinessUnit._();

  factory BusinessUnit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessUnit()..mergeFromBuffer(data, registry);
  factory BusinessUnit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessUnit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessUnit',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: BusinessUnit.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessUnit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessUnit copyWith(void Function(BusinessUnit) updates) =>
      super.copyWith((message) => updates(message as BusinessUnit))
          as BusinessUnit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BusinessUnit() / BusinessUnit.new instead')
  static BusinessUnit create() => BusinessUnit._();
  static $pb.GeneratedMessage $_createMessage() => BusinessUnit._();
  @$core.override
  BusinessUnit createEmptyInstance() => BusinessUnit._();
  @$core.pragma('dart2js:noInline')
  static BusinessUnit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BusinessUnit>(
          BusinessUnit.$_createMessage);
  static BusinessUnit? _defaultInstance;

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
}

class PayrollGroup extends $pb.GeneratedMessage {
  factory PayrollGroup({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? legalEntityId,
    $core.String? name,
    $core.String? code,
    $core.String? frequency,
    $core.String? currency,
    $core.int? paymentDay,
    $core.String? status,
  }) {
    final result = PayrollGroup._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (legalEntityId != null) result.legalEntityId = legalEntityId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (frequency != null) result.frequency = frequency;
    if (currency != null) result.currency = currency;
    if (paymentDay != null) result.paymentDay = paymentDay;
    if (status != null) result.status = status;
    return result;
  }

  PayrollGroup._();

  factory PayrollGroup.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollGroup()..mergeFromBuffer(data, registry);
  factory PayrollGroup.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PayrollGroup()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PayrollGroup',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: PayrollGroup.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'legalEntityId')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'code')
    ..aOS(6, _omitFieldNames ? '' : 'frequency')
    ..aOS(7, _omitFieldNames ? '' : 'currency')
    ..aI(8, _omitFieldNames ? '' : 'paymentDay')
    ..aOS(9, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollGroup clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PayrollGroup copyWith(void Function(PayrollGroup) updates) =>
      super.copyWith((message) => updates(message as PayrollGroup))
          as PayrollGroup;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PayrollGroup() / PayrollGroup.new instead')
  static PayrollGroup create() => PayrollGroup._();
  static $pb.GeneratedMessage $_createMessage() => PayrollGroup._();
  @$core.override
  PayrollGroup createEmptyInstance() => PayrollGroup._();
  @$core.pragma('dart2js:noInline')
  static PayrollGroup getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PayrollGroup>(
          PayrollGroup.$_createMessage);
  static PayrollGroup? _defaultInstance;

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
  $fixnum.Int64 get legalEntityId => $_getI64(2);
  @$pb.TagNumber(3)
  set legalEntityId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLegalEntityId() => $_has(2);
  @$pb.TagNumber(3)
  void clearLegalEntityId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get code => $_getSZ(4);
  @$pb.TagNumber(5)
  set code($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get frequency => $_getSZ(5);
  @$pb.TagNumber(6)
  set frequency($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFrequency() => $_has(5);
  @$pb.TagNumber(6)
  void clearFrequency() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get currency => $_getSZ(6);
  @$pb.TagNumber(7)
  set currency($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCurrency() => $_has(6);
  @$pb.TagNumber(7)
  void clearCurrency() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get paymentDay => $_getIZ(7);
  @$pb.TagNumber(8)
  set paymentDay($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPaymentDay() => $_has(7);
  @$pb.TagNumber(8)
  void clearPaymentDay() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get status => $_getSZ(8);
  @$pb.TagNumber(9)
  set status($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStatus() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatus() => $_clearField(9);
}

class AccountingPeriod extends $pb.GeneratedMessage {
  factory AccountingPeriod({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $core.String? name,
    $core.String? code,
    $core.String? startDate,
    $core.String? endDate,
    $core.String? status,
    $core.bool? isLocked,
  }) {
    final result = AccountingPeriod._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (name != null) result.name = name;
    if (code != null) result.code = code;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (status != null) result.status = status;
    if (isLocked != null) result.isLocked = isLocked;
    return result;
  }

  AccountingPeriod._();

  factory AccountingPeriod.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AccountingPeriod()..mergeFromBuffer(data, registry);
  factory AccountingPeriod.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AccountingPeriod()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AccountingPeriod',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: AccountingPeriod.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'code')
    ..aOS(5, _omitFieldNames ? '' : 'startDate')
    ..aOS(6, _omitFieldNames ? '' : 'endDate')
    ..aOS(7, _omitFieldNames ? '' : 'status')
    ..aOB(8, _omitFieldNames ? '' : 'isLocked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AccountingPeriod clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AccountingPeriod copyWith(void Function(AccountingPeriod) updates) =>
      super.copyWith((message) => updates(message as AccountingPeriod))
          as AccountingPeriod;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AccountingPeriod() / AccountingPeriod.new instead')
  static AccountingPeriod create() => AccountingPeriod._();
  static $pb.GeneratedMessage $_createMessage() => AccountingPeriod._();
  @$core.override
  AccountingPeriod createEmptyInstance() => AccountingPeriod._();
  @$core.pragma('dart2js:noInline')
  static AccountingPeriod getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AccountingPeriod>(
          AccountingPeriod.$_createMessage);
  static AccountingPeriod? _defaultInstance;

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

  @$pb.TagNumber(5)
  $core.String get startDate => $_getSZ(4);
  @$pb.TagNumber(5)
  set startDate($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStartDate() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartDate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get endDate => $_getSZ(5);
  @$pb.TagNumber(6)
  set endDate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEndDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get status => $_getSZ(6);
  @$pb.TagNumber(7)
  set status($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStatus() => $_has(6);
  @$pb.TagNumber(7)
  void clearStatus() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isLocked => $_getBF(7);
  @$pb.TagNumber(8)
  set isLocked($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsLocked() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsLocked() => $_clearField(8);
}

class OrganizationStructure extends $pb.GeneratedMessage {
  factory OrganizationStructure({
    Organization? organization,
    $core.Iterable<LegalEntity>? legalEntities,
    $core.Iterable<Branch>? branches,
    $core.Iterable<Department>? departments,
    $core.Iterable<CostCentre>? costCentres,
    $core.Iterable<Project>? projects,
    $core.Iterable<BusinessUnit>? businessUnits,
    $core.Iterable<PayrollGroup>? payrollGroups,
    $core.Iterable<AccountingPeriod>? accountingPeriods,
  }) {
    final result = OrganizationStructure._();
    if (organization != null) result.organization = organization;
    if (legalEntities != null) result.legalEntities.addAll(legalEntities);
    if (branches != null) result.branches.addAll(branches);
    if (departments != null) result.departments.addAll(departments);
    if (costCentres != null) result.costCentres.addAll(costCentres);
    if (projects != null) result.projects.addAll(projects);
    if (businessUnits != null) result.businessUnits.addAll(businessUnits);
    if (payrollGroups != null) result.payrollGroups.addAll(payrollGroups);
    if (accountingPeriods != null)
      result.accountingPeriods.addAll(accountingPeriods);
    return result;
  }

  OrganizationStructure._();

  factory OrganizationStructure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrganizationStructure()..mergeFromBuffer(data, registry);
  factory OrganizationStructure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OrganizationStructure()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OrganizationStructure',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'payroll.organization.v1'),
      createEmptyInstance: OrganizationStructure.$_createMessage)
    ..aOM<Organization>(1, _omitFieldNames ? '' : 'organization',
        subBuilder: Organization.$_createMessage)
    ..pPM<LegalEntity>(2, _omitFieldNames ? '' : 'legalEntities',
        subBuilder: LegalEntity.$_createMessage)
    ..pPM<Branch>(3, _omitFieldNames ? '' : 'branches',
        subBuilder: Branch.$_createMessage)
    ..pPM<Department>(4, _omitFieldNames ? '' : 'departments',
        subBuilder: Department.$_createMessage)
    ..pPM<CostCentre>(5, _omitFieldNames ? '' : 'costCentres',
        subBuilder: CostCentre.$_createMessage)
    ..pPM<Project>(6, _omitFieldNames ? '' : 'projects',
        subBuilder: Project.$_createMessage)
    ..pPM<BusinessUnit>(7, _omitFieldNames ? '' : 'businessUnits',
        subBuilder: BusinessUnit.$_createMessage)
    ..pPM<PayrollGroup>(8, _omitFieldNames ? '' : 'payrollGroups',
        subBuilder: PayrollGroup.$_createMessage)
    ..pPM<AccountingPeriod>(9, _omitFieldNames ? '' : 'accountingPeriods',
        subBuilder: AccountingPeriod.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrganizationStructure clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OrganizationStructure copyWith(
          void Function(OrganizationStructure) updates) =>
      super.copyWith((message) => updates(message as OrganizationStructure))
          as OrganizationStructure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use OrganizationStructure() / OrganizationStructure.new instead')
  static OrganizationStructure create() => OrganizationStructure._();
  static $pb.GeneratedMessage $_createMessage() => OrganizationStructure._();
  @$core.override
  OrganizationStructure createEmptyInstance() => OrganizationStructure._();
  @$core.pragma('dart2js:noInline')
  static OrganizationStructure getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OrganizationStructure>(
          OrganizationStructure.$_createMessage);
  static OrganizationStructure? _defaultInstance;

  @$pb.TagNumber(1)
  Organization get organization => $_getN(0);
  @$pb.TagNumber(1)
  set organization(Organization value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOrganization() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrganization() => $_clearField(1);
  @$pb.TagNumber(1)
  Organization ensureOrganization() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<LegalEntity> get legalEntities => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Branch> get branches => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<Department> get departments => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<CostCentre> get costCentres => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<Project> get projects => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<BusinessUnit> get businessUnits => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<PayrollGroup> get payrollGroups => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<AccountingPeriod> get accountingPeriods => $_getList(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
