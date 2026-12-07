// This is a generated file - do not edit.
//
// Generated from employee/v1/employee.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use employmentStatusDescriptor instead')
const EmploymentStatus$json = {
  '1': 'EmploymentStatus',
  '2': [
    {'1': 'EMPLOYMENT_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'ACTIVE', '2': 1},
    {'1': 'PROBATION', '2': 2},
    {'1': 'CONFIRMED', '2': 3},
    {'1': 'SUSPENDED', '2': 4},
    {'1': 'ON_LEAVE', '2': 5},
    {'1': 'RESIGNED', '2': 6},
    {'1': 'TERMINATED', '2': 7},
    {'1': 'RETIRED', '2': 8},
  ],
};

/// Descriptor for `EmploymentStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List employmentStatusDescriptor = $convert.base64Decode(
    'ChBFbXBsb3ltZW50U3RhdHVzEiEKHUVNUExPWU1FTlRfU1RBVFVTX1VOU1BFQ0lGSUVEEAASCg'
    'oGQUNUSVZFEAESDQoJUFJPQkFUSU9OEAISDQoJQ09ORklSTUVEEAMSDQoJU1VTUEVOREVEEAQS'
    'DAoIT05fTEVBVkUQBRIMCghSRVNJR05FRBAGEg4KClRFUk1JTkFURUQQBxILCgdSRVRJUkVEEA'
    'g=');

@$core.Deprecated('Use employeeDescriptor instead')
const Employee$json = {
  '1': 'Employee',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'legal_entity_id', '3': 3, '4': 1, '5': 3, '10': 'legalEntityId'},
    {'1': 'employee_number', '3': 4, '4': 1, '5': 9, '10': 'employeeNumber'},
    {'1': 'first_name', '3': 5, '4': 1, '5': 9, '10': 'firstName'},
    {'1': 'middle_name', '3': 6, '4': 1, '5': 9, '10': 'middleName'},
    {'1': 'last_name', '3': 7, '4': 1, '5': 9, '10': 'lastName'},
    {'1': 'full_name', '3': 8, '4': 1, '5': 9, '10': 'fullName'},
    {'1': 'date_of_birth', '3': 9, '4': 1, '5': 9, '10': 'dateOfBirth'},
    {'1': 'gender', '3': 10, '4': 1, '5': 9, '10': 'gender'},
    {'1': 'nationality', '3': 11, '4': 1, '5': 9, '10': 'nationality'},
    {
      '1': 'ghana_card_number',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'ghanaCardNumber'
    },
    {'1': 'phone', '3': 13, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'email', '3': 14, '4': 1, '5': 9, '10': 'email'},
    {
      '1': 'residential_address',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'residentialAddress'
    },
    {
      '1': 'next_of_kin',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.Employee.NextOfKinEntry',
      '10': 'nextOfKin'
    },
    {
      '1': 'employment_status',
      '3': 17,
      '4': 1,
      '5': 14,
      '6': '.payroll.employee.v1.EmploymentStatus',
      '10': 'employmentStatus'
    },
    {'1': 'employment_type', '3': 18, '4': 1, '5': 9, '10': 'employmentType'},
    {'1': 'contract_type', '3': 19, '4': 1, '5': 9, '10': 'contractType'},
    {'1': 'employment_date', '3': 20, '4': 1, '5': 9, '10': 'employmentDate'},
    {'1': 'job_title', '3': 21, '4': 1, '5': 9, '10': 'jobTitle'},
    {'1': 'position_id', '3': 22, '4': 1, '5': 3, '10': 'positionId'},
    {'1': 'job_grade_id', '3': 23, '4': 1, '5': 3, '10': 'jobGradeId'},
    {'1': 'salary_step_id', '3': 24, '4': 1, '5': 3, '10': 'salaryStepId'},
    {'1': 'department_id', '3': 25, '4': 1, '5': 3, '10': 'departmentId'},
    {'1': 'branch_id', '3': 26, '4': 1, '5': 3, '10': 'branchId'},
    {'1': 'cost_centre_id', '3': 27, '4': 1, '5': 3, '10': 'costCentreId'},
    {'1': 'business_unit_id', '3': 28, '4': 1, '5': 3, '10': 'businessUnitId'},
    {'1': 'payroll_group_id', '3': 29, '4': 1, '5': 3, '10': 'payrollGroupId'},
    {'1': 'supervisor_id', '3': 30, '4': 1, '5': 3, '10': 'supervisorId'},
    {
      '1': 'employee_category',
      '3': 31,
      '4': 1,
      '5': 9,
      '10': 'employeeCategory'
    },
    {'1': 'tin', '3': 32, '4': 1, '5': 9, '10': 'tin'},
    {'1': 'ssnit_number', '3': 33, '4': 1, '5': 9, '10': 'ssnitNumber'},
    {'1': 'tax_residency', '3': 34, '4': 1, '5': 9, '10': 'taxResidency'},
    {
      '1': 'secondary_employment',
      '3': 35,
      '4': 1,
      '5': 8,
      '10': 'secondaryEmployment'
    },
    {
      '1': 'current_basic_salary',
      '3': 36,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'currentBasicSalary'
    },
    {
      '1': 'audit',
      '3': 37,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.AuditInfo',
      '10': 'audit'
    },
  ],
  '3': [Employee_NextOfKinEntry$json],
};

