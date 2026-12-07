// This is a generated file - do not edit.
//
// Generated from statutory/v1/statutory.proto.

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

@$core.Deprecated('Use statutoryRuleSetDescriptor instead')
const StatutoryRuleSet$json = {
  '1': 'StatutoryRuleSet',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'country_code', '3': 2, '4': 1, '5': 9, '10': 'countryCode'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'effective_from', '3': 5, '4': 1, '5': 9, '10': 'effectiveFrom'},
    {'1': 'effective_to', '3': 6, '4': 1, '5': 9, '10': 'effectiveTo'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {'1': 'is_default', '3': 8, '4': 1, '5': 8, '10': 'isDefault'},
    {
      '1': 'tax_brackets',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.statutory.v1.TaxBracket',
      '10': 'taxBrackets'
    },
    {
      '1': 'pension_rules',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.payroll.statutory.v1.PensionRule',
      '10': 'pensionRules'
    },
    {
      '1': 'bonus_rule',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.payroll.statutory.v1.BonusRule',
      '10': 'bonusRule'
    },
    {
      '1': 'overtime_rules',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.payroll.statutory.v1.OvertimeRule',
      '10': 'overtimeRules'
    },
    {
      '1': 'casual_worker_rule',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.payroll.statutory.v1.CasualWorkerRule',
      '10': 'casualWorkerRule'
    },
  ],
};

/// Descriptor for `StatutoryRuleSet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List statutoryRuleSetDescriptor = $convert.base64Decode(
    'ChBTdGF0dXRvcnlSdWxlU2V0Eg4KAmlkGAEgASgDUgJpZBIhCgxjb3VudHJ5X2NvZGUYAiABKA'
    'lSC2NvdW50cnlDb2RlEhIKBGNvZGUYAyABKAlSBGNvZGUSEgoEbmFtZRgEIAEoCVIEbmFtZRIl'
    'Cg5lZmZlY3RpdmVfZnJvbRgFIAEoCVINZWZmZWN0aXZlRnJvbRIhCgxlZmZlY3RpdmVfdG8YBi'
    'ABKAlSC2VmZmVjdGl2ZVRvEhYKBnN0YXR1cxgHIAEoCVIGc3RhdHVzEh0KCmlzX2RlZmF1bHQY'
    'CCABKAhSCWlzRGVmYXVsdBJDCgx0YXhfYnJhY2tldHMYCSADKAsyIC5wYXlyb2xsLnN0YXR1dG'
    '9yeS52MS5UYXhCcmFja2V0Ugt0YXhCcmFja2V0cxJGCg1wZW5zaW9uX3J1bGVzGAogAygLMiEu'
    'cGF5cm9sbC5zdGF0dXRvcnkudjEuUGVuc2lvblJ1bGVSDHBlbnNpb25SdWxlcxI+Cgpib251c1'
    '9ydWxlGAsgASgLMh8ucGF5cm9sbC5zdGF0dXRvcnkudjEuQm9udXNSdWxlUglib251c1J1bGUS'
    'SQoOb3ZlcnRpbWVfcnVsZXMYDCADKAsyIi5wYXlyb2xsLnN0YXR1dG9yeS52MS5PdmVydGltZV'
    'J1bGVSDW92ZXJ0aW1lUnVsZXMSVAoSY2FzdWFsX3dvcmtlcl9ydWxlGA0gASgLMiYucGF5cm9s'
    'bC5zdGF0dXRvcnkudjEuQ2FzdWFsV29ya2VyUnVsZVIQY2FzdWFsV29ya2VyUnVsZQ==');

