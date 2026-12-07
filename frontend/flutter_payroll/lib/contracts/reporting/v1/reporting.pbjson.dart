// This is a generated file - do not edit.
//
// Generated from reporting/v1/reporting.proto.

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

@$core.Deprecated('Use reportRequestDescriptor instead')
const ReportRequest$json = {
  '1': 'ReportRequest',
  '2': [
    {'1': 'report_code', '3': 1, '4': 1, '5': 9, '10': 'reportCode'},
    {'1': 'from_date', '3': 2, '4': 1, '5': 9, '10': 'fromDate'},
    {'1': 'to_date', '3': 3, '4': 1, '5': 9, '10': 'toDate'},
    {'1': 'payroll_run_id', '3': 4, '4': 1, '5': 3, '10': 'payrollRunId'},
    {'1': 'organization_id', '3': 5, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'branch_id', '3': 6, '4': 1, '5': 3, '10': 'branchId'},
    {'1': 'department_id', '3': 7, '4': 1, '5': 3, '10': 'departmentId'},
    {'1': 'cost_centre_id', '3': 8, '4': 1, '5': 3, '10': 'costCentreId'},
    {'1': 'project_id', '3': 9, '4': 1, '5': 3, '10': 'projectId'},
    {'1': 'employee_id', '3': 10, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'payroll_group_id', '3': 11, '4': 1, '5': 3, '10': 'payrollGroupId'},
    {
      '1': 'employee_category',
      '3': 12,
      '4': 1,
      '5': 9,
      '10': 'employeeCategory'
    },
    {
      '1': 'analysis_dimension_id',
      '3': 13,
      '4': 1,
      '5': 3,
      '10': 'analysisDimensionId'
    },
    {'1': 'format', '3': 14, '4': 1, '5': 9, '10': 'format'},
  ],
};

/// Descriptor for `ReportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportRequestDescriptor = $convert.base64Decode(
    'Cg1SZXBvcnRSZXF1ZXN0Eh8KC3JlcG9ydF9jb2RlGAEgASgJUgpyZXBvcnRDb2RlEhsKCWZyb2'
    '1fZGF0ZRgCIAEoCVIIZnJvbURhdGUSFwoHdG9fZGF0ZRgDIAEoCVIGdG9EYXRlEiQKDnBheXJv'
    'bGxfcnVuX2lkGAQgASgDUgxwYXlyb2xsUnVuSWQSJwoPb3JnYW5pemF0aW9uX2lkGAUgASgDUg'
    '5vcmdhbml6YXRpb25JZBIbCglicmFuY2hfaWQYBiABKANSCGJyYW5jaElkEiMKDWRlcGFydG1l'
    'bnRfaWQYByABKANSDGRlcGFydG1lbnRJZBIkCg5jb3N0X2NlbnRyZV9pZBgIIAEoA1IMY29zdE'
    'NlbnRyZUlkEh0KCnByb2plY3RfaWQYCSABKANSCXByb2plY3RJZBIfCgtlbXBsb3llZV9pZBgK'
    'IAEoA1IKZW1wbG95ZWVJZBIoChBwYXlyb2xsX2dyb3VwX2lkGAsgASgDUg5wYXlyb2xsR3JvdX'
    'BJZBIrChFlbXBsb3llZV9jYXRlZ29yeRgMIAEoCVIQZW1wbG95ZWVDYXRlZ29yeRIyChVhbmFs'
    'eXNpc19kaW1lbnNpb25faWQYDSABKANSE2FuYWx5c2lzRGltZW5zaW9uSWQSFgoGZm9ybWF0GA'
    '4gASgJUgZmb3JtYXQ=');

@$core.Deprecated('Use reportColumnDescriptor instead')
const ReportColumn$json = {
  '1': 'ReportColumn',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'type', '3': 3, '4': 1, '5': 9, '10': 'type'},
  ],
};

