// This is a generated file - do not edit.
//
// Generated from payroll/v1/payroll.proto.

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

@$core.Deprecated('Use payrollRunStatusDescriptor instead')
const PayrollRunStatus$json = {
  '1': 'PayrollRunStatus',
  '2': [
    {'1': 'RUN_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'DRAFT', '2': 1},
    {'1': 'CALCULATED', '2': 2},
    {'1': 'VALIDATED', '2': 3},
    {'1': 'REVIEW', '2': 4},
    {'1': 'APPROVED', '2': 5},
    {'1': 'POSTED', '2': 6},
    {'1': 'PAID', '2': 7},
    {'1': 'CLOSED', '2': 8},
    {'1': 'REVERSED', '2': 9},
  ],
};

/// Descriptor for `PayrollRunStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List payrollRunStatusDescriptor = $convert.base64Decode(
    'ChBQYXlyb2xsUnVuU3RhdHVzEhoKFlJVTl9TVEFUVVNfVU5TUEVDSUZJRUQQABIJCgVEUkFGVB'
    'ABEg4KCkNBTENVTEFURUQQAhINCglWQUxJREFURUQQAxIKCgZSRVZJRVcQBBIMCghBUFBST1ZF'
    'RBAFEgoKBlBPU1RFRBAGEggKBFBBSUQQBxIKCgZDTE9TRUQQCBIMCghSRVZFUlNFRBAJ');

@$core.Deprecated('Use payrollPeriodDescriptor instead')
const PayrollPeriod$json = {
  '1': 'PayrollPeriod',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'payroll_group_id', '3': 2, '4': 1, '5': 3, '10': 'payrollGroupId'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'start_date', '3': 4, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 5, '4': 1, '5': 9, '10': 'endDate'},
    {'1': 'payment_date', '3': 6, '4': 1, '5': 9, '10': 'paymentDate'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {'1': 'working_days', '3': 8, '4': 1, '5': 5, '10': 'workingDays'},
    {
      '1': 'statutory_rule_set_id',
      '3': 9,
      '4': 1,
      '5': 3,
      '10': 'statutoryRuleSetId'
    },
  ],
};

/// Descriptor for `PayrollPeriod`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollPeriodDescriptor = $convert.base64Decode(
    'Cg1QYXlyb2xsUGVyaW9kEg4KAmlkGAEgASgDUgJpZBIoChBwYXlyb2xsX2dyb3VwX2lkGAIgAS'
    'gDUg5wYXlyb2xsR3JvdXBJZBISCgRjb2RlGAMgASgJUgRjb2RlEh0KCnN0YXJ0X2RhdGUYBCAB'
    'KAlSCXN0YXJ0RGF0ZRIZCghlbmRfZGF0ZRgFIAEoCVIHZW5kRGF0ZRIhCgxwYXltZW50X2RhdG'
    'UYBiABKAlSC3BheW1lbnREYXRlEhYKBnN0YXR1cxgHIAEoCVIGc3RhdHVzEiEKDHdvcmtpbmdf'
    'ZGF5cxgIIAEoBVILd29ya2luZ0RheXMSMQoVc3RhdHV0b3J5X3J1bGVfc2V0X2lkGAkgASgDUh'
    'JzdGF0dXRvcnlSdWxlU2V0SWQ=');

@$core.Deprecated('Use payrollRunDescriptor instead')
const PayrollRun$json = {
  '1': 'PayrollRun',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'payroll_group_id', '3': 3, '4': 1, '5': 3, '10': 'payrollGroupId'},
    {'1': 'payroll_period_id', '3': 4, '4': 1, '5': 3, '10': 'payrollPeriodId'},
    {
      '1': 'statutory_rule_set_id',
      '3': 5,
      '4': 1,
      '5': 3,
      '10': 'statutoryRuleSetId'
    },
    {'1': 'run_number', '3': 6, '4': 1, '5': 9, '10': 'runNumber'},
    {'1': 'type', '3': 7, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'status',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.payroll.payroll.v1.PayrollRunStatus',
      '10': 'status'
    },
    {'1': 'employee_count', '3': 9, '4': 1, '5': 5, '10': 'employeeCount'},
    {
      '1': 'total_gross',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalGross'
    },
    {
      '1': 'total_deductions',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalDeductions'
    },
    {
      '1': 'total_paye',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalPaye'
    },
    {
      '1': 'total_employee_pension',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalEmployeePension'
    },
    {
      '1': 'total_employer_pension',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalEmployerPension'
    },
    {
      '1': 'total_net_pay',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalNetPay'
    },
    {
      '1': 'total_employer_cost',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalEmployerCost'
    },
    {'1': 'exception_count', '3': 17, '4': 1, '5': 5, '10': 'exceptionCount'},
    {
      '1': 'exceptions',
      '3': 18,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollException',
      '10': 'exceptions'
    },
    {
      '1': 'period',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollPeriod',
      '10': 'period'
    },
    {'1': 'calculated_at', '3': 20, '4': 1, '5': 9, '10': 'calculatedAt'},
    {'1': 'approved_at', '3': 21, '4': 1, '5': 9, '10': 'approvedAt'},
    {'1': 'posted_at', '3': 22, '4': 1, '5': 9, '10': 'postedAt'},
  ],
};