@$core.Deprecated('Use taxBracketDescriptor instead')
const TaxBracket$json = {
  '1': 'TaxBracket',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'sequence', '3': 2, '4': 1, '5': 5, '10': 'sequence'},
    {
      '1': 'lower_bound',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'lowerBound'
    },
    {
      '1': 'upper_bound',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'upperBound'
    },
    {'1': 'rate', '3': 5, '4': 1, '5': 1, '10': 'rate'},
    {
      '1': 'employee_category',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'employeeCategory'
    },
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `TaxBracket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taxBracketDescriptor = $convert.base64Decode(
    'CgpUYXhCcmFja2V0Eg4KAmlkGAEgASgDUgJpZBIaCghzZXF1ZW5jZRgCIAEoBVIIc2VxdWVuY2'
    'USOQoLbG93ZXJfYm91bmQYAyABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIKbG93ZXJC'
    'b3VuZBI5Cgt1cHBlcl9ib3VuZBgEIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ugp1cH'
    'BlckJvdW5kEhIKBHJhdGUYBSABKAFSBHJhdGUSKwoRZW1wbG95ZWVfY2F0ZWdvcnkYBiABKAlS'
    'EGVtcGxveWVlQ2F0ZWdvcnkSIAoLZGVzY3JpcHRpb24YByABKAlSC2Rlc2NyaXB0aW9u');

@$core.Deprecated('Use pensionRuleDescriptor instead')
const PensionRule$json = {
  '1': 'PensionRule',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'scheme_code', '3': 3, '4': 1, '5': 9, '10': 'schemeCode'},
    {'1': 'employee_rate', '3': 4, '4': 1, '5': 1, '10': 'employeeRate'},
    {'1': 'employer_rate', '3': 5, '4': 1, '5': 1, '10': 'employerRate'},
    {'1': 'tier1_rate', '3': 6, '4': 1, '5': 1, '10': 'tier1Rate'},
    {'1': 'tier2_rate', '3': 7, '4': 1, '5': 1, '10': 'tier2Rate'},
    {'1': 'tier3_max_rate', '3': 8, '4': 1, '5': 1, '10': 'tier3MaxRate'},
    {
      '1': 'insurable_earnings_min',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'insurableEarningsMin'
    },
    {
      '1': 'insurable_earnings_max',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'insurableEarningsMax'
    },
    {
      '1': 'employee_tier1_rate',
      '3': 11,
      '4': 1,
      '5': 1,
      '10': 'employeeTier1Rate'
    },
    {
      '1': 'employee_tier2_rate',
      '3': 12,
      '4': 1,
      '5': 1,
      '10': 'employeeTier2Rate'
    },
  ],
};

/// Descriptor for `PensionRule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pensionRuleDescriptor = $convert.base64Decode(
    'CgtQZW5zaW9uUnVsZRIOCgJpZBgBIAEoA1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZRIfCgtzY2'
    'hlbWVfY29kZRgDIAEoCVIKc2NoZW1lQ29kZRIjCg1lbXBsb3llZV9yYXRlGAQgASgBUgxlbXBs'
    'b3llZVJhdGUSIwoNZW1wbG95ZXJfcmF0ZRgFIAEoAVIMZW1wbG95ZXJSYXRlEh0KCnRpZXIxX3'
    'JhdGUYBiABKAFSCXRpZXIxUmF0ZRIdCgp0aWVyMl9yYXRlGAcgASgBUgl0aWVyMlJhdGUSJAoO'
    'dGllcjNfbWF4X3JhdGUYCCABKAFSDHRpZXIzTWF4UmF0ZRJOChZpbnN1cmFibGVfZWFybmluZ3'
    'NfbWluGAkgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSFGluc3VyYWJsZUVhcm5pbmdz'
    'TWluEk4KFmluc3VyYWJsZV9lYXJuaW5nc19tYXgYCiABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS'
    '5Nb25leVIUaW5zdXJhYmxlRWFybmluZ3NNYXgSLgoTZW1wbG95ZWVfdGllcjFfcmF0ZRgLIAEo'
    'AVIRZW1wbG95ZWVUaWVyMVJhdGUSLgoTZW1wbG95ZWVfdGllcjJfcmF0ZRgMIAEoAVIRZW1wbG'
    '95ZWVUaWVyMlJhdGU=');

@$core.Deprecated('Use bonusRuleDescriptor instead')
const BonusRule$json = {
  '1': 'BonusRule',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'qualifying_percent_of_annual_basic',
      '3': 2,
      '4': 1,
      '5': 1,
      '10': 'qualifyingPercentOfAnnualBasic'
    },
    {'1': 'bonus_tax_rate', '3': 3, '4': 1, '5': 1, '10': 'bonusTaxRate'},
    {'1': 'excess_treatment', '3': 4, '4': 1, '5': 9, '10': 'excessTreatment'},
  ],
};