@$core.Deprecated('Use employeeDescriptor instead')
const Employee_NextOfKinEntry$json = {
  '1': 'NextOfKinEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Employee`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeDescriptor = $convert.base64Decode(
    'CghFbXBsb3llZRIOCgJpZBgBIAEoA1ICaWQSJwoPb3JnYW5pemF0aW9uX2lkGAIgASgDUg5vcm'
    'dhbml6YXRpb25JZBImCg9sZWdhbF9lbnRpdHlfaWQYAyABKANSDWxlZ2FsRW50aXR5SWQSJwoP'
    'ZW1wbG95ZWVfbnVtYmVyGAQgASgJUg5lbXBsb3llZU51bWJlchIdCgpmaXJzdF9uYW1lGAUgAS'
    'gJUglmaXJzdE5hbWUSHwoLbWlkZGxlX25hbWUYBiABKAlSCm1pZGRsZU5hbWUSGwoJbGFzdF9u'
    'YW1lGAcgASgJUghsYXN0TmFtZRIbCglmdWxsX25hbWUYCCABKAlSCGZ1bGxOYW1lEiIKDWRhdG'
    'Vfb2ZfYmlydGgYCSABKAlSC2RhdGVPZkJpcnRoEhYKBmdlbmRlchgKIAEoCVIGZ2VuZGVyEiAK'
    'C25hdGlvbmFsaXR5GAsgASgJUgtuYXRpb25hbGl0eRIqChFnaGFuYV9jYXJkX251bWJlchgMIA'
    'EoCVIPZ2hhbmFDYXJkTnVtYmVyEhQKBXBob25lGA0gASgJUgVwaG9uZRIUCgVlbWFpbBgOIAEo'
    'CVIFZW1haWwSLwoTcmVzaWRlbnRpYWxfYWRkcmVzcxgPIAEoCVIScmVzaWRlbnRpYWxBZGRyZX'
    'NzEkwKC25leHRfb2Zfa2luGBAgAygLMiwucGF5cm9sbC5lbXBsb3llZS52MS5FbXBsb3llZS5O'
    'ZXh0T2ZLaW5FbnRyeVIJbmV4dE9mS2luElIKEWVtcGxveW1lbnRfc3RhdHVzGBEgASgOMiUucG'
    'F5cm9sbC5lbXBsb3llZS52MS5FbXBsb3ltZW50U3RhdHVzUhBlbXBsb3ltZW50U3RhdHVzEicK'
    'D2VtcGxveW1lbnRfdHlwZRgSIAEoCVIOZW1wbG95bWVudFR5cGUSIwoNY29udHJhY3RfdHlwZR'
    'gTIAEoCVIMY29udHJhY3RUeXBlEicKD2VtcGxveW1lbnRfZGF0ZRgUIAEoCVIOZW1wbG95bWVu'
    'dERhdGUSGwoJam9iX3RpdGxlGBUgASgJUghqb2JUaXRsZRIfCgtwb3NpdGlvbl9pZBgWIAEoA1'
    'IKcG9zaXRpb25JZBIgCgxqb2JfZ3JhZGVfaWQYFyABKANSCmpvYkdyYWRlSWQSJAoOc2FsYXJ5'
    'X3N0ZXBfaWQYGCABKANSDHNhbGFyeVN0ZXBJZBIjCg1kZXBhcnRtZW50X2lkGBkgASgDUgxkZX'
    'BhcnRtZW50SWQSGwoJYnJhbmNoX2lkGBogASgDUghicmFuY2hJZBIkCg5jb3N0X2NlbnRyZV9p'
    'ZBgbIAEoA1IMY29zdENlbnRyZUlkEigKEGJ1c2luZXNzX3VuaXRfaWQYHCABKANSDmJ1c2luZX'
    'NzVW5pdElkEigKEHBheXJvbGxfZ3JvdXBfaWQYHSABKANSDnBheXJvbGxHcm91cElkEiMKDXN1'
    'cGVydmlzb3JfaWQYHiABKANSDHN1cGVydmlzb3JJZBIrChFlbXBsb3llZV9jYXRlZ29yeRgfIA'
    'EoCVIQZW1wbG95ZWVDYXRlZ29yeRIQCgN0aW4YICABKAlSA3RpbhIhCgxzc25pdF9udW1iZXIY'
    'ISABKAlSC3Nzbml0TnVtYmVyEiMKDXRheF9yZXNpZGVuY3kYIiABKAlSDHRheFJlc2lkZW5jeR'
    'IxChRzZWNvbmRhcnlfZW1wbG95bWVudBgjIAEoCFITc2Vjb25kYXJ5RW1wbG95bWVudBJKChRj'
    'dXJyZW50X2Jhc2ljX3NhbGFyeRgkIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UhJjdX'
    'JyZW50QmFzaWNTYWxhcnkSMgoFYXVkaXQYJSABKAsyHC5wYXlyb2xsLmNvbW1vbi52MS5BdWRp'
    'dEluZm9SBWF1ZGl0GjwKDk5leHRPZktpbkVudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbH'
    'VlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use employeeProfileDescriptor instead')
