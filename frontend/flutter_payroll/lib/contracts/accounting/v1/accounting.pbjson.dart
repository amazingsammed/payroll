// This is a generated file - do not edit.
//
// Generated from accounting/v1/accounting.proto.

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

@$core.Deprecated('Use accountDescriptor instead')
const Account$json = {
  '1': 'Account',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
    {'1': 'normal_balance', '3': 5, '4': 1, '5': 9, '10': 'normalBalance'},
    {'1': 'parent_id', '3': 6, '4': 1, '5': 3, '10': 'parentId'},
    {'1': 'is_group', '3': 7, '4': 1, '5': 8, '10': 'isGroup'},
    {'1': 'is_active', '3': 8, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `Account`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List accountDescriptor = $convert.base64Decode(
    'CgdBY2NvdW50Eg4KAmlkGAEgASgDUgJpZBISCgRjb2RlGAIgASgJUgRjb2RlEhIKBG5hbWUYAy'
    'ABKAlSBG5hbWUSEgoEdHlwZRgEIAEoCVIEdHlwZRIlCg5ub3JtYWxfYmFsYW5jZRgFIAEoCVIN'
    'bm9ybWFsQmFsYW5jZRIbCglwYXJlbnRfaWQYBiABKANSCHBhcmVudElkEhkKCGlzX2dyb3VwGA'
    'cgASgIUgdpc0dyb3VwEhsKCWlzX2FjdGl2ZRgIIAEoCFIIaXNBY3RpdmU=');

@$core.Deprecated('Use journalDescriptor instead')
const Journal$json = {
  '1': 'Journal',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {
      '1': 'accounting_period_id',
      '3': 3,
      '4': 1,
      '5': 3,
      '10': 'accountingPeriodId'
    },
    {'1': 'journal_number', '3': 4, '4': 1, '5': 9, '10': 'journalNumber'},
    {'1': 'type', '3': 5, '4': 1, '5': 9, '10': 'type'},
    {'1': 'journal_date', '3': 6, '4': 1, '5': 9, '10': 'journalDate'},
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
    {'1': 'reference', '3': 8, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'total_debit',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalDebit'
    },
    {
      '1': 'total_credit',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalCredit'
    },
    {'1': 'status', '3': 11, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'lines',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.payroll.accounting.v1.JournalLine',
      '10': 'lines'
    },
  ],
};

/// Descriptor for `Journal`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalDescriptor = $convert.base64Decode(
    'CgdKb3VybmFsEg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKANSDm9yZ2'
    'FuaXphdGlvbklkEjAKFGFjY291bnRpbmdfcGVyaW9kX2lkGAMgASgDUhJhY2NvdW50aW5nUGVy'
    'aW9kSWQSJQoOam91cm5hbF9udW1iZXIYBCABKAlSDWpvdXJuYWxOdW1iZXISEgoEdHlwZRgFIA'
    'EoCVIEdHlwZRIhCgxqb3VybmFsX2RhdGUYBiABKAlSC2pvdXJuYWxEYXRlEiAKC2Rlc2NyaXB0'
    'aW9uGAcgASgJUgtkZXNjcmlwdGlvbhIcCglyZWZlcmVuY2UYCCABKAlSCXJlZmVyZW5jZRI5Cg'
    't0b3RhbF9kZWJpdBgJIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ugp0b3RhbERlYml0'
    'EjsKDHRvdGFsX2NyZWRpdBgKIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ugt0b3RhbE'
    'NyZWRpdBIWCgZzdGF0dXMYCyABKAlSBnN0YXR1cxI4CgVsaW5lcxgMIAMoCzIiLnBheXJvbGwu'
    'YWNjb3VudGluZy52MS5Kb3VybmFsTGluZVIFbGluZXM=');

@$core.Deprecated('Use journalLineDescriptor instead')
const JournalLine$json = {
  '1': 'JournalLine',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'line_number', '3': 2, '4': 1, '5': 5, '10': 'lineNumber'},
    {'1': 'account_id', '3': 3, '4': 1, '5': 3, '10': 'accountId'},
    {
      '1': 'debit',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'debit'
    },
    {
      '1': 'credit',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'credit'
    },
    {'1': 'description', '3': 6, '4': 1, '5': 9, '10': 'description'},
    {'1': 'employee_id', '3': 7, '4': 1, '5': 3, '10': 'employeeId'},
    {
      '1': 'allocation_percentage',
      '3': 8,
      '4': 1,
      '5': 1,
      '10': 'allocationPercentage'
    },
    {
      '1': 'analysis',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.accounting.v1.AnalysisAssignment',
      '10': 'analysis'
    },
  ],
};

