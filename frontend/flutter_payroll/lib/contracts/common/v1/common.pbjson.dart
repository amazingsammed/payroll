// This is a generated file - do not edit.
//
// Generated from common/v1/common.proto.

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

@$core.Deprecated('Use moneyDescriptor instead')
const Money$json = {
  '1': 'Money',
  '2': [
    {'1': 'amount', '3': 1, '4': 1, '5': 9, '10': 'amount'},
    {'1': 'currency', '3': 2, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'scale', '3': 3, '4': 1, '5': 5, '10': 'scale'},
  ],
};

/// Descriptor for `Money`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moneyDescriptor = $convert.base64Decode(
    'CgVNb25leRIWCgZhbW91bnQYASABKAlSBmFtb3VudBIaCghjdXJyZW5jeRgCIAEoCVIIY3Vycm'
    'VuY3kSFAoFc2NhbGUYAyABKAVSBXNjYWxl');

@$core.Deprecated('Use dateRangeDescriptor instead')
const DateRange$json = {
  '1': 'DateRange',
  '2': [
    {'1': 'start_date', '3': 1, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 2, '4': 1, '5': 9, '10': 'endDate'},
  ],
};

/// Descriptor for `DateRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dateRangeDescriptor = $convert.base64Decode(
    'CglEYXRlUmFuZ2USHQoKc3RhcnRfZGF0ZRgBIAEoCVIJc3RhcnREYXRlEhkKCGVuZF9kYXRlGA'
    'IgASgJUgdlbmREYXRl');

@$core.Deprecated('Use paginationRequestDescriptor instead')
const PaginationRequest$json = {
  '1': 'PaginationRequest',
  '2': [
    {'1': 'page', '3': 1, '4': 1, '5': 5, '10': 'page'},
    {'1': 'per_page', '3': 2, '4': 1, '5': 5, '10': 'perPage'},
    {'1': 'search', '3': 3, '4': 1, '5': 9, '10': 'search'},
    {'1': 'sort_by', '3': 4, '4': 1, '5': 9, '10': 'sortBy'},
    {'1': 'descending', '3': 5, '4': 1, '5': 8, '10': 'descending'},
  ],
};

/// Descriptor for `PaginationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginationRequestDescriptor = $convert.base64Decode(
    'ChFQYWdpbmF0aW9uUmVxdWVzdBISCgRwYWdlGAEgASgFUgRwYWdlEhkKCHBlcl9wYWdlGAIgAS'
    'gFUgdwZXJQYWdlEhYKBnNlYXJjaBgDIAEoCVIGc2VhcmNoEhcKB3NvcnRfYnkYBCABKAlSBnNv'
    'cnRCeRIeCgpkZXNjZW5kaW5nGAUgASgIUgpkZXNjZW5kaW5n');

@$core.Deprecated('Use paginationResponseDescriptor instead')
const PaginationResponse$json = {
  '1': 'PaginationResponse',
  '2': [
    {'1': 'current_page', '3': 1, '4': 1, '5': 5, '10': 'currentPage'},
    {'1': 'last_page', '3': 2, '4': 1, '5': 5, '10': 'lastPage'},
    {'1': 'per_page', '3': 3, '4': 1, '5': 5, '10': 'perPage'},
    {'1': 'total', '3': 4, '4': 1, '5': 3, '10': 'total'},
  ],
};

/// Descriptor for `PaginationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paginationResponseDescriptor = $convert.base64Decode(
    'ChJQYWdpbmF0aW9uUmVzcG9uc2USIQoMY3VycmVudF9wYWdlGAEgASgFUgtjdXJyZW50UGFnZR'
    'IbCglsYXN0X3BhZ2UYAiABKAVSCGxhc3RQYWdlEhkKCHBlcl9wYWdlGAMgASgFUgdwZXJQYWdl'
    'EhQKBXRvdGFsGAQgASgDUgV0b3RhbA==');

@$core.Deprecated('Use auditInfoDescriptor instead')
const AuditInfo$json = {
  '1': 'AuditInfo',
  '2': [
    {'1': 'created_by', '3': 1, '4': 1, '5': 3, '10': 'createdBy'},
    {'1': 'updated_by', '3': 2, '4': 1, '5': 3, '10': 'updatedBy'},
    {'1': 'created_at', '3': 3, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 4, '4': 1, '5': 9, '10': 'updatedAt'},
  ],
};

/// Descriptor for `AuditInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List auditInfoDescriptor = $convert.base64Decode(
    'CglBdWRpdEluZm8SHQoKY3JlYXRlZF9ieRgBIAEoA1IJY3JlYXRlZEJ5Eh0KCnVwZGF0ZWRfYn'
    'kYAiABKANSCXVwZGF0ZWRCeRIdCgpjcmVhdGVkX2F0GAMgASgJUgljcmVhdGVkQXQSHQoKdXBk'
    'YXRlZF9hdBgEIAEoCVIJdXBkYXRlZEF0');

@$core.Deprecated('Use organizationRefDescriptor instead')
const OrganizationRef$json = {
  '1': 'OrganizationRef',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
  ],
};

/// Descriptor for `OrganizationRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List organizationRefDescriptor = $convert.base64Decode(
    'Cg9Pcmdhbml6YXRpb25SZWYSDgoCaWQYASABKANSAmlkEhIKBGNvZGUYAiABKAlSBGNvZGUSEg'
    'oEbmFtZRgDIAEoCVIEbmFtZQ==');

@$core.Deprecated('Use employeeRefDescriptor instead')
const EmployeeRef$json = {
  '1': 'EmployeeRef',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_number', '3': 2, '4': 1, '5': 9, '10': 'employeeNumber'},
    {'1': 'full_name', '3': 3, '4': 1, '5': 9, '10': 'fullName'},
  ],
};

/// Descriptor for `EmployeeRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeRefDescriptor = $convert.base64Decode(
    'CgtFbXBsb3llZVJlZhIOCgJpZBgBIAEoA1ICaWQSJwoPZW1wbG95ZWVfbnVtYmVyGAIgASgJUg'
    '5lbXBsb3llZU51bWJlchIbCglmdWxsX25hbWUYAyABKAlSCGZ1bGxOYW1l');

@$core.Deprecated('Use errorDescriptor instead')
const Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {
      '1': 'fields',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.payroll.common.v1.Error.FieldsEntry',
      '10': 'fields'
    },
  ],
  '3': [Error_FieldsEntry$json],
};

@$core.Deprecated('Use errorDescriptor instead')
const Error_FieldsEntry$json = {
  '1': 'FieldsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Error`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List errorDescriptor = $convert.base64Decode(
    'CgVFcnJvchISCgRjb2RlGAEgASgJUgRjb2RlEhgKB21lc3NhZ2UYAiABKAlSB21lc3NhZ2USPA'
    'oGZmllbGRzGAMgAygLMiQucGF5cm9sbC5jb21tb24udjEuRXJyb3IuRmllbGRzRW50cnlSBmZp'
    'ZWxkcxo5CgtGaWVsZHNFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdm'
    'FsdWU6AjgB');

@$core.Deprecated('Use emptyDescriptor instead')
const Empty$json = {
  '1': 'Empty',
};

/// Descriptor for `Empty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyDescriptor =
    $convert.base64Decode('CgVFbXB0eQ==');