const EmployeeProfile$json = {
  '1': 'EmployeeProfile',
  '2': [
    {
      '1': 'employee',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.payroll.employee.v1.Employee',
      '10': 'employee'
    },
    {
      '1': 'salary_history',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.SalaryHistoryEntry',
      '10': 'salaryHistory'
    },
    {
      '1': 'contracts',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.Contract',
      '10': 'contracts'
    },
    {
      '1': 'employment_history',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.EmploymentEvent',
      '10': 'employmentHistory'
    },
    {
      '1': 'earnings',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.EmployeeEarning',
      '10': 'earnings'
    },
    {
      '1': 'deductions',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.EmployeeDeduction',
      '10': 'deductions'
    },
  ],
};

/// Descriptor for `EmployeeProfile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeProfileDescriptor = $convert.base64Decode(
    'Cg9FbXBsb3llZVByb2ZpbGUSOQoIZW1wbG95ZWUYASABKAsyHS5wYXlyb2xsLmVtcGxveWVlLn'
    'YxLkVtcGxveWVlUghlbXBsb3llZRJOCg5zYWxhcnlfaGlzdG9yeRgCIAMoCzInLnBheXJvbGwu'
    'ZW1wbG95ZWUudjEuU2FsYXJ5SGlzdG9yeUVudHJ5Ug1zYWxhcnlIaXN0b3J5EjsKCWNvbnRyYW'
    'N0cxgDIAMoCzIdLnBheXJvbGwuZW1wbG95ZWUudjEuQ29udHJhY3RSCWNvbnRyYWN0cxJTChJl'
    'bXBsb3ltZW50X2hpc3RvcnkYBCADKAsyJC5wYXlyb2xsLmVtcGxveWVlLnYxLkVtcGxveW1lbn'
    'RFdmVudFIRZW1wbG95bWVudEhpc3RvcnkSQAoIZWFybmluZ3MYBSADKAsyJC5wYXlyb2xsLmVt'
    'cGxveWVlLnYxLkVtcGxveWVlRWFybmluZ1IIZWFybmluZ3MSRgoKZGVkdWN0aW9ucxgGIAMoCz'
    'ImLnBheXJvbGwuZW1wbG95ZWUudjEuRW1wbG95ZWVEZWR1Y3Rpb25SCmRlZHVjdGlvbnM=');

@$core.Deprecated('Use salaryHistoryEntryDescriptor instead')
const SalaryHistoryEntry$json = {
  '1': 'SalaryHistoryEntry',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'job_grade_id', '3': 3, '4': 1, '5': 3, '10': 'jobGradeId'},
    {'1': 'salary_step_id', '3': 4, '4': 1, '5': 3, '10': 'salaryStepId'},
    {
      '1': 'basic_salary',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'basicSalary'
    },
    {'1': 'previous_salary', '3': 6, '4': 1, '5': 9, '10': 'previousSalary'},
    {
      '1': 'adjustment_percentage',
      '3': 7,
      '4': 1,
      '5': 1,
      '10': 'adjustmentPercentage'
    },
    {'1': 'effective_from', '3': 8, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 9, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'reason', '3': 10, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'approved_by', '3': 11, '4': 1, '5': 3, '10': 'approvedBy'},
  ],
};

