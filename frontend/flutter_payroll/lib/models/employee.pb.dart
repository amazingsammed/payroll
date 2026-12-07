// This is a generated file - do not edit.
//
// Generated from employee.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'employee.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'employee.pbenum.dart';

class EmployeeP extends $pb.GeneratedMessage {
  factory EmployeeP({
    $core.int? id,
    $core.String? code,
    $core.String? firstName,
    $core.String? lastName,
    $core.String? otherName,
    $core.String? department,
    EmployeeType? type,
    $core.String? location,
    $core.String? rank,
    $core.String? ssfNumber,
    $core.String? bank,
    $core.String? accountNumber,
    $core.String? dateOfBirth,
    $core.String? sex,
    $core.String? maritalStatus,
    $core.int? numberOfChildren,
    $core.String? tinNumber,
    $core.String? address,
    $core.String? email,
    $core.String? currencyCode,
    EmployeeStatus? status,
    $core.String? division,
    $core.String? createdBy,
    $core.String? createdAt,
    $core.String? deletedAt,
    $core.String? updatedAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (code != null) result.code = code;
    if (firstName != null) result.firstName = firstName;
    if (lastName != null) result.lastName = lastName;
    if (otherName != null) result.otherName = otherName;
    if (department != null) result.department = department;
    if (type != null) result.type = type;
    if (location != null) result.location = location;
    if (rank != null) result.rank = rank;
    if (ssfNumber != null) result.ssfNumber = ssfNumber;
    if (bank != null) result.bank = bank;
    if (accountNumber != null) result.accountNumber = accountNumber;
    if (dateOfBirth != null) result.dateOfBirth = dateOfBirth;
    if (sex != null) result.sex = sex;
    if (maritalStatus != null) result.maritalStatus = maritalStatus;
    if (numberOfChildren != null) result.numberOfChildren = numberOfChildren;
    if (tinNumber != null) result.tinNumber = tinNumber;
    if (address != null) result.address = address;
    if (email != null) result.email = email;
    if (currencyCode != null) result.currencyCode = currencyCode;
    if (status != null) result.status = status;
    if (division != null) result.division = division;
    if (createdBy != null) result.createdBy = createdBy;
    if (createdAt != null) result.createdAt = createdAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    return result;
  }

  EmployeeP._();

  factory EmployeeP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EmployeeP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'payroll'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'code')
    ..aOS(3, _omitFieldNames ? '' : 'firstName')
    ..aOS(4, _omitFieldNames ? '' : 'lastName')
    ..aOS(5, _omitFieldNames ? '' : 'otherName')
    ..aOS(6, _omitFieldNames ? '' : 'department')
    ..aE<EmployeeType>(7, _omitFieldNames ? '' : 'type',
        enumValues: EmployeeType.values)
    ..aOS(8, _omitFieldNames ? '' : 'location')
    ..aOS(9, _omitFieldNames ? '' : 'rank')
    ..aOS(10, _omitFieldNames ? '' : 'ssfNumber')
    ..aOS(11, _omitFieldNames ? '' : 'bank')
    ..aOS(12, _omitFieldNames ? '' : 'accountNumber')
    ..aOS(13, _omitFieldNames ? '' : 'dateOfBirth')
    ..aOS(14, _omitFieldNames ? '' : 'sex')
    ..aOS(15, _omitFieldNames ? '' : 'maritalStatus')
    ..aI(16, _omitFieldNames ? '' : 'numberOfChildren')
    ..aOS(17, _omitFieldNames ? '' : 'tinNumber')
    ..aOS(18, _omitFieldNames ? '' : 'address')
    ..aOS(19, _omitFieldNames ? '' : 'email')
    ..aOS(20, _omitFieldNames ? '' : 'currencyCode')
    ..aE<EmployeeStatus>(21, _omitFieldNames ? '' : 'status',
        enumValues: EmployeeStatus.values)
    ..aOS(22, _omitFieldNames ? '' : 'division')
    ..aOS(23, _omitFieldNames ? '' : 'createdBy')
    ..aOS(24, _omitFieldNames ? '' : 'createdAt')
    ..aOS(25, _omitFieldNames ? '' : 'deletedAt')
    ..aOS(26, _omitFieldNames ? '' : 'updatedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeP copyWith(void Function(EmployeeP) updates) =>
      super.copyWith((message) => updates(message as EmployeeP)) as EmployeeP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EmployeeP create() => EmployeeP._();
  @$core.override
  EmployeeP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static EmployeeP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmployeeP>(create);
  static EmployeeP? _defaultInstance;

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
  $core.String get firstName => $_getSZ(2);
  @$pb.TagNumber(3)
  set firstName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFirstName() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get lastName => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLastName() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get otherName => $_getSZ(4);
  @$pb.TagNumber(5)
  set otherName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOtherName() => $_has(4);
  @$pb.TagNumber(5)
  void clearOtherName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get department => $_getSZ(5);
  @$pb.TagNumber(6)
  set department($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDepartment() => $_has(5);
  @$pb.TagNumber(6)
  void clearDepartment() => $_clearField(6);

  @$pb.TagNumber(7)
  EmployeeType get type => $_getN(6);
  @$pb.TagNumber(7)
  set type(EmployeeType value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasType() => $_has(6);
  @$pb.TagNumber(7)
  void clearType() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get location => $_getSZ(7);
  @$pb.TagNumber(8)
  set location($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLocation() => $_has(7);
  @$pb.TagNumber(8)
  void clearLocation() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get rank => $_getSZ(8);
  @$pb.TagNumber(9)
  set rank($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRank() => $_has(8);
  @$pb.TagNumber(9)
  void clearRank() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get ssfNumber => $_getSZ(9);
  @$pb.TagNumber(10)
  set ssfNumber($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSsfNumber() => $_has(9);
  @$pb.TagNumber(10)
  void clearSsfNumber() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get bank => $_getSZ(10);
  @$pb.TagNumber(11)
  set bank($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasBank() => $_has(10);
  @$pb.TagNumber(11)
  void clearBank() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get accountNumber => $_getSZ(11);
  @$pb.TagNumber(12)
  set accountNumber($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAccountNumber() => $_has(11);
  @$pb.TagNumber(12)
  void clearAccountNumber() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get dateOfBirth => $_getSZ(12);
  @$pb.TagNumber(13)
  set dateOfBirth($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasDateOfBirth() => $_has(12);
  @$pb.TagNumber(13)
  void clearDateOfBirth() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get sex => $_getSZ(13);
  @$pb.TagNumber(14)
  set sex($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSex() => $_has(13);
  @$pb.TagNumber(14)
  void clearSex() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get maritalStatus => $_getSZ(14);
  @$pb.TagNumber(15)
  set maritalStatus($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasMaritalStatus() => $_has(14);
  @$pb.TagNumber(15)
  void clearMaritalStatus() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get numberOfChildren => $_getIZ(15);
  @$pb.TagNumber(16)
  set numberOfChildren($core.int value) => $_setSignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasNumberOfChildren() => $_has(15);
  @$pb.TagNumber(16)
  void clearNumberOfChildren() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get tinNumber => $_getSZ(16);
  @$pb.TagNumber(17)
  set tinNumber($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasTinNumber() => $_has(16);
  @$pb.TagNumber(17)
  void clearTinNumber() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get address => $_getSZ(17);
  @$pb.TagNumber(18)
  set address($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAddress() => $_has(17);
  @$pb.TagNumber(18)
  void clearAddress() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get email => $_getSZ(18);
  @$pb.TagNumber(19)
  set email($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasEmail() => $_has(18);
  @$pb.TagNumber(19)
  void clearEmail() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get currencyCode => $_getSZ(19);
  @$pb.TagNumber(20)
  set currencyCode($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasCurrencyCode() => $_has(19);
  @$pb.TagNumber(20)
  void clearCurrencyCode() => $_clearField(20);

  @$pb.TagNumber(21)
  EmployeeStatus get status => $_getN(20);
  @$pb.TagNumber(21)
  set status(EmployeeStatus value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasStatus() => $_has(20);
  @$pb.TagNumber(21)
  void clearStatus() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get division => $_getSZ(21);
  @$pb.TagNumber(22)
  set division($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasDivision() => $_has(21);
  @$pb.TagNumber(22)
  void clearDivision() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get createdBy => $_getSZ(22);
  @$pb.TagNumber(23)
  set createdBy($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasCreatedBy() => $_has(22);
  @$pb.TagNumber(23)
  void clearCreatedBy() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get createdAt => $_getSZ(23);
  @$pb.TagNumber(24)
  set createdAt($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasCreatedAt() => $_has(23);
  @$pb.TagNumber(24)
  void clearCreatedAt() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get deletedAt => $_getSZ(24);
  @$pb.TagNumber(25)
  set deletedAt($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasDeletedAt() => $_has(24);
  @$pb.TagNumber(25)
  void clearDeletedAt() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get updatedAt => $_getSZ(25);
  @$pb.TagNumber(26)
  set updatedAt($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasUpdatedAt() => $_has(25);
  @$pb.TagNumber(26)
  void clearUpdatedAt() => $_clearField(26);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