/// Descriptor for `PayrollRun`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollRunDescriptor = $convert.base64Decode(
    'CgpQYXlyb2xsUnVuEg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKANSDm'
    '9yZ2FuaXphdGlvbklkEigKEHBheXJvbGxfZ3JvdXBfaWQYAyABKANSDnBheXJvbGxHcm91cElk'
    'EioKEXBheXJvbGxfcGVyaW9kX2lkGAQgASgDUg9wYXlyb2xsUGVyaW9kSWQSMQoVc3RhdHV0b3'
    'J5X3J1bGVfc2V0X2lkGAUgASgDUhJzdGF0dXRvcnlSdWxlU2V0SWQSHQoKcnVuX251bWJlchgG'
    'IAEoCVIJcnVuTnVtYmVyEhIKBHR5cGUYByABKAlSBHR5cGUSPAoGc3RhdHVzGAggASgOMiQucG'
    'F5cm9sbC5wYXlyb2xsLnYxLlBheXJvbGxSdW5TdGF0dXNSBnN0YXR1cxIlCg5lbXBsb3llZV9j'
    'b3VudBgJIAEoBVINZW1wbG95ZWVDb3VudBI5Cgt0b3RhbF9ncm9zcxgKIAEoCzIYLnBheXJvbG'
    'wuY29tbW9uLnYxLk1vbmV5Ugp0b3RhbEdyb3NzEkMKEHRvdGFsX2RlZHVjdGlvbnMYCyABKAsy'
    'GC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIPdG90YWxEZWR1Y3Rpb25zEjcKCnRvdGFsX3BheW'
    'UYDCABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIJdG90YWxQYXllEk4KFnRvdGFsX2Vt'
    'cGxveWVlX3BlbnNpb24YDSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIUdG90YWxFbX'
    'Bsb3llZVBlbnNpb24STgoWdG90YWxfZW1wbG95ZXJfcGVuc2lvbhgOIAEoCzIYLnBheXJvbGwu'
    'Y29tbW9uLnYxLk1vbmV5UhR0b3RhbEVtcGxveWVyUGVuc2lvbhI8Cg10b3RhbF9uZXRfcGF5GA'
    '8gASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSC3RvdGFsTmV0UGF5EkgKE3RvdGFsX2Vt'
    'cGxveWVyX2Nvc3QYECABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIRdG90YWxFbXBsb3'
    'llckNvc3QSJwoPZXhjZXB0aW9uX2NvdW50GBEgASgFUg5leGNlcHRpb25Db3VudBJECgpleGNl'
    'cHRpb25zGBIgAygLMiQucGF5cm9sbC5wYXlyb2xsLnYxLlBheXJvbGxFeGNlcHRpb25SCmV4Y2'
    'VwdGlvbnMSOQoGcGVyaW9kGBMgASgLMiEucGF5cm9sbC5wYXlyb2xsLnYxLlBheXJvbGxQZXJp'
    'b2RSBnBlcmlvZBIjCg1jYWxjdWxhdGVkX2F0GBQgASgJUgxjYWxjdWxhdGVkQXQSHwoLYXBwcm'
    '92ZWRfYXQYFSABKAlSCmFwcHJvdmVkQXQSGwoJcG9zdGVkX2F0GBYgASgJUghwb3N0ZWRBdA==');