/// Descriptor for `JournalLine`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalLineDescriptor = $convert.base64Decode(
    'CgtKb3VybmFsTGluZRIOCgJpZBgBIAEoA1ICaWQSHwoLbGluZV9udW1iZXIYAiABKAVSCmxpbm'
    'VOdW1iZXISHQoKYWNjb3VudF9pZBgDIAEoA1IJYWNjb3VudElkEi4KBWRlYml0GAQgASgLMhgu'
    'cGF5cm9sbC5jb21tb24udjEuTW9uZXlSBWRlYml0EjAKBmNyZWRpdBgFIAEoCzIYLnBheXJvbG'
    'wuY29tbW9uLnYxLk1vbmV5UgZjcmVkaXQSIAoLZGVzY3JpcHRpb24YBiABKAlSC2Rlc2NyaXB0'
    'aW9uEh8KC2VtcGxveWVlX2lkGAcgASgDUgplbXBsb3llZUlkEjMKFWFsbG9jYXRpb25fcGVyY2'
    'VudGFnZRgIIAEoAVIUYWxsb2NhdGlvblBlcmNlbnRhZ2USRQoIYW5hbHlzaXMYCSADKAsyKS5w'
    'YXlyb2xsLmFjY291bnRpbmcudjEuQW5hbHlzaXNBc3NpZ25tZW50UghhbmFseXNpcw==');

@$core.Deprecated('Use analysisDimensionDescriptor instead')
const AnalysisDimension$json = {
  '1': 'AnalysisDimension',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'slot_number', '3': 2, '4': 1, '5': 5, '10': 'slotNumber'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'dimension_type', '3': 5, '4': 1, '5': 9, '10': 'dimensionType'},
    {'1': 'is_active', '3': 6, '4': 1, '5': 8, '10': 'isActive'},
    {'1': 'is_required', '3': 7, '4': 1, '5': 8, '10': 'isRequired'},
  ],
};

/// Descriptor for `AnalysisDimension`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisDimensionDescriptor = $convert.base64Decode(
    'ChFBbmFseXNpc0RpbWVuc2lvbhIOCgJpZBgBIAEoA1ICaWQSHwoLc2xvdF9udW1iZXIYAiABKA'
    'VSCnNsb3ROdW1iZXISEgoEY29kZRgDIAEoCVIEY29kZRISCgRuYW1lGAQgASgJUgRuYW1lEiUK'
    'DmRpbWVuc2lvbl90eXBlGAUgASgJUg1kaW1lbnNpb25UeXBlEhsKCWlzX2FjdGl2ZRgGIAEoCF'
    'IIaXNBY3RpdmUSHwoLaXNfcmVxdWlyZWQYByABKAhSCmlzUmVxdWlyZWQ=');

