// This is a generated file - do not edit.
//
// Generated from employee/v1/employee.proto.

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
import 'employee.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'employee.pbenum.dart';

class Employee extends $pb.GeneratedMessage {
  factory Employee({
    $fixnum.Int64? id,
    $fixnum.Int64? organizationId,
    $fixnum.Int64? legalEntityId,
    $core.String? employeeNumber,
    $core.String? firstName,
    $core.String? middleName,
    $core.String? lastName,
    $core.String? fullName,
    $core.String? dateOfBirth,
    $core.String? gender,
    $core.String? nationality,
    $core.String? ghanaCardNumber,
    $core.String? phone,
    $core.String? email,
    $core.String? residentialAddress,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? nextOfKin,
    EmploymentStatus? employmentStatus,
    $core.String? employmentType,
    $core.String? contractType,
    $core.String? employmentDate,
    $core.String? jobTitle,
    $fixnum.Int64? positionId,
    $fixnum.Int64? jobGradeId,
    $fixnum.Int64? salaryStepId,
    $fixnum.Int64? departmentId,
    $fixnum.Int64? branchId,
    $fixnum.Int64? costCentreId,
    $fixnum.Int64? businessUnitId,
    $fixnum.Int64? payrollGroupId,
    $fixnum.Int64? supervisorId,
    $core.String? employeeCategory,
    $core.String? tin,
    $core.String? ssnitNumber,
    $core.String? taxResidency,
    $core.bool? secondaryEmployment,
    $0.Money? currentBasicSalary,
    $0.AuditInfo? audit,
  }) {
    final result = Employee._();
    if (id != null) result.id = id;
    if (organizationId != null) result.organizationId = organizationId;
    if (legalEntityId != null) result.legalEntityId = legalEntityId;
    if (employeeNumber != null) result.employeeNumber = employeeNumber;
    if (firstName != null) result.firstName = firstName;
    if (middleName != null) result.middleName = middleName;
    if (lastName != null) result.lastName = lastName;
    if (fullName != null) result.fullName = fullName;
    if (dateOfBirth != null) result.dateOfBirth = dateOfBirth;
    if (gender != null) result.gender = gender;
    if (nationality != null) result.nationality = nationality;
    if (ghanaCardNumber != null) result.ghanaCardNumber = ghanaCardNumber;
    if (phone != null) result.phone = phone;
    if (email != null) result.email = email;
    if (residentialAddress != null)
      result.residentialAddress = residentialAddress;
    if (nextOfKin != null) result.nextOfKin.addEntries(nextOfKin);
    if (employmentStatus != null) result.employmentStatus = employmentStatus;
    if (employmentType != null) result.employmentType = employmentType;
    if (contractType != null) result.contractType = contractType;
    if (employmentDate != null) result.employmentDate = employmentDate;
    if (jobTitle != null) result.jobTitle = jobTitle;
    if (positionId != null) result.positionId = positionId;
    if (jobGradeId != null) result.jobGradeId = jobGradeId;
    if (salaryStepId != null) result.salaryStepId = salaryStepId;
    if (departmentId != null) result.departmentId = departmentId;
    if (branchId != null) result.branchId = branchId;
    if (costCentreId != null) result.costCentreId = costCentreId;
    if (businessUnitId != null) result.businessUnitId = businessUnitId;
    if (payrollGroupId != null) result.payrollGroupId = payrollGroupId;
    if (supervisorId != null) result.supervisorId = supervisorId;
    if (employeeCategory != null) result.employeeCategory = employeeCategory;
    if (tin != null) result.tin = tin;
    if (ssnitNumber != null) result.ssnitNumber = ssnitNumber;
    if (taxResidency != null) result.taxResidency = taxResidency;
    if (secondaryEmployment != null)
      result.secondaryEmployment = secondaryEmployment;
    if (currentBasicSalary != null)
      result.currentBasicSalary = currentBasicSalary;
    if (audit != null) result.audit = audit;
    return result;
  }

  Employee._();

