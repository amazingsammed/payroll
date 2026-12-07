// This is a generated file - do not edit.
//
// Generated from compensation/v1/compensation.proto.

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

@$core.Deprecated('Use jobGradeDescriptor instead')
const JobGrade$json = {
  '1': 'JobGrade',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'min_salary',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'minSalary'
    },
    {
      '1': 'max_salary',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'maxSalary'
    },
    {
      '1': 'midpoint_salary',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'midpointSalary'
    },
    {'1': 'salary_frequency', '3': 9, '4': 1, '5': 9, '10': 'salaryFrequency'},
    {'1': 'level', '3': 10, '4': 1, '5': 5, '10': 'level'},
    {
      '1': 'employee_categories',
      '3': 11,
      '4': 3,
      '5': 9,
      '10': 'employeeCategories'
    },
    {'1': 'effective_from', '3': 12, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 13, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'status', '3': 14, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'steps',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.payroll.compensation.v1.SalaryStep',
      '10': 'steps'
    },
  ],
};

/// Descriptor for `JobGrade`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List jobGradeDescriptor = $convert.base64Decode(
    'CghKb2JHcmFkZRIOCgJpZBgBIAEoA1ICaWQSJwoPb3JnYW5pemF0aW9uX2lkGAIgASgDUg5vcm'
    'dhbml6YXRpb25JZBISCgRjb2RlGAMgASgJUgRjb2RlEhIKBG5hbWUYBCABKAlSBG5hbWUSIAoL'
    'ZGVzY3JpcHRpb24YBSABKAlSC2Rlc2NyaXB0aW9uEjcKCm1pbl9zYWxhcnkYBiABKAsyGC5wYX'
    'lyb2xsLmNvbW1vbi52MS5Nb25leVIJbWluU2FsYXJ5EjcKCm1heF9zYWxhcnkYByABKAsyGC5w'
    'YXlyb2xsLmNvbW1vbi52MS5Nb25leVIJbWF4U2FsYXJ5EkEKD21pZHBvaW50X3NhbGFyeRgIIA'
    'EoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ug5taWRwb2ludFNhbGFyeRIpChBzYWxhcnlf'
    'ZnJlcXVlbmN5GAkgASgJUg9zYWxhcnlGcmVxdWVuY3kSFAoFbGV2ZWwYCiABKAVSBWxldmVsEi'
    '8KE2VtcGxveWVlX2NhdGVnb3JpZXMYCyADKAlSEmVtcGxveWVlQ2F0ZWdvcmllcxIlCg5lZmZl'
    'Y3RpdmVfZnJvbRgMIAEoCVINZWZmZWN0aXZlRnJvbRIhCgxlZmZlY3RpdmVfdG8YDSABKAlSC2'
    'VmZmVjdGl2ZVRvEhYKBnN0YXR1cxgOIAEoCVIGc3RhdHVzEjkKBXN0ZXBzGA8gAygLMiMucGF5'
    'cm9sbC5jb21wZW5zYXRpb24udjEuU2FsYXJ5U3RlcFIFc3RlcHM=');