@$core.Deprecated('Use analysisDimensionValueDescriptor instead')
const AnalysisDimensionValue$json = {
  '1': 'AnalysisDimensionValue',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'analysis_dimension_id',
      '3': 2,
      '4': 1,
      '5': 3,
      '10': 'analysisDimensionId'
    },
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'parent_id', '3': 5, '4': 1, '5': 3, '10': 'parentId'},
    {'1': 'is_active', '3': 6, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `AnalysisDimensionValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisDimensionValueDescriptor = $convert.base64Decode(
    'ChZBbmFseXNpc0RpbWVuc2lvblZhbHVlEg4KAmlkGAEgASgDUgJpZBIyChVhbmFseXNpc19kaW'
    '1lbnNpb25faWQYAiABKANSE2FuYWx5c2lzRGltZW5zaW9uSWQSEgoEY29kZRgDIAEoCVIEY29k'
    'ZRISCgRuYW1lGAQgASgJUgRuYW1lEhsKCXBhcmVudF9pZBgFIAEoA1IIcGFyZW50SWQSGwoJaX'
    'NfYWN0aXZlGAYgASgIUghpc0FjdGl2ZQ==');

@$core.Deprecated('Use analysisAssignmentDescriptor instead')
const AnalysisAssignment$json = {
  '1': 'AnalysisAssignment',
  '2': [
    {
      '1': 'analysis_dimension_id',
      '3': 1,
      '4': 1,
      '5': 3,
      '10': 'analysisDimensionId'
    },
    {'1': 'slot_number', '3': 2, '4': 1, '5': 5, '10': 'slotNumber'},
    {
      '1': 'analysis_dimension_value_id',
      '3': 3,
      '4': 1,
      '5': 3,
      '10': 'analysisDimensionValueId'
    },
    {'1': 'dimension_code', '3': 4, '4': 1, '5': 9, '10': 'dimensionCode'},
    {'1': 'value_code', '3': 5, '4': 1, '5': 9, '10': 'valueCode'},
  ],
};

/// Descriptor for `AnalysisAssignment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisAssignmentDescriptor = $convert.base64Decode(
    'ChJBbmFseXNpc0Fzc2lnbm1lbnQSMgoVYW5hbHlzaXNfZGltZW5zaW9uX2lkGAEgASgDUhNhbm'
    'FseXNpc0RpbWVuc2lvbklkEh8KC3Nsb3RfbnVtYmVyGAIgASgFUgpzbG90TnVtYmVyEj0KG2Fu'
    'YWx5c2lzX2RpbWVuc2lvbl92YWx1ZV9pZBgDIAEoA1IYYW5hbHlzaXNEaW1lbnNpb25WYWx1ZU'
    'lkEiUKDmRpbWVuc2lvbl9jb2RlGAQgASgJUg1kaW1lbnNpb25Db2RlEh0KCnZhbHVlX2NvZGUY'
    'BSABKAlSCXZhbHVlQ29kZQ==');

@$core.Deprecated('Use accountMappingDescriptor instead')
const AccountMapping$json = {
  '1': 'AccountMapping',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'component_type', '3': 2, '4': 1, '5': 9, '10': 'componentType'},
    {'1': 'component_id', '3': 3, '4': 1, '5': 3, '10': 'componentId'},
    {'1': 'debit_account_id', '3': 4, '4': 1, '5': 3, '10': 'debitAccountId'},
    {'1': 'credit_account_id', '3': 5, '4': 1, '5': 3, '10': 'creditAccountId'},
    {'1': 'payroll_group_id', '3': 6, '4': 1, '5': 3, '10': 'payrollGroupId'},
    {
      '1': 'employee_category',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'employeeCategory'
    },
    {'1': 'priority', '3': 8, '4': 1, '5': 5, '10': 'priority'},
  ],
};

/// Descriptor for `AccountMapping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List accountMappingDescriptor = $convert.base64Decode(
    'Cg5BY2NvdW50TWFwcGluZxIOCgJpZBgBIAEoA1ICaWQSJQoOY29tcG9uZW50X3R5cGUYAiABKA'
    'lSDWNvbXBvbmVudFR5cGUSIQoMY29tcG9uZW50X2lkGAMgASgDUgtjb21wb25lbnRJZBIoChBk'
    'ZWJpdF9hY2NvdW50X2lkGAQgASgDUg5kZWJpdEFjY291bnRJZBIqChFjcmVkaXRfYWNjb3VudF'
    '9pZBgFIAEoA1IPY3JlZGl0QWNjb3VudElkEigKEHBheXJvbGxfZ3JvdXBfaWQYBiABKANSDnBh'
    'eXJvbGxHcm91cElkEisKEWVtcGxveWVlX2NhdGVnb3J5GAcgASgJUhBlbXBsb3llZUNhdGVnb3'
    'J5EhoKCHByaW9yaXR5GAggASgFUghwcmlvcml0eQ==');

@$core.Deprecated('Use trialBalanceRowDescriptor instead')
const TrialBalanceRow$json = {
  '1': 'TrialBalanceRow',
  '2': [
    {'1': 'account_id', '3': 1, '4': 1, '5': 3, '10': 'accountId'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'debit',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'debit'
    },
    {
      '1': 'credit',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'credit'
    },
    {
      '1': 'balance',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'balance'
    },
  ],
};

/// Descriptor for `TrialBalanceRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trialBalanceRowDescriptor = $convert.base64Decode(
    'Cg9UcmlhbEJhbGFuY2VSb3cSHQoKYWNjb3VudF9pZBgBIAEoA1IJYWNjb3VudElkEhIKBGNvZG'
    'UYAiABKAlSBGNvZGUSEgoEbmFtZRgDIAEoCVIEbmFtZRISCgR0eXBlGAQgASgJUgR0eXBlEi4K'
    'BWRlYml0GAUgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSBWRlYml0EjAKBmNyZWRpdB'
    'gGIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgZjcmVkaXQSMgoHYmFsYW5jZRgHIAEo'
    'CzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgdiYWxhbmNl');