/// Descriptor for `BonusRule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bonusRuleDescriptor = $convert.base64Decode(
    'CglCb251c1J1bGUSDgoCaWQYASABKANSAmlkEkoKInF1YWxpZnlpbmdfcGVyY2VudF9vZl9hbm'
    '51YWxfYmFzaWMYAiABKAFSHnF1YWxpZnlpbmdQZXJjZW50T2ZBbm51YWxCYXNpYxIkCg5ib251'
    'c190YXhfcmF0ZRgDIAEoAVIMYm9udXNUYXhSYXRlEikKEGV4Y2Vzc190cmVhdG1lbnQYBCABKA'
    'lSD2V4Y2Vzc1RyZWF0bWVudA==');

@$core.Deprecated('Use overtimeRuleDescriptor instead')
const OvertimeRule$json = {
  '1': 'OvertimeRule',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'category', '3': 2, '4': 1, '5': 9, '10': 'category'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'multiplier', '3': 4, '4': 1, '5': 1, '10': 'multiplier'},
    {'1': 'tax_treatment', '3': 5, '4': 1, '5': 9, '10': 'taxTreatment'},
    {'1': 'special_tax_rate', '3': 6, '4': 1, '5': 1, '10': 'specialTaxRate'},
    {
      '1': 'income_threshold',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'incomeThreshold'
    },
  ],
};

/// Descriptor for `OvertimeRule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List overtimeRuleDescriptor = $convert.base64Decode(
    'CgxPdmVydGltZVJ1bGUSDgoCaWQYASABKANSAmlkEhoKCGNhdGVnb3J5GAIgASgJUghjYXRlZ2'
    '9yeRISCgRuYW1lGAMgASgJUgRuYW1lEh4KCm11bHRpcGxpZXIYBCABKAFSCm11bHRpcGxpZXIS'
    'IwoNdGF4X3RyZWF0bWVudBgFIAEoCVIMdGF4VHJlYXRtZW50EigKEHNwZWNpYWxfdGF4X3JhdG'
    'UYBiABKAFSDnNwZWNpYWxUYXhSYXRlEkMKEGluY29tZV90aHJlc2hvbGQYByABKAsyGC5wYXly'
    'b2xsLmNvbW1vbi52MS5Nb25leVIPaW5jb21lVGhyZXNob2xk');

@$core.Deprecated('Use casualWorkerRuleDescriptor instead')
const CasualWorkerRule$json = {
  '1': 'CasualWorkerRule',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'withholding_rate', '3': 3, '4': 1, '5': 1, '10': 'withholdingRate'},
    {
      '1': 'daily_threshold',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'dailyThreshold'
    },
    {'1': 'is_final_tax', '3': 5, '4': 1, '5': 8, '10': 'isFinalTax'},
  ],
};

/// Descriptor for `CasualWorkerRule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List casualWorkerRuleDescriptor = $convert.base64Decode(
    'ChBDYXN1YWxXb3JrZXJSdWxlEg4KAmlkGAEgASgDUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEi'
    'kKEHdpdGhob2xkaW5nX3JhdGUYAyABKAFSD3dpdGhob2xkaW5nUmF0ZRJBCg9kYWlseV90aHJl'
    'c2hvbGQYBCABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIOZGFpbHlUaHJlc2hvbGQSIA'
    'oMaXNfZmluYWxfdGF4GAUgASgIUgppc0ZpbmFsVGF4');

@$core.Deprecated('Use payeCalculationDescriptor instead')
const PayeCalculation$json = {
  '1': 'PayeCalculation',
  '2': [
    {
      '1': 'gross_income',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'grossIncome'
    },
    {
      '1': 'employee_pension',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeePension'
    },
    {
      '1': 'chargeable_income',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'chargeableIncome'
    },
    {
      '1': 'paye',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'paye'
    },
    {'1': 'effective_rate', '3': 5, '4': 1, '5': 1, '10': 'effectiveRate'},
    {
      '1': 'bands',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.payroll.statutory.v1.TaxBandResult',
      '10': 'bands'
    },
    {'1': 'rule_set_code', '3': 7, '4': 1, '5': 9, '10': 'ruleSetCode'},
  ],
};