@$core.Deprecated('Use salaryStepDescriptor instead')
const SalaryStep$json = {
  '1': 'SalaryStep',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'job_grade_id', '3': 2, '4': 1, '5': 3, '10': 'jobGradeId'},
    {'1': 'step_number', '3': 3, '4': 1, '5': 5, '10': 'stepNumber'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'basic_salary',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'basicSalary'
    },
    {'1': 'effective_from', '3': 6, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 7, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'is_active', '3': 8, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `SalaryStep`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salaryStepDescriptor = $convert.base64Decode(
    'CgpTYWxhcnlTdGVwEg4KAmlkGAEgASgDUgJpZBIgCgxqb2JfZ3JhZGVfaWQYAiABKANSCmpvYk'
    'dyYWRlSWQSHwoLc3RlcF9udW1iZXIYAyABKAVSCnN0ZXBOdW1iZXISEgoEbmFtZRgEIAEoCVIE'
    'bmFtZRI7CgxiYXNpY19zYWxhcnkYBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVILYm'
    'FzaWNTYWxhcnkSJQoOZWZmZWN0aXZlX2Zyb20YBiABKAlSDWVmZmVjdGl2ZUZyb20SIQoMZWZm'
    'ZWN0aXZlX3RvGAcgASgJUgtlZmZlY3RpdmVUbxIbCglpc19hY3RpdmUYCCABKAhSCGlzQWN0aX'
    'Zl');

@$core.Deprecated('Use salaryStructureDescriptor instead')
const SalaryStructure$json = {
  '1': 'SalaryStructure',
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
    {'1': 'effective_from', '3': 6, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 7, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'reason', '3': 8, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `SalaryStructure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salaryStructureDescriptor = $convert.base64Decode(
    'Cg9TYWxhcnlTdHJ1Y3R1cmUSDgoCaWQYASABKANSAmlkEh8KC2VtcGxveWVlX2lkGAIgASgDUg'
    'plbXBsb3llZUlkEiAKDGpvYl9ncmFkZV9pZBgDIAEoA1IKam9iR3JhZGVJZBIkCg5zYWxhcnlf'
    'c3RlcF9pZBgEIAEoA1IMc2FsYXJ5U3RlcElkEjsKDGJhc2ljX3NhbGFyeRgFIAEoCzIYLnBheX'
    'JvbGwuY29tbW9uLnYxLk1vbmV5UgtiYXNpY1NhbGFyeRIlCg5lZmZlY3RpdmVfZnJvbRgGIAEo'
    'CVINZWZmZWN0aXZlRnJvbRIhCgxlZmZlY3RpdmVfdG8YByABKAlSC2VmZmVjdGl2ZVRvEhYKBn'
    'JlYXNvbhgIIAEoCVIGcmVhc29u');

@$core.Deprecated('Use earningTypeDescriptor instead')
const EarningType$json = {
  '1': 'EarningType',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'calculation_method',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'calculationMethod'
    },
    {
      '1': 'amount',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'percentage', '3': 7, '4': 1, '5': 1, '10': 'percentage'},
    {'1': 'formula', '3': 8, '4': 1, '5': 9, '10': 'formula'},
    {'1': 'is_taxable', '3': 9, '4': 1, '5': 8, '10': 'isTaxable'},
    {'1': 'is_pensionable', '3': 10, '4': 1, '5': 8, '10': 'isPensionable'},
    {'1': 'include_in_gross', '3': 11, '4': 1, '5': 8, '10': 'includeInGross'},
    {'1': 'is_basic', '3': 12, '4': 1, '5': 8, '10': 'isBasic'},
    {'1': 'is_bonus', '3': 13, '4': 1, '5': 8, '10': 'isBonus'},
    {'1': 'is_overtime', '3': 14, '4': 1, '5': 8, '10': 'isOvertime'},
    {'1': 'is_commission', '3': 15, '4': 1, '5': 8, '10': 'isCommission'},
    {
      '1': 'requires_approval',
      '3': 16,
      '4': 1,
      '5': 8,
      '10': 'requiresApproval'
    },
    {'1': 'effective_from', '3': 17, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 18, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'is_active', '3': 19, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `EarningType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List earningTypeDescriptor = $convert.base64Decode(
    'CgtFYXJuaW5nVHlwZRIOCgJpZBgBIAEoA1ICaWQSJwoPb3JnYW5pemF0aW9uX2lkGAIgASgDUg'
    '5vcmdhbml6YXRpb25JZBISCgRjb2RlGAMgASgJUgRjb2RlEhIKBG5hbWUYBCABKAlSBG5hbWUS'
    'LQoSY2FsY3VsYXRpb25fbWV0aG9kGAUgASgJUhFjYWxjdWxhdGlvbk1ldGhvZBIwCgZhbW91bn'
    'QYBiABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIGYW1vdW50Eh4KCnBlcmNlbnRhZ2UY'
    'ByABKAFSCnBlcmNlbnRhZ2USGAoHZm9ybXVsYRgIIAEoCVIHZm9ybXVsYRIdCgppc190YXhhYm'
    'xlGAkgASgIUglpc1RheGFibGUSJQoOaXNfcGVuc2lvbmFibGUYCiABKAhSDWlzUGVuc2lvbmFi'
    'bGUSKAoQaW5jbHVkZV9pbl9ncm9zcxgLIAEoCFIOaW5jbHVkZUluR3Jvc3MSGQoIaXNfYmFzaW'
    'MYDCABKAhSB2lzQmFzaWMSGQoIaXNfYm9udXMYDSABKAhSB2lzQm9udXMSHwoLaXNfb3ZlcnRp'
    'bWUYDiABKAhSCmlzT3ZlcnRpbWUSIwoNaXNfY29tbWlzc2lvbhgPIAEoCFIMaXNDb21taXNzaW'
    '9uEisKEXJlcXVpcmVzX2FwcHJvdmFsGBAgASgIUhByZXF1aXJlc0FwcHJvdmFsEiUKDmVmZmVj'
    'dGl2ZV9mcm9tGBEgASgJUg1lZmZlY3RpdmVGcm9tEiEKDGVmZmVjdGl2ZV90bxgSIAEoCVILZW'
    'ZmZWN0aXZlVG8SGwoJaXNfYWN0aXZlGBMgASgIUghpc0FjdGl2ZQ==');

@$core.Deprecated('Use deductionTypeDescriptor instead')
const DeductionType$json = {
  '1': 'DeductionType',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'calculation_method',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'calculationMethod'
    },
    {
      '1': 'amount',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'percentage', '3': 7, '4': 1, '5': 1, '10': 'percentage'},
    {
      '1': 'max_amount',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'maxAmount'
    },
    {
      '1': 'min_amount',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'minAmount'
    },
    {'1': 'priority', '3': 10, '4': 1, '5': 5, '10': 'priority'},
    {'1': 'is_statutory', '3': 11, '4': 1, '5': 8, '10': 'isStatutory'},
    {'1': 'is_recurring', '3': 12, '4': 1, '5': 8, '10': 'isRecurring'},
    {'1': 'is_active', '3': 13, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `DeductionType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deductionTypeDescriptor = $convert.base64Decode(
    'Cg1EZWR1Y3Rpb25UeXBlEg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKA'
    'NSDm9yZ2FuaXphdGlvbklkEhIKBGNvZGUYAyABKAlSBGNvZGUSEgoEbmFtZRgEIAEoCVIEbmFt'
    'ZRItChJjYWxjdWxhdGlvbl9tZXRob2QYBSABKAlSEWNhbGN1bGF0aW9uTWV0aG9kEjAKBmFtb3'
    'VudBgGIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgZhbW91bnQSHgoKcGVyY2VudGFn'
    'ZRgHIAEoAVIKcGVyY2VudGFnZRI3CgptYXhfYW1vdW50GAggASgLMhgucGF5cm9sbC5jb21tb2'
    '4udjEuTW9uZXlSCW1heEFtb3VudBI3CgptaW5fYW1vdW50GAkgASgLMhgucGF5cm9sbC5jb21t'
    'b24udjEuTW9uZXlSCW1pbkFtb3VudBIaCghwcmlvcml0eRgKIAEoBVIIcHJpb3JpdHkSIQoMaX'
    'Nfc3RhdHV0b3J5GAsgASgIUgtpc1N0YXR1dG9yeRIhCgxpc19yZWN1cnJpbmcYDCABKAhSC2lz'
    'UmVjdXJyaW5nEhsKCWlzX2FjdGl2ZRgNIAEoCFIIaXNBY3RpdmU=');