  factory Employee.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Employee()..mergeFromBuffer(data, registry);
  factory Employee.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Employee()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Employee',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: Employee.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'organizationId')
    ..aInt64(3, _omitFieldNames ? '' : 'legalEntityId')
    ..aOS(4, _omitFieldNames ? '' : 'employeeNumber')
    ..aOS(5, _omitFieldNames ? '' : 'firstName')
    ..aOS(6, _omitFieldNames ? '' : 'middleName')
    ..aOS(7, _omitFieldNames ? '' : 'lastName')
    ..aOS(8, _omitFieldNames ? '' : 'fullName')
    ..aOS(9, _omitFieldNames ? '' : 'dateOfBirth')
    ..aOS(10, _omitFieldNames ? '' : 'gender')
    ..aOS(11, _omitFieldNames ? '' : 'nationality')
    ..aOS(12, _omitFieldNames ? '' : 'ghanaCardNumber')
    ..aOS(13, _omitFieldNames ? '' : 'phone')
    ..aOS(14, _omitFieldNames ? '' : 'email')
    ..aOS(15, _omitFieldNames ? '' : 'residentialAddress')
    ..m<$core.String, $core.String>(16, _omitFieldNames ? '' : 'nextOfKin',
        entryClassName: 'Employee.NextOfKinEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.employee.v1'))
    ..aE<EmploymentStatus>(17, _omitFieldNames ? '' : 'employmentStatus',
        enumValues: EmploymentStatus.values)
    ..aOS(18, _omitFieldNames ? '' : 'employmentType')
    ..aOS(19, _omitFieldNames ? '' : 'contractType')
    ..aOS(20, _omitFieldNames ? '' : 'employmentDate')
    ..aOS(21, _omitFieldNames ? '' : 'jobTitle')
    ..aInt64(22, _omitFieldNames ? '' : 'positionId')
    ..aInt64(23, _omitFieldNames ? '' : 'jobGradeId')
    ..aInt64(24, _omitFieldNames ? '' : 'salaryStepId')
    ..aInt64(25, _omitFieldNames ? '' : 'departmentId')
    ..aInt64(26, _omitFieldNames ? '' : 'branchId')
    ..aInt64(27, _omitFieldNames ? '' : 'costCentreId')
    ..aInt64(28, _omitFieldNames ? '' : 'businessUnitId')
    ..aInt64(29, _omitFieldNames ? '' : 'payrollGroupId')
    ..aInt64(30, _omitFieldNames ? '' : 'supervisorId')
    ..aOS(31, _omitFieldNames ? '' : 'employeeCategory')
    ..aOS(32, _omitFieldNames ? '' : 'tin')
    ..aOS(33, _omitFieldNames ? '' : 'ssnitNumber')
    ..aOS(34, _omitFieldNames ? '' : 'taxResidency')
    ..aOB(35, _omitFieldNames ? '' : 'secondaryEmployment')
    ..aOM<$0.Money>(36, _omitFieldNames ? '' : 'currentBasicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.AuditInfo>(37, _omitFieldNames ? '' : 'audit',
        subBuilder: $0.AuditInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Employee clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Employee copyWith(void Function(Employee) updates) =>
      super.copyWith((message) => updates(message as Employee)) as Employee;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Employee() / Employee.new instead')
  static Employee create() => Employee._();
  static $pb.GeneratedMessage $_createMessage() => Employee._();
  @$core.override
  Employee createEmptyInstance() => Employee._();
  @$core.pragma('dart2js:noInline')
  static Employee getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Employee>(Employee.$_createMessage);
  static Employee? _defaultInstance;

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
  $core.String get employeeNumber => $_getSZ(3);
  @$pb.TagNumber(4)
  set employeeNumber($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEmployeeNumber() => $_has(3);
  @$pb.TagNumber(4)
  void clearEmployeeNumber() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get firstName => $_getSZ(4);
  @$pb.TagNumber(5)
  set firstName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFirstName() => $_has(4);
  @$pb.TagNumber(5)
  void clearFirstName() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get middleName => $_getSZ(5);
  @$pb.TagNumber(6)
  set middleName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMiddleName() => $_has(5);
  @$pb.TagNumber(6)
  void clearMiddleName() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get lastName => $_getSZ(6);
  @$pb.TagNumber(7)
  set lastName($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastName() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastName() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get fullName => $_getSZ(7);
  @$pb.TagNumber(8)
  set fullName($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFullName() => $_has(7);
  @$pb.TagNumber(8)
  void clearFullName() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get dateOfBirth => $_getSZ(8);
  @$pb.TagNumber(9)
  set dateOfBirth($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDateOfBirth() => $_has(8);
  @$pb.TagNumber(9)
  void clearDateOfBirth() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get gender => $_getSZ(9);
  @$pb.TagNumber(10)
  set gender($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasGender() => $_has(9);
  @$pb.TagNumber(10)
  void clearGender() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get nationality => $_getSZ(10);
  @$pb.TagNumber(11)
  set nationality($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasNationality() => $_has(10);
  @$pb.TagNumber(11)
  void clearNationality() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get ghanaCardNumber => $_getSZ(11);
  @$pb.TagNumber(12)
  set ghanaCardNumber($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasGhanaCardNumber() => $_has(11);
  @$pb.TagNumber(12)
  void clearGhanaCardNumber() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get phone => $_getSZ(12);
  @$pb.TagNumber(13)
  set phone($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasPhone() => $_has(12);
  @$pb.TagNumber(13)
  void clearPhone() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get email => $_getSZ(13);
  @$pb.TagNumber(14)
  set email($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasEmail() => $_has(13);
  @$pb.TagNumber(14)
  void clearEmail() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get residentialAddress => $_getSZ(14);
  @$pb.TagNumber(15)
  set residentialAddress($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasResidentialAddress() => $_has(14);
  @$pb.TagNumber(15)
  void clearResidentialAddress() => $_clearField(15);

  @$pb.TagNumber(16)
  $pb.PbMap<$core.String, $core.String> get nextOfKin => $_getMap(15);

  @$pb.TagNumber(17)
  EmploymentStatus get employmentStatus => $_getN(16);
  @$pb.TagNumber(17)
  set employmentStatus(EmploymentStatus value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasEmploymentStatus() => $_has(16);
  @$pb.TagNumber(17)
  void clearEmploymentStatus() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get employmentType => $_getSZ(17);
  @$pb.TagNumber(18)
  set employmentType($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasEmploymentType() => $_has(17);
  @$pb.TagNumber(18)
  void clearEmploymentType() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get contractType => $_getSZ(18);
  @$pb.TagNumber(19)
  set contractType($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasContractType() => $_has(18);
  @$pb.TagNumber(19)
  void clearContractType() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get employmentDate => $_getSZ(19);
  @$pb.TagNumber(20)
  set employmentDate($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasEmploymentDate() => $_has(19);
  @$pb.TagNumber(20)
  void clearEmploymentDate() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get jobTitle => $_getSZ(20);
  @$pb.TagNumber(21)
  set jobTitle($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasJobTitle() => $_has(20);
  @$pb.TagNumber(21)
  void clearJobTitle() => $_clearField(21);

  @$pb.TagNumber(22)
  $fixnum.Int64 get positionId => $_getI64(21);
  @$pb.TagNumber(22)
  set positionId($fixnum.Int64 value) => $_setInt64(21, value);
  @$pb.TagNumber(22)
  $core.bool hasPositionId() => $_has(21);
  @$pb.TagNumber(22)
  void clearPositionId() => $_clearField(22);

  @$pb.TagNumber(23)
  $fixnum.Int64 get jobGradeId => $_getI64(22);
  @$pb.TagNumber(23)
  set jobGradeId($fixnum.Int64 value) => $_setInt64(22, value);
  @$pb.TagNumber(23)
  $core.bool hasJobGradeId() => $_has(22);
  @$pb.TagNumber(23)
  void clearJobGradeId() => $_clearField(23);

  @$pb.TagNumber(24)
  $fixnum.Int64 get salaryStepId => $_getI64(23);
  @$pb.TagNumber(24)
  set salaryStepId($fixnum.Int64 value) => $_setInt64(23, value);
  @$pb.TagNumber(24)
  $core.bool hasSalaryStepId() => $_has(23);
  @$pb.TagNumber(24)
  void clearSalaryStepId() => $_clearField(24);

  @$pb.TagNumber(25)
  $fixnum.Int64 get departmentId => $_getI64(24);
  @$pb.TagNumber(25)
  set departmentId($fixnum.Int64 value) => $_setInt64(24, value);
  @$pb.TagNumber(25)
  $core.bool hasDepartmentId() => $_has(24);
  @$pb.TagNumber(25)
  void clearDepartmentId() => $_clearField(25);

  @$pb.TagNumber(26)
  $fixnum.Int64 get branchId => $_getI64(25);
  @$pb.TagNumber(26)
  set branchId($fixnum.Int64 value) => $_setInt64(25, value);
  @$pb.TagNumber(26)
  $core.bool hasBranchId() => $_has(25);
  @$pb.TagNumber(26)
  void clearBranchId() => $_clearField(26);

  @$pb.TagNumber(27)
  $fixnum.Int64 get costCentreId => $_getI64(26);
  @$pb.TagNumber(27)
  set costCentreId($fixnum.Int64 value) => $_setInt64(26, value);
  @$pb.TagNumber(27)
  $core.bool hasCostCentreId() => $_has(26);
  @$pb.TagNumber(27)
  void clearCostCentreId() => $_clearField(27);

  @$pb.TagNumber(28)
  $fixnum.Int64 get businessUnitId => $_getI64(27);
  @$pb.TagNumber(28)
  set businessUnitId($fixnum.Int64 value) => $_setInt64(27, value);
  @$pb.TagNumber(28)
  $core.bool hasBusinessUnitId() => $_has(27);
  @$pb.TagNumber(28)
  void clearBusinessUnitId() => $_clearField(28);

  @$pb.TagNumber(29)
  $fixnum.Int64 get payrollGroupId => $_getI64(28);
  @$pb.TagNumber(29)
  set payrollGroupId($fixnum.Int64 value) => $_setInt64(28, value);
  @$pb.TagNumber(29)
  $core.bool hasPayrollGroupId() => $_has(28);
  @$pb.TagNumber(29)
  void clearPayrollGroupId() => $_clearField(29);

  @$pb.TagNumber(30)
  $fixnum.Int64 get supervisorId => $_getI64(29);
  @$pb.TagNumber(30)
  set supervisorId($fixnum.Int64 value) => $_setInt64(29, value);
  @$pb.TagNumber(30)
  $core.bool hasSupervisorId() => $_has(29);
  @$pb.TagNumber(30)
  void clearSupervisorId() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.String get employeeCategory => $_getSZ(30);
  @$pb.TagNumber(31)
  set employeeCategory($core.String value) => $_setString(30, value);
  @$pb.TagNumber(31)
  $core.bool hasEmployeeCategory() => $_has(30);
  @$pb.TagNumber(31)
  void clearEmployeeCategory() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.String get tin => $_getSZ(31);
  @$pb.TagNumber(32)
  set tin($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasTin() => $_has(31);
  @$pb.TagNumber(32)
  void clearTin() => $_clearField(32);

  @$pb.TagNumber(33)
  $core.String get ssnitNumber => $_getSZ(32);
  @$pb.TagNumber(33)
  set ssnitNumber($core.String value) => $_setString(32, value);
  @$pb.TagNumber(33)
  $core.bool hasSsnitNumber() => $_has(32);
  @$pb.TagNumber(33)
  void clearSsnitNumber() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.String get taxResidency => $_getSZ(33);
  @$pb.TagNumber(34)
  set taxResidency($core.String value) => $_setString(33, value);
  @$pb.TagNumber(34)
  $core.bool hasTaxResidency() => $_has(33);
  @$pb.TagNumber(34)
  void clearTaxResidency() => $_clearField(34);

  @$pb.TagNumber(35)
  $core.bool get secondaryEmployment => $_getBF(34);
  @$pb.TagNumber(35)
  set secondaryEmployment($core.bool value) => $_setBool(34, value);
  @$pb.TagNumber(35)
  $core.bool hasSecondaryEmployment() => $_has(34);
  @$pb.TagNumber(35)
  void clearSecondaryEmployment() => $_clearField(35);

  @$pb.TagNumber(36)
  $0.Money get currentBasicSalary => $_getN(35);
  @$pb.TagNumber(36)
  set currentBasicSalary($0.Money value) => $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasCurrentBasicSalary() => $_has(35);
  @$pb.TagNumber(36)
  void clearCurrentBasicSalary() => $_clearField(36);
  @$pb.TagNumber(36)
  $0.Money ensureCurrentBasicSalary() => $_ensure(35);

  @$pb.TagNumber(37)
  $0.AuditInfo get audit => $_getN(36);
  @$pb.TagNumber(37)
  set audit($0.AuditInfo value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasAudit() => $_has(36);
  @$pb.TagNumber(37)
  void clearAudit() => $_clearField(37);
  @$pb.TagNumber(37)
  $0.AuditInfo ensureAudit() => $_ensure(36);
}

class EmployeeProfile extends $pb.GeneratedMessage {
  factory EmployeeProfile({
    Employee? employee,
    $core.Iterable<SalaryHistoryEntry>? salaryHistory,
    $core.Iterable<Contract>? contracts,
    $core.Iterable<EmploymentEvent>? employmentHistory,
    $core.Iterable<EmployeeEarning>? earnings,
    $core.Iterable<EmployeeDeduction>? deductions,
  }) {
    final result = EmployeeProfile._();
    if (employee != null) result.employee = employee;
    if (salaryHistory != null) result.salaryHistory.addAll(salaryHistory);
    if (contracts != null) result.contracts.addAll(contracts);
    if (employmentHistory != null)
      result.employmentHistory.addAll(employmentHistory);
    if (earnings != null) result.earnings.addAll(earnings);
    if (deductions != null) result.deductions.addAll(deductions);
    return result;
  }

  EmployeeProfile._();

  factory EmployeeProfile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeProfile()..mergeFromBuffer(data, registry);
  factory EmployeeProfile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeProfile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeProfile',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: EmployeeProfile.$_createMessage)
    ..aOM<Employee>(1, _omitFieldNames ? '' : 'employee',
        subBuilder: Employee.$_createMessage)
    ..pPM<SalaryHistoryEntry>(2, _omitFieldNames ? '' : 'salaryHistory',
        subBuilder: SalaryHistoryEntry.$_createMessage)
    ..pPM<Contract>(3, _omitFieldNames ? '' : 'contracts',
        subBuilder: Contract.$_createMessage)
    ..pPM<EmploymentEvent>(4, _omitFieldNames ? '' : 'employmentHistory',
        subBuilder: EmploymentEvent.$_createMessage)
    ..pPM<EmployeeEarning>(5, _omitFieldNames ? '' : 'earnings',
        subBuilder: EmployeeEarning.$_createMessage)
    ..pPM<EmployeeDeduction>(6, _omitFieldNames ? '' : 'deductions',
        subBuilder: EmployeeDeduction.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeProfile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeProfile copyWith(void Function(EmployeeProfile) updates) =>
      super.copyWith((message) => updates(message as EmployeeProfile))
          as EmployeeProfile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmployeeProfile() / EmployeeProfile.new instead')
  static EmployeeProfile create() => EmployeeProfile._();
  static $pb.GeneratedMessage $_createMessage() => EmployeeProfile._();
  @$core.override
  EmployeeProfile createEmptyInstance() => EmployeeProfile._();
  @$core.pragma('dart2js:noInline')
  static EmployeeProfile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmployeeProfile>(
          EmployeeProfile.$_createMessage);
  static EmployeeProfile? _defaultInstance;

  @$pb.TagNumber(1)
  Employee get employee => $_getN(0);
  @$pb.TagNumber(1)
  set employee(Employee value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEmployee() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmployee() => $_clearField(1);
  @$pb.TagNumber(1)
  Employee ensureEmployee() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<SalaryHistoryEntry> get salaryHistory => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Contract> get contracts => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<EmploymentEvent> get employmentHistory => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<EmployeeEarning> get earnings => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<EmployeeDeduction> get deductions => $_getList(5);
}

class SalaryHistoryEntry extends $pb.GeneratedMessage {
  factory SalaryHistoryEntry({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? jobGradeId,
    $fixnum.Int64? salaryStepId,
    $0.Money? basicSalary,
    $core.String? previousSalary,
    $core.double? adjustmentPercentage,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.String? reason,
    $fixnum.Int64? approvedBy,
  }) {
    final result = SalaryHistoryEntry._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (jobGradeId != null) result.jobGradeId = jobGradeId;
    if (salaryStepId != null) result.salaryStepId = salaryStepId;
    if (basicSalary != null) result.basicSalary = basicSalary;
    if (previousSalary != null) result.previousSalary = previousSalary;
    if (adjustmentPercentage != null)
      result.adjustmentPercentage = adjustmentPercentage;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (reason != null) result.reason = reason;
    if (approvedBy != null) result.approvedBy = approvedBy;
    return result;
  }

  SalaryHistoryEntry._();

  factory SalaryHistoryEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryHistoryEntry()..mergeFromBuffer(data, registry);
  factory SalaryHistoryEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SalaryHistoryEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SalaryHistoryEntry',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: SalaryHistoryEntry.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'jobGradeId')
    ..aInt64(4, _omitFieldNames ? '' : 'salaryStepId')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'basicSalary',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'previousSalary')
    ..aD(7, _omitFieldNames ? '' : 'adjustmentPercentage')
    ..aOS(8, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(9, _omitFieldNames ? '' : 'effectiveTo')
    ..aOS(10, _omitFieldNames ? '' : 'reason')
    ..aInt64(11, _omitFieldNames ? '' : 'approvedBy')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryHistoryEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SalaryHistoryEntry copyWith(void Function(SalaryHistoryEntry) updates) =>
      super.copyWith((message) => updates(message as SalaryHistoryEntry))
          as SalaryHistoryEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SalaryHistoryEntry() / SalaryHistoryEntry.new instead')
  static SalaryHistoryEntry create() => SalaryHistoryEntry._();
  static $pb.GeneratedMessage $_createMessage() => SalaryHistoryEntry._();
  @$core.override
  SalaryHistoryEntry createEmptyInstance() => SalaryHistoryEntry._();
  @$core.pragma('dart2js:noInline')
  static SalaryHistoryEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SalaryHistoryEntry>(
          SalaryHistoryEntry.$_createMessage);
  static SalaryHistoryEntry? _defaultInstance;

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
  $core.String get previousSalary => $_getSZ(5);
  @$pb.TagNumber(6)
  set previousSalary($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPreviousSalary() => $_has(5);
  @$pb.TagNumber(6)
  void clearPreviousSalary() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get adjustmentPercentage => $_getN(6);
  @$pb.TagNumber(7)
  set adjustmentPercentage($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAdjustmentPercentage() => $_has(6);
  @$pb.TagNumber(7)
  void clearAdjustmentPercentage() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get effectiveFrom => $_getSZ(7);
  @$pb.TagNumber(8)
  set effectiveFrom($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEffectiveFrom() => $_has(7);
  @$pb.TagNumber(8)
  void clearEffectiveFrom() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get effectiveTo => $_getSZ(8);
  @$pb.TagNumber(9)
  set effectiveTo($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasEffectiveTo() => $_has(8);
  @$pb.TagNumber(9)
  void clearEffectiveTo() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get reason => $_getSZ(9);
  @$pb.TagNumber(10)
  set reason($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasReason() => $_has(9);
  @$pb.TagNumber(10)
  void clearReason() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get approvedBy => $_getI64(10);
  @$pb.TagNumber(11)
  set approvedBy($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasApprovedBy() => $_has(10);
  @$pb.TagNumber(11)
  void clearApprovedBy() => $_clearField(11);
}

class Contract extends $pb.GeneratedMessage {
  factory Contract({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $core.String? contractNumber,
    $core.String? type,
    $core.String? startDate,
    $core.String? endDate,
    $core.String? probationEndDate,
    $core.String? status,
    $0.Money? contractedSalary,
  }) {
    final result = Contract._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (contractNumber != null) result.contractNumber = contractNumber;
    if (type != null) result.type = type;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (probationEndDate != null) result.probationEndDate = probationEndDate;
    if (status != null) result.status = status;
    if (contractedSalary != null) result.contractedSalary = contractedSalary;
    return result;
  }

  Contract._();

  factory Contract.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Contract()..mergeFromBuffer(data, registry);
  factory Contract.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Contract()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Contract',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: Contract.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aOS(3, _omitFieldNames ? '' : 'contractNumber')
    ..aOS(4, _omitFieldNames ? '' : 'type')
    ..aOS(5, _omitFieldNames ? '' : 'startDate')
    ..aOS(6, _omitFieldNames ? '' : 'endDate')
    ..aOS(7, _omitFieldNames ? '' : 'probationEndDate')
    ..aOS(8, _omitFieldNames ? '' : 'status')
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'contractedSalary',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Contract clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Contract copyWith(void Function(Contract) updates) =>
      super.copyWith((message) => updates(message as Contract)) as Contract;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Contract() / Contract.new instead')
  static Contract create() => Contract._();
  static $pb.GeneratedMessage $_createMessage() => Contract._();
  @$core.override
  Contract createEmptyInstance() => Contract._();
  @$core.pragma('dart2js:noInline')
  static Contract getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Contract>(Contract.$_createMessage);
  static Contract? _defaultInstance;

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
  $core.String get contractNumber => $_getSZ(2);
  @$pb.TagNumber(3)
  set contractNumber($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasContractNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearContractNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get type => $_getSZ(3);
  @$pb.TagNumber(4)
  set type($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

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
  $core.String get probationEndDate => $_getSZ(6);
  @$pb.TagNumber(7)
  set probationEndDate($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasProbationEndDate() => $_has(6);
  @$pb.TagNumber(7)
  void clearProbationEndDate() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get status => $_getSZ(7);
  @$pb.TagNumber(8)
  set status($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasStatus() => $_has(7);
  @$pb.TagNumber(8)
  void clearStatus() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Money get contractedSalary => $_getN(8);
  @$pb.TagNumber(9)
  set contractedSalary($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasContractedSalary() => $_has(8);
  @$pb.TagNumber(9)
  void clearContractedSalary() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureContractedSalary() => $_ensure(8);
}

class EmploymentEvent extends $pb.GeneratedMessage {
  factory EmploymentEvent({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $core.String? eventType,
    $core.String? effectiveDate,
    $core.String? reason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? fromValues,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? toValues,
  }) {
    final result = EmploymentEvent._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (eventType != null) result.eventType = eventType;
    if (effectiveDate != null) result.effectiveDate = effectiveDate;
    if (reason != null) result.reason = reason;
    if (fromValues != null) result.fromValues.addEntries(fromValues);
    if (toValues != null) result.toValues.addEntries(toValues);
    return result;
  }

  EmploymentEvent._();

  factory EmploymentEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmploymentEvent()..mergeFromBuffer(data, registry);
  factory EmploymentEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmploymentEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmploymentEvent',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: EmploymentEvent.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aOS(3, _omitFieldNames ? '' : 'eventType')
    ..aOS(4, _omitFieldNames ? '' : 'effectiveDate')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..m<$core.String, $core.String>(6, _omitFieldNames ? '' : 'fromValues',
        entryClassName: 'EmploymentEvent.FromValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.employee.v1'))
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'toValues',
        entryClassName: 'EmploymentEvent.ToValuesEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('payroll.employee.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmploymentEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmploymentEvent copyWith(void Function(EmploymentEvent) updates) =>
      super.copyWith((message) => updates(message as EmploymentEvent))
          as EmploymentEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmploymentEvent() / EmploymentEvent.new instead')
  static EmploymentEvent create() => EmploymentEvent._();
  static $pb.GeneratedMessage $_createMessage() => EmploymentEvent._();
  @$core.override
  EmploymentEvent createEmptyInstance() => EmploymentEvent._();
  @$core.pragma('dart2js:noInline')
  static EmploymentEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmploymentEvent>(
          EmploymentEvent.$_createMessage);
  static EmploymentEvent? _defaultInstance;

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
  $core.String get eventType => $_getSZ(2);
  @$pb.TagNumber(3)
  set eventType($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEventType() => $_has(2);
  @$pb.TagNumber(3)
  void clearEventType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get effectiveDate => $_getSZ(3);
  @$pb.TagNumber(4)
  set effectiveDate($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEffectiveDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearEffectiveDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbMap<$core.String, $core.String> get fromValues => $_getMap(5);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get toValues => $_getMap(6);
}

class EmployeeEarning extends $pb.GeneratedMessage {
  factory EmployeeEarning({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? earningTypeId,
    $0.Money? amount,
    $core.double? percentage,
    $core.String? effectiveFrom,
    $core.String? effectiveTo,
    $core.bool? isActive,
  }) {
    final result = EmployeeEarning._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (earningTypeId != null) result.earningTypeId = earningTypeId;
    if (amount != null) result.amount = amount;
    if (percentage != null) result.percentage = percentage;
    if (effectiveFrom != null) result.effectiveFrom = effectiveFrom;
    if (effectiveTo != null) result.effectiveTo = effectiveTo;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  EmployeeEarning._();

  factory EmployeeEarning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeEarning()..mergeFromBuffer(data, registry);
  factory EmployeeEarning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeEarning()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeEarning',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: EmployeeEarning.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'earningTypeId')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aD(5, _omitFieldNames ? '' : 'percentage')
    ..aOS(6, _omitFieldNames ? '' : 'effectiveFrom')
    ..aOS(7, _omitFieldNames ? '' : 'effectiveTo')
    ..aOB(8, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeEarning clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeEarning copyWith(void Function(EmployeeEarning) updates) =>
      super.copyWith((message) => updates(message as EmployeeEarning))
          as EmployeeEarning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmployeeEarning() / EmployeeEarning.new instead')
  static EmployeeEarning create() => EmployeeEarning._();
  static $pb.GeneratedMessage $_createMessage() => EmployeeEarning._();
  @$core.override
  EmployeeEarning createEmptyInstance() => EmployeeEarning._();
  @$core.pragma('dart2js:noInline')
  static EmployeeEarning getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmployeeEarning>(
          EmployeeEarning.$_createMessage);
  static EmployeeEarning? _defaultInstance;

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
  $fixnum.Int64 get earningTypeId => $_getI64(2);
  @$pb.TagNumber(3)
  set earningTypeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEarningTypeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearEarningTypeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get amount => $_getN(3);
  @$pb.TagNumber(4)
  set amount($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureAmount() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.double get percentage => $_getN(4);
  @$pb.TagNumber(5)
  set percentage($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPercentage() => $_has(4);
  @$pb.TagNumber(5)
  void clearPercentage() => $_clearField(5);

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

class EmployeeDeduction extends $pb.GeneratedMessage {
  factory EmployeeDeduction({
    $fixnum.Int64? id,
    $fixnum.Int64? employeeId,
    $fixnum.Int64? deductionTypeId,
    $0.Money? amount,
    $core.double? percentage,
    $core.String? startDate,
    $core.String? endDate,
    $core.bool? isActive,
  }) {
    final result = EmployeeDeduction._();
    if (id != null) result.id = id;
    if (employeeId != null) result.employeeId = employeeId;
    if (deductionTypeId != null) result.deductionTypeId = deductionTypeId;
    if (amount != null) result.amount = amount;
    if (percentage != null) result.percentage = percentage;
    if (startDate != null) result.startDate = startDate;
    if (endDate != null) result.endDate = endDate;
    if (isActive != null) result.isActive = isActive;
    return result;
  }

  EmployeeDeduction._();

  factory EmployeeDeduction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeDeduction()..mergeFromBuffer(data, registry);
  factory EmployeeDeduction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmployeeDeduction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmployeeDeduction',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'payroll.employee.v1'),
      createEmptyInstance: EmployeeDeduction.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'employeeId')
    ..aInt64(3, _omitFieldNames ? '' : 'deductionTypeId')
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aD(5, _omitFieldNames ? '' : 'percentage')
    ..aOS(6, _omitFieldNames ? '' : 'startDate')
    ..aOS(7, _omitFieldNames ? '' : 'endDate')
    ..aOB(8, _omitFieldNames ? '' : 'isActive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeDeduction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmployeeDeduction copyWith(void Function(EmployeeDeduction) updates) =>
      super.copyWith((message) => updates(message as EmployeeDeduction))
          as EmployeeDeduction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmployeeDeduction() / EmployeeDeduction.new instead')
  static EmployeeDeduction create() => EmployeeDeduction._();
  static $pb.GeneratedMessage $_createMessage() => EmployeeDeduction._();
  @$core.override
  EmployeeDeduction createEmptyInstance() => EmployeeDeduction._();
  @$core.pragma('dart2js:noInline')
  static EmployeeDeduction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmployeeDeduction>(
          EmployeeDeduction.$_createMessage);
  static EmployeeDeduction? _defaultInstance;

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
  $fixnum.Int64 get deductionTypeId => $_getI64(2);
  @$pb.TagNumber(3)
  set deductionTypeId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDeductionTypeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeductionTypeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Money get amount => $_getN(3);
  @$pb.TagNumber(4)
  set amount($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAmount() => $_has(3);
  @$pb.TagNumber(4)
  void clearAmount() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureAmount() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.double get percentage => $_getN(4);
  @$pb.TagNumber(5)
  set percentage($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPercentage() => $_has(4);
  @$pb.TagNumber(5)
  void clearPercentage() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get startDate => $_getSZ(5);
  @$pb.TagNumber(6)
  set startDate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStartDate() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartDate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get endDate => $_getSZ(6);
  @$pb.TagNumber(7)
  set endDate($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEndDate() => $_has(6);
  @$pb.TagNumber(7)
  void clearEndDate() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isActive => $_getBF(7);
  @$pb.TagNumber(8)
  set isActive($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsActive() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsActive() => $_clearField(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