/// Descriptor for `PayeCalculation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payeCalculationDescriptor = $convert.base64Decode(
    'Cg9QYXllQ2FsY3VsYXRpb24SOwoMZ3Jvc3NfaW5jb21lGAEgASgLMhgucGF5cm9sbC5jb21tb2'
    '4udjEuTW9uZXlSC2dyb3NzSW5jb21lEkMKEGVtcGxveWVlX3BlbnNpb24YAiABKAsyGC5wYXly'
    'b2xsLmNvbW1vbi52MS5Nb25leVIPZW1wbG95ZWVQZW5zaW9uEkUKEWNoYXJnZWFibGVfaW5jb2'
    '1lGAMgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSEGNoYXJnZWFibGVJbmNvbWUSLAoE'
    'cGF5ZRgEIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgRwYXllEiUKDmVmZmVjdGl2ZV'
    '9yYXRlGAUgASgBUg1lZmZlY3RpdmVSYXRlEjkKBWJhbmRzGAYgAygLMiMucGF5cm9sbC5zdGF0'
    'dXRvcnkudjEuVGF4QmFuZFJlc3VsdFIFYmFuZHMSIgoNcnVsZV9zZXRfY29kZRgHIAEoCVILcn'
    'VsZVNldENvZGU=');

@$core.Deprecated('Use taxBandResultDescriptor instead')
const TaxBandResult$json = {
  '1': 'TaxBandResult',
  '2': [
    {'1': 'sequence', '3': 1, '4': 1, '5': 5, '10': 'sequence'},
    {'1': 'rate', '3': 2, '4': 1, '5': 1, '10': 'rate'},
    {
      '1': 'taxable_amount',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxableAmount'
    },
    {
      '1': 'tax_amount',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'taxAmount'
    },
  ],
};

/// Descriptor for `TaxBandResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taxBandResultDescriptor = $convert.base64Decode(
    'Cg1UYXhCYW5kUmVzdWx0EhoKCHNlcXVlbmNlGAEgASgFUghzZXF1ZW5jZRISCgRyYXRlGAIgAS'
    'gBUgRyYXRlEj8KDnRheGFibGVfYW1vdW50GAMgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9u'
    'ZXlSDXRheGFibGVBbW91bnQSNwoKdGF4X2Ftb3VudBgEIAEoCzIYLnBheXJvbGwuY29tbW9uLn'
    'YxLk1vbmV5Ugl0YXhBbW91bnQ=');

@$core.Deprecated('Use pensionCalculationDescriptor instead')
const PensionCalculation$json = {
  '1': 'PensionCalculation',
  '2': [
    {
      '1': 'pensionable_base',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'pensionableBase'
    },
    {
      '1': 'employee_tier1',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeeTier1'
    },
    {
      '1': 'employee_tier2',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeeTier2'
    },
    {
      '1': 'employee_tier3',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeeTier3'
    },
    {
      '1': 'employee_total',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employeeTotal'
    },
    {
      '1': 'employer_tier1',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerTier1'
    },
    {
      '1': 'employer_tier2',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerTier2'
    },
    {
      '1': 'employer_total',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'employerTotal'
    },
  ],
};

/// Descriptor for `PensionCalculation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pensionCalculationDescriptor = $convert.base64Decode(
    'ChJQZW5zaW9uQ2FsY3VsYXRpb24SQwoQcGVuc2lvbmFibGVfYmFzZRgBIAEoCzIYLnBheXJvbG'
    'wuY29tbW9uLnYxLk1vbmV5Ug9wZW5zaW9uYWJsZUJhc2USPwoOZW1wbG95ZWVfdGllcjEYAiAB'
    'KAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVINZW1wbG95ZWVUaWVyMRI/Cg5lbXBsb3llZV'
    '90aWVyMhgDIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5Ug1lbXBsb3llZVRpZXIyEj8K'
    'DmVtcGxveWVlX3RpZXIzGAQgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSDWVtcGxveW'
    'VlVGllcjMSPwoOZW1wbG95ZWVfdG90YWwYBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25l'
    'eVINZW1wbG95ZWVUb3RhbBI/Cg5lbXBsb3llcl90aWVyMRgGIAEoCzIYLnBheXJvbGwuY29tbW'
    '9uLnYxLk1vbmV5Ug1lbXBsb3llclRpZXIxEj8KDmVtcGxveWVyX3RpZXIyGAcgASgLMhgucGF5'
    'cm9sbC5jb21tb24udjEuTW9uZXlSDWVtcGxveWVyVGllcjISPwoOZW1wbG95ZXJfdG90YWwYCC'
    'ABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVINZW1wbG95ZXJUb3RhbA==');