/// Descriptor for `SalaryHistoryEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salaryHistoryEntryDescriptor = $convert.base64Decode(
    'ChJTYWxhcnlIaXN0b3J5RW50cnkSDgoCaWQYASABKANSAmlkEh8KC2VtcGxveWVlX2lkGAIgAS'
    'gDUgplbXBsb3llZUlkEiAKDGpvYl9ncmFkZV9pZBgDIAEoA1IKam9iR3JhZGVJZBIkCg5zYWxh'
    'cnlfc3RlcF9pZBgEIAEoA1IMc2FsYXJ5U3RlcElkEjsKDGJhc2ljX3NhbGFyeRgFIAEoCzIYLn'
    'BheXJvbGwuY29tbW9uLnYxLk1vbmV5UgtiYXNpY1NhbGFyeRInCg9wcmV2aW91c19zYWxhcnkY'
    'BiABKAlSDnByZXZpb3VzU2FsYXJ5EjMKFWFkanVzdG1lbnRfcGVyY2VudGFnZRgHIAEoAVIUYW'
    'RqdXN0bWVudFBlcmNlbnRhZ2USJQoOZWZmZWN0aXZlX2Zyb20YCCABKAlSDWVmZmVjdGl2ZUZy'
    'b20SIQoMZWZmZWN0aXZlX3RvGAkgASgJUgtlZmZlY3RpdmVUbxIWCgZyZWFzb24YCiABKAlSBn'
    'JlYXNvbhIfCgthcHByb3ZlZF9ieRgLIAEoA1IKYXBwcm92ZWRCeQ==');

@$core.Deprecated('Use contractDescriptor instead')
const Contract$json = {
  '1': 'Contract',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'contract_number', '3': 3, '4': 1, '5': 9, '10': 'contractNumber'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
    {'1': 'start_date', '3': 5, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 6, '4': 1, '5': 9, '10': 'endDate'},
    {
      '1': 'probation_end_date',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'probationEndDate'
    },
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'contracted_salary',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'contractedSalary'
    },
  ],
};

/// Descriptor for `Contract`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List contractDescriptor = $convert.base64Decode(
    'CghDb250cmFjdBIOCgJpZBgBIAEoA1ICaWQSHwoLZW1wbG95ZWVfaWQYAiABKANSCmVtcGxveW'
    'VlSWQSJwoPY29udHJhY3RfbnVtYmVyGAMgASgJUg5jb250cmFjdE51bWJlchISCgR0eXBlGAQg'
    'ASgJUgR0eXBlEh0KCnN0YXJ0X2RhdGUYBSABKAlSCXN0YXJ0RGF0ZRIZCghlbmRfZGF0ZRgGIA'
    'EoCVIHZW5kRGF0ZRIsChJwcm9iYXRpb25fZW5kX2RhdGUYByABKAlSEHByb2JhdGlvbkVuZERh'
    'dGUSFgoGc3RhdHVzGAggASgJUgZzdGF0dXMSRQoRY29udHJhY3RlZF9zYWxhcnkYCSABKAsyGC'
    '5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIQY29udHJhY3RlZFNhbGFyeQ==');

@$core.Deprecated('Use employmentEventDescriptor instead')
const EmploymentEvent$json = {
  '1': 'EmploymentEvent',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'event_type', '3': 3, '4': 1, '5': 9, '10': 'eventType'},
    {'1': 'effective_date', '3': 4, '4': 1, '5': 9, '10': 'effectiveDate'},
    {'1': 'reason', '3': 5, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'from_values',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.EmploymentEvent.FromValuesEntry',
      '10': 'fromValues'
    },
    {
      '1': 'to_values',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.payroll.employee.v1.EmploymentEvent.ToValuesEntry',
      '10': 'toValues'
    },
  ],
  '3': [
    EmploymentEvent_FromValuesEntry$json,
    EmploymentEvent_ToValuesEntry$json
  ],
};

@$core.Deprecated('Use employmentEventDescriptor instead')
const EmploymentEvent_FromValuesEntry$json = {
  '1': 'FromValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use employmentEventDescriptor instead')