/// Descriptor for `ReportColumn`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportColumnDescriptor = $convert.base64Decode(
    'CgxSZXBvcnRDb2x1bW4SEAoDa2V5GAEgASgJUgNrZXkSFAoFbGFiZWwYAiABKAlSBWxhYmVsEh'
    'IKBHR5cGUYAyABKAlSBHR5cGU=');

@$core.Deprecated('Use reportResultDescriptor instead')
const ReportResult$json = {
  '1': 'ReportResult',
  '2': [
    {'1': 'report_code', '3': 1, '4': 1, '5': 9, '10': 'reportCode'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'columns',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.payroll.reporting.v1.ReportColumn',
      '10': 'columns'
    },
    {
      '1': 'rows',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.payroll.reporting.v1.ReportRow',
      '10': 'rows'
    },
    {
      '1': 'totals',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.payroll.reporting.v1.ReportResult.TotalsEntry',
      '10': 'totals'
    },
    {'1': 'generated_at', '3': 6, '4': 1, '5': 9, '10': 'generatedAt'},
  ],
  '3': [ReportResult_TotalsEntry$json],
};

@$core.Deprecated('Use reportResultDescriptor instead')
const ReportResult_TotalsEntry$json = {
  '1': 'TotalsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ReportResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportResultDescriptor = $convert.base64Decode(
    'CgxSZXBvcnRSZXN1bHQSHwoLcmVwb3J0X2NvZGUYASABKAlSCnJlcG9ydENvZGUSFAoFdGl0bG'
    'UYAiABKAlSBXRpdGxlEjwKB2NvbHVtbnMYAyADKAsyIi5wYXlyb2xsLnJlcG9ydGluZy52MS5S'
    'ZXBvcnRDb2x1bW5SB2NvbHVtbnMSMwoEcm93cxgEIAMoCzIfLnBheXJvbGwucmVwb3J0aW5nLn'
    'YxLlJlcG9ydFJvd1IEcm93cxJGCgZ0b3RhbHMYBSADKAsyLi5wYXlyb2xsLnJlcG9ydGluZy52'
    'MS5SZXBvcnRSZXN1bHQuVG90YWxzRW50cnlSBnRvdGFscxIhCgxnZW5lcmF0ZWRfYXQYBiABKA'
    'lSC2dlbmVyYXRlZEF0GjkKC1RvdGFsc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVl'
    'GAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use reportRowDescriptor instead')
const ReportRow$json = {
  '1': 'ReportRow',
  '2': [
    {
      '1': 'values',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.payroll.reporting.v1.ReportRow.ValuesEntry',
      '10': 'values'
    },
  ],
  '3': [ReportRow_ValuesEntry$json],
};

@$core.Deprecated('Use reportRowDescriptor instead')
const ReportRow_ValuesEntry$json = {
  '1': 'ValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ReportRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportRowDescriptor = $convert.base64Decode(
    'CglSZXBvcnRSb3cSQwoGdmFsdWVzGAEgAygLMisucGF5cm9sbC5yZXBvcnRpbmcudjEuUmVwb3'
    'J0Um93LlZhbHVlc0VudHJ5UgZ2YWx1ZXMaOQoLVmFsdWVzRW50cnkSEAoDa2V5GAEgASgJUgNr'
    'ZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use payrollRegisterRowDescriptor instead')
const PayrollRegisterRow$json = {
  '1': 'PayrollRegisterRow',
  '2': [
    {'1': 'employee_number', '3': 1, '4': 1, '5': 9, '10': 'employeeNumber'},
    {'1': 'employee_name', '3': 2, '4': 1, '5': 9, '10': 'employeeName'},
    {'1': 'department', '3': 3, '4': 1, '5': 9, '10': 'department'},
    {'1': 'branch', '3': 4, '4': 1, '5': 9, '10': 'branch'},
    {
      '1': 'basic_salary',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'basicSalary'
    },
    {
      '1': 'gross',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'gross'
    },
    {
      '1': 'paye',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'paye'
    },
    {
      '1': 'pension',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'pension'
    },
    {
      '1': 'total_deductions',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalDeductions'
    },
    {
      '1': 'net_pay',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'netPay'
    },
    {
      '1': 'employer_cost',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerCost'
    },
  ],
};