@$core.Deprecated('Use payrollRunEmployeeDescriptor instead')
const PayrollRunEmployee$json = {
  '1': 'PayrollRunEmployee',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'payroll_run_id', '3': 2, '4': 1, '5': 3, '10': 'payrollRunId'},
    {'1': 'employee_id', '3': 3, '4': 1, '5': 3, '10': 'employeeId'},
    {
      '1': 'basic_salary',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'basicSalary'
    },
    {
      '1': 'prorated_basic',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'proratedBasic'
    },
    {'1': 'payable_days', '3': 6, '4': 1, '5': 1, '10': 'payableDays'},
    {'1': 'period_days', '3': 7, '4': 1, '5': 1, '10': 'periodDays'},
    {
      '1': 'gross_earnings',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'grossEarnings'
    },
    {
      '1': 'taxable_earnings',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxableEarnings'
    },
    {
      '1': 'pensionable_earnings',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'pensionableEarnings'
    },
    {
      '1': 'employee_pension',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeePension'
    },
    {
      '1': 'employer_pension',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerPension'
    },
    {
      '1': 'paye',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'paye'
    },
    {
      '1': 'total_deductions',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalDeductions'
    },
    {
      '1': 'net_pay',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'netPay'
    },
    {
      '1': 'employer_cost',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerCost'
    },
    {
      '1': 'earnings',
      '3': 17,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollEarning',
      '10': 'earnings'
    },
    {
      '1': 'deductions',
      '3': 18,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollDeduction',
      '10': 'deductions'
    },
    {
      '1': 'tax_details',
      '3': 19,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.TaxBandResult',
      '10': 'taxDetails'
    },
    {'1': 'warnings', '3': 20, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `PayrollRunEmployee`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollRunEmployeeDescriptor = $convert.base64Decode(
    'ChJQYXlyb2xsUnVuRW1wbG95ZWUSDgoCaWQYASABKANSAmlkEiQKDnBheXJvbGxfcnVuX2lkGA'
    'IgASgDUgxwYXlyb2xsUnVuSWQSHwoLZW1wbG95ZWVfaWQYAyABKANSCmVtcGxveWVlSWQSOwoM'
    'YmFzaWNfc2FsYXJ5GAQgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSC2Jhc2ljU2FsYX'
    'J5Ej8KDnByb3JhdGVkX2Jhc2ljGAUgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSDXBy'
    'b3JhdGVkQmFzaWMSIQoMcGF5YWJsZV9kYXlzGAYgASgBUgtwYXlhYmxlRGF5cxIfCgtwZXJpb2'
    'RfZGF5cxgHIAEoAVIKcGVyaW9kRGF5cxI/Cg5ncm9zc19lYXJuaW5ncxgIIAEoCzIYLnBheXJv'
    'bGwuY29tbW9uLnYxLk1vbmV5Ug1ncm9zc0Vhcm5pbmdzEkMKEHRheGFibGVfZWFybmluZ3MYCS'
    'ABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIPdGF4YWJsZUVhcm5pbmdzEksKFHBlbnNp'
    'b25hYmxlX2Vhcm5pbmdzGAogASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSE3BlbnNpb2'
    '5hYmxlRWFybmluZ3MSQwoQZW1wbG95ZWVfcGVuc2lvbhgLIAEoCzIYLnBheXJvbGwuY29tbW9u'
    'LnYxLk1vbmV5Ug9lbXBsb3llZVBlbnNpb24SQwoQZW1wbG95ZXJfcGVuc2lvbhgMIAEoCzIYLn'
    'BheXJvbGwuY29tbW9uLnYxLk1vbmV5Ug9lbXBsb3llclBlbnNpb24SLAoEcGF5ZRgNIAEoCzIY'
    'LnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgRwYXllEkMKEHRvdGFsX2RlZHVjdGlvbnMYDiABKA'
    'syGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIPdG90YWxEZWR1Y3Rpb25zEjEKB25ldF9wYXkY'
    'DyABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIGbmV0UGF5Ej0KDWVtcGxveWVyX2Nvc3'
    'QYECABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIMZW1wbG95ZXJDb3N0Ej4KCGVhcm5p'
    'bmdzGBEgAygLMiIucGF5cm9sbC5wYXlyb2xsLnYxLlBheXJvbGxFYXJuaW5nUghlYXJuaW5ncx'
    'JECgpkZWR1Y3Rpb25zGBIgAygLMiQucGF5cm9sbC5wYXlyb2xsLnYxLlBheXJvbGxEZWR1Y3Rp'
    'b25SCmRlZHVjdGlvbnMSQgoLdGF4X2RldGFpbHMYEyADKAsyIS5wYXlyb2xsLnBheXJvbGwudj'
    'EuVGF4QmFuZFJlc3VsdFIKdGF4RGV0YWlscxIaCgh3YXJuaW5ncxgUIAMoCVIId2FybmluZ3M=');

@$core.Deprecated('Use payrollEarningDescriptor instead')
const PayrollEarning$json = {
  '1': 'PayrollEarning',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'earning_type_id', '3': 2, '4': 1, '5': 3, '10': 'earningTypeId'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'amount',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'quantity', '3': 6, '4': 1, '5': 1, '10': 'quantity'},
    {
      '1': 'rate',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'rate'
    },
    {'1': 'is_taxable', '3': 8, '4': 1, '5': 8, '10': 'isTaxable'},
    {'1': 'is_pensionable', '3': 9, '4': 1, '5': 8, '10': 'isPensionable'},
    {'1': 'source', '3': 10, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `PayrollEarning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollEarningDescriptor = $convert.base64Decode(
    'Cg5QYXlyb2xsRWFybmluZxIOCgJpZBgBIAEoA1ICaWQSJgoPZWFybmluZ190eXBlX2lkGAIgAS'
    'gDUg1lYXJuaW5nVHlwZUlkEhIKBGNvZGUYAyABKAlSBGNvZGUSEgoEbmFtZRgEIAEoCVIEbmFt'
    'ZRIwCgZhbW91bnQYBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIGYW1vdW50EhoKCH'
    'F1YW50aXR5GAYgASgBUghxdWFudGl0eRIsCgRyYXRlGAcgASgLMhgucGF5cm9sbC5jb21tb24u'
    'djEuTW9uZXlSBHJhdGUSHQoKaXNfdGF4YWJsZRgIIAEoCFIJaXNUYXhhYmxlEiUKDmlzX3Blbn'
    'Npb25hYmxlGAkgASgIUg1pc1BlbnNpb25hYmxlEhYKBnNvdXJjZRgKIAEoCVIGc291cmNl');

@$core.Deprecated('Use payrollDeductionDescriptor instead')
const PayrollDeduction$json = {
  '1': 'PayrollDeduction',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'deduction_type_id', '3': 2, '4': 1, '5': 3, '10': 'deductionTypeId'},
    {'1': 'loan_id', '3': 3, '4': 1, '5': 3, '10': 'loanId'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 5, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'amount',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'is_statutory', '3': 7, '4': 1, '5': 8, '10': 'isStatutory'},
    {'1': 'is_loan_repayment', '3': 8, '4': 1, '5': 8, '10': 'isLoanRepayment'},
    {'1': 'priority', '3': 9, '4': 1, '5': 5, '10': 'priority'},
  ],
};

/// Descriptor for `PayrollDeduction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollDeductionDescriptor = $convert.base64Decode(
    'ChBQYXlyb2xsRGVkdWN0aW9uEg4KAmlkGAEgASgDUgJpZBIqChFkZWR1Y3Rpb25fdHlwZV9pZB'
    'gCIAEoA1IPZGVkdWN0aW9uVHlwZUlkEhcKB2xvYW5faWQYAyABKANSBmxvYW5JZBISCgRjb2Rl'
    'GAQgASgJUgRjb2RlEhIKBG5hbWUYBSABKAlSBG5hbWUSMAoGYW1vdW50GAYgASgLMhgucGF5cm'
    '9sbC5jb21tb24udjEuTW9uZXlSBmFtb3VudBIhCgxpc19zdGF0dXRvcnkYByABKAhSC2lzU3Rh'
    'dHV0b3J5EioKEWlzX2xvYW5fcmVwYXltZW50GAggASgIUg9pc0xvYW5SZXBheW1lbnQSGgoIcH'
    'Jpb3JpdHkYCSABKAVSCHByaW9yaXR5');

@$core.Deprecated('Use taxBandResultDescriptor instead')
const TaxBandResult$json = {
  '1': 'TaxBandResult',
  '2': [
    {'1': 'sequence', '3': 1, '4': 1, '5': 5, '10': 'sequence'},
    {
      '1': 'bracket_from',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'bracketFrom'
    },
    {
      '1': 'bracket_to',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'bracketTo'
    },
    {'1': 'rate', '3': 4, '4': 1, '5': 1, '10': 'rate'},
    {
      '1': 'taxable_amount',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxableAmount'
    },
    {
      '1': 'tax_amount',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxAmount'
    },
    {'1': 'kind', '3': 7, '4': 1, '5': 9, '10': 'kind'},
  ],
};

/// Descriptor for `TaxBandResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taxBandResultDescriptor = $convert.base64Decode(
    'Cg1UYXhCYW5kUmVzdWx0EhoKCHNlcXVlbmNlGAEgASgFUghzZXF1ZW5jZRI7CgxicmFja2V0X2'
    'Zyb20YAiABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVILYnJhY2tldEZyb20SNwoKYnJh'
    'Y2tldF90bxgDIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UglicmFja2V0VG8SEgoEcm'
    'F0ZRgEIAEoAVIEcmF0ZRI/Cg50YXhhYmxlX2Ftb3VudBgFIAEoCzIYLnBheXJvbGwuY29tbW9u'
    'LnYxLk1vbmV5Ug10YXhhYmxlQW1vdW50EjcKCnRheF9hbW91bnQYBiABKAsyGC5wYXlyb2xsLm'
    'NvbW1vbi52MS5Nb25leVIJdGF4QW1vdW50EhIKBGtpbmQYByABKAlSBGtpbmQ=');

@$core.Deprecated('Use payrollExceptionDescriptor instead')
const PayrollException$json = {
  '1': 'PayrollException',
  '2': [
    {'1': 'employee_id', '3': 1, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'employee_number', '3': 2, '4': 1, '5': 9, '10': 'employeeNumber'},
    {'1': 'employee_name', '3': 3, '4': 1, '5': 9, '10': 'employeeName'},
    {'1': 'message', '3': 4, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `PayrollException`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollExceptionDescriptor = $convert.base64Decode(
    'ChBQYXlyb2xsRXhjZXB0aW9uEh8KC2VtcGxveWVlX2lkGAEgASgDUgplbXBsb3llZUlkEicKD2'
    'VtcGxveWVlX251bWJlchgCIAEoCVIOZW1wbG95ZWVOdW1iZXISIwoNZW1wbG95ZWVfbmFtZRgD'
    'IAEoCVIMZW1wbG95ZWVOYW1lEhgKB21lc3NhZ2UYBCABKAlSB21lc3NhZ2U=');

@$core.Deprecated('Use payslipDescriptor instead')
const Payslip$json = {
  '1': 'Payslip',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'payslip_number', '3': 2, '4': 1, '5': 9, '10': 'payslipNumber'},
    {'1': 'period_code', '3': 3, '4': 1, '5': 9, '10': 'periodCode'},
    {'1': 'employee_id', '3': 4, '4': 1, '5': 3, '10': 'employeeId'},
    {
      '1': 'gross_pay',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'grossPay'
    },
    {
      '1': 'total_deductions',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'totalDeductions'
    },
    {
      '1': 'net_pay',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'netPay'
    },
    {
      '1': 'earnings',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollEarning',
      '10': 'earnings'
    },
    {
      '1': 'deductions',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.payroll.v1.PayrollDeduction',
      '10': 'deductions'
    },
    {
      '1': 'ytd_gross',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'ytdGross'
    },
    {
      '1': 'ytd_paye',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'ytdPaye'
    },
    {'1': 'published_at', '3': 12, '4': 1, '5': 9, '10': 'publishedAt'},
  ],
};

/// Descriptor for `Payslip`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payslipDescriptor = $convert.base64Decode(
    'CgdQYXlzbGlwEg4KAmlkGAEgASgDUgJpZBIlCg5wYXlzbGlwX251bWJlchgCIAEoCVINcGF5c2'
    'xpcE51bWJlchIfCgtwZXJpb2RfY29kZRgDIAEoCVIKcGVyaW9kQ29kZRIfCgtlbXBsb3llZV9p'
    'ZBgEIAEoA1IKZW1wbG95ZWVJZBI1Cglncm9zc19wYXkYBSABKAsyGC5wYXlyb2xsLmNvbW1vbi'
    '52MS5Nb25leVIIZ3Jvc3NQYXkSQwoQdG90YWxfZGVkdWN0aW9ucxgGIAEoCzIYLnBheXJvbGwu'
    'Y29tbW9uLnYxLk1vbmV5Ug90b3RhbERlZHVjdGlvbnMSMQoHbmV0X3BheRgHIAEoCzIYLnBheX'
    'JvbGwuY29tbW9uLnYxLk1vbmV5UgZuZXRQYXkSPgoIZWFybmluZ3MYCCADKAsyIi5wYXlyb2xs'
    'LnBheXJvbGwudjEuUGF5cm9sbEVhcm5pbmdSCGVhcm5pbmdzEkQKCmRlZHVjdGlvbnMYCSADKA'
    'syJC5wYXlyb2xsLnBheXJvbGwudjEuUGF5cm9sbERlZHVjdGlvblIKZGVkdWN0aW9ucxI1Cgl5'
    'dGRfZ3Jvc3MYCiABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIIeXRkR3Jvc3MSMwoIeX'
    'RkX3BheWUYCyABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIHeXRkUGF5ZRIhCgxwdWJs'
    'aXNoZWRfYXQYDCABKAlSC3B1Ymxpc2hlZEF0');