const EmploymentEvent_ToValuesEntry$json = {
  '1': 'ToValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `EmploymentEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employmentEventDescriptor = $convert.base64Decode(
    'Cg9FbXBsb3ltZW50RXZlbnQSDgoCaWQYASABKANSAmlkEh8KC2VtcGxveWVlX2lkGAIgASgDUg'
    'plbXBsb3llZUlkEh0KCmV2ZW50X3R5cGUYAyABKAlSCWV2ZW50VHlwZRIlCg5lZmZlY3RpdmVf'
    'ZGF0ZRgEIAEoCVINZWZmZWN0aXZlRGF0ZRIWCgZyZWFzb24YBSABKAlSBnJlYXNvbhJVCgtmcm'
    '9tX3ZhbHVlcxgGIAMoCzI0LnBheXJvbGwuZW1wbG95ZWUudjEuRW1wbG95bWVudEV2ZW50LkZy'
    'b21WYWx1ZXNFbnRyeVIKZnJvbVZhbHVlcxJPCgl0b192YWx1ZXMYByADKAsyMi5wYXlyb2xsLm'
    'VtcGxveWVlLnYxLkVtcGxveW1lbnRFdmVudC5Ub1ZhbHVlc0VudHJ5Ugh0b1ZhbHVlcxo9Cg9G'
    'cm9tVmFsdWVzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOg'
    'I4ARo7Cg1Ub1ZhbHVlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2'
    'YWx1ZToCOAE=');

@$core.Deprecated('Use employeeEarningDescriptor instead')
const EmployeeEarning$json = {
  '1': 'EmployeeEarning',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'earning_type_id', '3': 3, '4': 1, '5': 3, '10': 'earningTypeId'},
    {
      '1': 'amount',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'percentage', '3': 5, '4': 1, '5': 1, '10': 'percentage'},
    {'1': 'effective_from', '3': 6, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 7, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'is_active', '3': 8, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `EmployeeEarning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeEarningDescriptor = $convert.base64Decode(
    'Cg9FbXBsb3llZUVhcm5pbmcSDgoCaWQYASABKANSAmlkEh8KC2VtcGxveWVlX2lkGAIgASgDUg'
    'plbXBsb3llZUlkEiYKD2Vhcm5pbmdfdHlwZV9pZBgDIAEoA1INZWFybmluZ1R5cGVJZBIwCgZh'
    'bW91bnQYBCABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIGYW1vdW50Eh4KCnBlcmNlbn'
    'RhZ2UYBSABKAFSCnBlcmNlbnRhZ2USJQoOZWZmZWN0aXZlX2Zyb20YBiABKAlSDWVmZmVjdGl2'
    'ZUZyb20SIQoMZWZmZWN0aXZlX3RvGAcgASgJUgtlZmZlY3RpdmVUbxIbCglpc19hY3RpdmUYCC'
    'ABKAhSCGlzQWN0aXZl');

@$core.Deprecated('Use employeeDeductionDescriptor instead')
const EmployeeDeduction$json = {
  '1': 'EmployeeDeduction',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'deduction_type_id', '3': 3, '4': 1, '5': 3, '10': 'deductionTypeId'},
    {
      '1': 'amount',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'percentage', '3': 5, '4': 1, '5': 1, '10': 'percentage'},
    {'1': 'start_date', '3': 6, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 7, '4': 1, '5': 9, '10': 'endDate'},
    {'1': 'is_active', '3': 8, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `EmployeeDeduction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeDeductionDescriptor = $convert.base64Decode(
    'ChFFbXBsb3llZURlZHVjdGlvbhIOCgJpZBgBIAEoA1ICaWQSHwoLZW1wbG95ZWVfaWQYAiABKA'
    'NSCmVtcGxveWVlSWQSKgoRZGVkdWN0aW9uX3R5cGVfaWQYAyABKANSD2RlZHVjdGlvblR5cGVJ'
    'ZBIwCgZhbW91bnQYBCABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIGYW1vdW50Eh4KCn'
    'BlcmNlbnRhZ2UYBSABKAFSCnBlcmNlbnRhZ2USHQoKc3RhcnRfZGF0ZRgGIAEoCVIJc3RhcnRE'
    'YXRlEhkKCGVuZF9kYXRlGAcgASgJUgdlbmREYXRlEhsKCWlzX2FjdGl2ZRgIIAEoCFIIaXNBY3'
    'RpdmU=');