/// Descriptor for `PayrollRegisterRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollRegisterRowDescriptor = $convert.base64Decode(
    'ChJQYXlyb2xsUmVnaXN0ZXJSb3cSJwoPZW1wbG95ZWVfbnVtYmVyGAEgASgJUg5lbXBsb3llZU'
    '51bWJlchIjCg1lbXBsb3llZV9uYW1lGAIgASgJUgxlbXBsb3llZU5hbWUSHgoKZGVwYXJ0bWVu'
    'dBgDIAEoCVIKZGVwYXJ0bWVudBIWCgZicmFuY2gYBCABKAlSBmJyYW5jaBI7CgxiYXNpY19zYW'
    'xhcnkYBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVILYmFzaWNTYWxhcnkSLgoFZ3Jv'
    'c3MYBiABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIFZ3Jvc3MSLAoEcGF5ZRgHIAEoCz'
    'IYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgRwYXllEjIKB3BlbnNpb24YCCABKAsyGC5wYXly'
    'b2xsLmNvbW1vbi52MS5Nb25leVIHcGVuc2lvbhJDChB0b3RhbF9kZWR1Y3Rpb25zGAkgASgLMh'
    'gucGF5cm9sbC5jb21tb24udjEuTW9uZXlSD3RvdGFsRGVkdWN0aW9ucxIxCgduZXRfcGF5GAog'
    'ASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSBm5ldFBheRI9Cg1lbXBsb3llcl9jb3N0GA'
    'sgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSDGVtcGxveWVyQ29zdA==');

@$core.Deprecated('Use statutoryScheduleRowDescriptor instead')
const StatutoryScheduleRow$json = {
  '1': 'StatutoryScheduleRow',
  '2': [
    {'1': 'employee_number', '3': 1, '4': 1, '5': 9, '10': 'employeeNumber'},
    {'1': 'tin_or_ssnit', '3': 2, '4': 1, '5': 9, '10': 'tinOrSsnit'},
    {'1': 'employee_name', '3': 3, '4': 1, '5': 9, '10': 'employeeName'},
    {
      '1': 'taxable_or_pensionable',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxableOrPensionable'
    },
    {
      '1': 'employee_contribution',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeeContribution'
    },
    {
      '1': 'employer_contribution',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerContribution'
    },
    {
      '1': 'tax_or_total',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxOrTotal'
    },
  ],
};

/// Descriptor for `StatutoryScheduleRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statutoryScheduleRowDescriptor = $convert.base64Decode(
    'ChRTdGF0dXRvcnlTY2hlZHVsZVJvdxInCg9lbXBsb3llZV9udW1iZXIYASABKAlSDmVtcGxveW'
    'VlTnVtYmVyEiAKDHRpbl9vcl9zc25pdBgCIAEoCVIKdGluT3JTc25pdBIjCg1lbXBsb3llZV9u'
    'YW1lGAMgASgJUgxlbXBsb3llZU5hbWUSTgoWdGF4YWJsZV9vcl9wZW5zaW9uYWJsZRgEIAEoCz'
    'IYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UhR0YXhhYmxlT3JQZW5zaW9uYWJsZRJNChVlbXBs'
    'b3llZV9jb250cmlidXRpb24YBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIUZW1wbG'
    '95ZWVDb250cmlidXRpb24STQoVZW1wbG95ZXJfY29udHJpYnV0aW9uGAYgASgLMhgucGF5cm9s'
    'bC5jb21tb24udjEuTW9uZXlSFGVtcGxveWVyQ29udHJpYnV0aW9uEjoKDHRheF9vcl90b3RhbB'
    'gHIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ugp0YXhPclRvdGFs');
