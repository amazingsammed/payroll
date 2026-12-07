// This is a generated file - do not edit.
//
// Generated from employee.proto.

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

@$core.Deprecated('Use employeeStatusDescriptor instead')
const EmployeeStatus$json = {
  '1': 'EmployeeStatus',
  '2': [
    {'1': 'None', '2': 0},
    {'1': 'Active', '2': 1},
    {'1': 'InActive', '2': 2},
  ],
};

/// Descriptor for `EmployeeStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List employeeStatusDescriptor = $convert.base64Decode(
    'Cg5FbXBsb3llZVN0YXR1cxIICgROb25lEAASCgoGQWN0aXZlEAESDAoISW5BY3RpdmUQAg==');

@$core.Deprecated('Use employeeTypeDescriptor instead')
const EmployeeType$json = {
  '1': 'EmployeeType',
  '2': [
    {'1': 'NoneS', '2': 0},
    {'1': 'Permanent', '2': 1},
    {'1': 'Casual', '2': 2},
  ],
};

/// Descriptor for `EmployeeType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List employeeTypeDescriptor = $convert.base64Decode(
    'CgxFbXBsb3llZVR5cGUSCQoFTm9uZVMQABINCglQZXJtYW5lbnQQARIKCgZDYXN1YWwQAg==');

@$core.Deprecated('Use employeePDescriptor instead')
const EmployeeP$json = {
  '1': 'EmployeeP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'first_name', '3': 3, '4': 1, '5': 9, '10': 'firstName'},
    {'1': 'last_name', '3': 4, '4': 1, '5': 9, '10': 'lastName'},
    {'1': 'other_name', '3': 5, '4': 1, '5': 9, '10': 'otherName'},
    {'1': 'department', '3': 6, '4': 1, '5': 9, '10': 'department'},
    {
      '1': 'type',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.payroll.EmployeeType',
      '10': 'type'
    },
    {'1': 'location', '3': 8, '4': 1, '5': 9, '10': 'location'},
    {'1': 'rank', '3': 9, '4': 1, '5': 9, '10': 'rank'},
    {'1': 'ssf_number', '3': 10, '4': 1, '5': 9, '10': 'ssfNumber'},
    {'1': 'bank', '3': 11, '4': 1, '5': 9, '10': 'bank'},
    {'1': 'account_number', '3': 12, '4': 1, '5': 9, '10': 'accountNumber'},
    {'1': 'date_of_birth', '3': 13, '4': 1, '5': 9, '10': 'dateOfBirth'},
    {'1': 'sex', '3': 14, '4': 1, '5': 9, '10': 'sex'},
    {'1': 'marital_status', '3': 15, '4': 1, '5': 9, '10': 'maritalStatus'},
    {
      '1': 'number_of_children',
      '3': 16,
      '4': 1,
      '5': 5,
      '10': 'numberOfChildren'
    },
    {'1': 'tin_number', '3': 17, '4': 1, '5': 9, '10': 'tinNumber'},
    {'1': 'address', '3': 18, '4': 1, '5': 9, '10': 'address'},
    {'1': 'email', '3': 19, '4': 1, '5': 9, '10': 'email'},
    {'1': 'currency_code', '3': 20, '4': 1, '5': 9, '10': 'currencyCode'},
    {
      '1': 'status',
      '3': 21,
      '4': 1,
      '5': 14,
      '6': '.payroll.EmployeeStatus',
      '10': 'status'
    },
    {'1': 'division', '3': 22, '4': 1, '5': 9, '10': 'division'},
    {'1': 'created_by', '3': 23, '4': 1, '5': 9, '10': 'createdBy'},
    {'1': 'created_at', '3': 24, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'deleted_at', '3': 25, '4': 1, '5': 9, '10': 'deletedAt'},
    {'1': 'updated_at', '3': 26, '4': 1, '5': 9, '10': 'updatedAt'},
  ],
};

/// Descriptor for `EmployeeP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeePDescriptor = $convert.base64Decode(
    'CglFbXBsb3llZVASDgoCaWQYASABKAVSAmlkEhIKBGNvZGUYAiABKAlSBGNvZGUSHQoKZmlyc3'
    'RfbmFtZRgDIAEoCVIJZmlyc3ROYW1lEhsKCWxhc3RfbmFtZRgEIAEoCVIIbGFzdE5hbWUSHQoK'
    'b3RoZXJfbmFtZRgFIAEoCVIJb3RoZXJOYW1lEh4KCmRlcGFydG1lbnQYBiABKAlSCmRlcGFydG'
    '1lbnQSKQoEdHlwZRgHIAEoDjIVLnBheXJvbGwuRW1wbG95ZWVUeXBlUgR0eXBlEhoKCGxvY2F0'
    'aW9uGAggASgJUghsb2NhdGlvbhISCgRyYW5rGAkgASgJUgRyYW5rEh0KCnNzZl9udW1iZXIYCi'
    'ABKAlSCXNzZk51bWJlchISCgRiYW5rGAsgASgJUgRiYW5rEiUKDmFjY291bnRfbnVtYmVyGAwg'
    'ASgJUg1hY2NvdW50TnVtYmVyEiIKDWRhdGVfb2ZfYmlydGgYDSABKAlSC2RhdGVPZkJpcnRoEh'
    'AKA3NleBgOIAEoCVIDc2V4EiUKDm1hcml0YWxfc3RhdHVzGA8gASgJUg1tYXJpdGFsU3RhdHVz'
    'EiwKEm51bWJlcl9vZl9jaGlsZHJlbhgQIAEoBVIQbnVtYmVyT2ZDaGlsZHJlbhIdCgp0aW5fbn'
    'VtYmVyGBEgASgJUgl0aW5OdW1iZXISGAoHYWRkcmVzcxgSIAEoCVIHYWRkcmVzcxIUCgVlbWFp'
    'bBgTIAEoCVIFZW1haWwSIwoNY3VycmVuY3lfY29kZRgUIAEoCVIMY3VycmVuY3lDb2RlEi8KBn'
    'N0YXR1cxgVIAEoDjIXLnBheXJvbGwuRW1wbG95ZWVTdGF0dXNSBnN0YXR1cxIaCghkaXZpc2lv'
    'bhgWIAEoCVIIZGl2aXNpb24SHQoKY3JlYXRlZF9ieRgXIAEoCVIJY3JlYXRlZEJ5Eh0KCmNyZW'
    'F0ZWRfYXQYGCABKAlSCWNyZWF0ZWRBdBIdCgpkZWxldGVkX2F0GBkgASgJUglkZWxldGVkQXQS'
    'HQoKdXBkYXRlZF9hdBgaIAEoCVIJdXBkYXRlZEF0');
