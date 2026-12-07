// This is a generated file - do not edit.
//
// Generated from organization/v1/organization.proto.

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

@$core.Deprecated('Use organizationDescriptor instead')
const Organization$json = {
  '1': 'Organization',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'slug', '3': 4, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'country_code', '3': 5, '4': 1, '5': 9, '10': 'countryCode'},
    {'1': 'base_currency', '3': 6, '4': 1, '5': 9, '10': 'baseCurrency'},
    {'1': 'timezone', '3': 7, '4': 1, '5': 9, '10': 'timezone'},
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'settings',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.Organization.SettingsEntry',
      '10': 'settings'
    },
    {
      '1': 'audit',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.AuditInfo',
      '10': 'audit'
    },
  ],
  '3': [Organization_SettingsEntry$json],
};

@$core.Deprecated('Use organizationDescriptor instead')
const Organization_SettingsEntry$json = {
  '1': 'SettingsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Organization`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List organizationDescriptor = $convert.base64Decode(
    'CgxPcmdhbml6YXRpb24SDgoCaWQYASABKANSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSEgoEY2'
    '9kZRgDIAEoCVIEY29kZRISCgRzbHVnGAQgASgJUgRzbHVnEiEKDGNvdW50cnlfY29kZRgFIAEo'
    'CVILY291bnRyeUNvZGUSIwoNYmFzZV9jdXJyZW5jeRgGIAEoCVIMYmFzZUN1cnJlbmN5EhoKCH'
    'RpbWV6b25lGAcgASgJUgh0aW1lem9uZRIWCgZzdGF0dXMYCCABKAlSBnN0YXR1cxJPCghzZXR0'
    'aW5ncxgJIAMoCzIzLnBheXJvbGwub3JnYW5pemF0aW9uLnYxLk9yZ2FuaXphdGlvbi5TZXR0aW'
    '5nc0VudHJ5UghzZXR0aW5ncxIyCgVhdWRpdBgKIAEoCzIcLnBheXJvbGwuY29tbW9uLnYxLkF1'
    'ZGl0SW5mb1IFYXVkaXQaOwoNU2V0dGluZ3NFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YW'
    'x1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use legalEntityDescriptor instead')
const LegalEntity$json = {
  '1': 'LegalEntity',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
    {'1': 'tin', '3': 5, '4': 1, '5': 9, '10': 'tin'},
    {
      '1': 'ssnit_employer_number',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'ssnitEmployerNumber'
    },
    {'1': 'currency', '3': 7, '4': 1, '5': 9, '10': 'currency'},
    {
      '1': 'fiscal_year_start_month',
      '3': 8,
      '4': 1,
      '5': 5,
      '10': 'fiscalYearStartMonth'
    },
    {'1': 'status', '3': 9, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `LegalEntity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List legalEntityDescriptor = $convert.base64Decode(
    'CgtMZWdhbEVudGl0eRIOCgJpZBgBIAEoA1ICaWQSJwoPb3JnYW5pemF0aW9uX2lkGAIgASgDUg'
    '5vcmdhbml6YXRpb25JZBISCgRuYW1lGAMgASgJUgRuYW1lEhIKBGNvZGUYBCABKAlSBGNvZGUS'
    'EAoDdGluGAUgASgJUgN0aW4SMgoVc3NuaXRfZW1wbG95ZXJfbnVtYmVyGAYgASgJUhNzc25pdE'
    'VtcGxveWVyTnVtYmVyEhoKCGN1cnJlbmN5GAcgASgJUghjdXJyZW5jeRI1ChdmaXNjYWxfeWVh'
    'cl9zdGFydF9tb250aBgIIAEoBVIUZmlzY2FsWWVhclN0YXJ0TW9udGgSFgoGc3RhdHVzGAkgAS'
    'gJUgZzdGF0dXM=');

@$core.Deprecated('Use branchDescriptor instead')
const Branch$json = {
  '1': 'Branch',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'legal_entity_id', '3': 3, '4': 1, '5': 3, '10': 'legalEntityId'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 5, '4': 1, '5': 9, '10': 'code'},
    {'1': 'city', '3': 6, '4': 1, '5': 9, '10': 'city'},
    {'1': 'region', '3': 7, '4': 1, '5': 9, '10': 'region'},
    {'1': 'is_head_office', '3': 8, '4': 1, '5': 8, '10': 'isHeadOffice'},
    {'1': 'status', '3': 9, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `Branch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List branchDescriptor = $convert.base64Decode(
    'CgZCcmFuY2gSDgoCaWQYASABKANSAmlkEicKD29yZ2FuaXphdGlvbl9pZBgCIAEoA1IOb3JnYW'
    '5pemF0aW9uSWQSJgoPbGVnYWxfZW50aXR5X2lkGAMgASgDUg1sZWdhbEVudGl0eUlkEhIKBG5h'
    'bWUYBCABKAlSBG5hbWUSEgoEY29kZRgFIAEoCVIEY29kZRISCgRjaXR5GAYgASgJUgRjaXR5Eh'
    'YKBnJlZ2lvbhgHIAEoCVIGcmVnaW9uEiQKDmlzX2hlYWRfb2ZmaWNlGAggASgIUgxpc0hlYWRP'
    'ZmZpY2USFgoGc3RhdHVzGAkgASgJUgZzdGF0dXM=');

@$core.Deprecated('Use departmentDescriptor instead')
const Department$json = {
  '1': 'Department',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'branch_id', '3': 3, '4': 1, '5': 3, '10': 'branchId'},
    {'1': 'parent_id', '3': 4, '4': 1, '5': 3, '10': 'parentId'},
    {'1': 'name', '3': 5, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 6, '4': 1, '5': 9, '10': 'code'},
    {
      '1': 'manager_employee_id',
      '3': 7,
      '4': 1,
      '5': 3,
      '10': 'managerEmployeeId'
    },
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `Department`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List departmentDescriptor = $convert.base64Decode(
    'CgpEZXBhcnRtZW50Eg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKANSDm'
    '9yZ2FuaXphdGlvbklkEhsKCWJyYW5jaF9pZBgDIAEoA1IIYnJhbmNoSWQSGwoJcGFyZW50X2lk'
    'GAQgASgDUghwYXJlbnRJZBISCgRuYW1lGAUgASgJUgRuYW1lEhIKBGNvZGUYBiABKAlSBGNvZG'
    'USLgoTbWFuYWdlcl9lbXBsb3llZV9pZBgHIAEoA1IRbWFuYWdlckVtcGxveWVlSWQSFgoGc3Rh'
    'dHVzGAggASgJUgZzdGF0dXM=');

@$core.Deprecated('Use costCentreDescriptor instead')
const CostCentre$json = {
  '1': 'CostCentre',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'branch_id', '3': 3, '4': 1, '5': 3, '10': 'branchId'},
    {'1': 'department_id', '3': 4, '4': 1, '5': 3, '10': 'departmentId'},
    {'1': 'name', '3': 5, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 6, '4': 1, '5': 9, '10': 'code'},
    {'1': 'is_active', '3': 7, '4': 1, '5': 8, '10': 'isActive'},
  ],
};

/// Descriptor for `CostCentre`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List costCentreDescriptor = $convert.base64Decode(
    'CgpDb3N0Q2VudHJlEg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKANSDm'
    '9yZ2FuaXphdGlvbklkEhsKCWJyYW5jaF9pZBgDIAEoA1IIYnJhbmNoSWQSIwoNZGVwYXJ0bWVu'
    'dF9pZBgEIAEoA1IMZGVwYXJ0bWVudElkEhIKBG5hbWUYBSABKAlSBG5hbWUSEgoEY29kZRgGIA'
    'EoCVIEY29kZRIbCglpc19hY3RpdmUYByABKAhSCGlzQWN0aXZl');

@$core.Deprecated('Use projectDescriptor instead')
const Project$json = {
  '1': 'Project',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
    {'1': 'start_date', '3': 5, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 6, '4': 1, '5': 9, '10': 'endDate'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `Project`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List projectDescriptor = $convert.base64Decode(
    'CgdQcm9qZWN0Eg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAiABKANSDm9yZ2'
    'FuaXphdGlvbklkEhIKBG5hbWUYAyABKAlSBG5hbWUSEgoEY29kZRgEIAEoCVIEY29kZRIdCgpz'
    'dGFydF9kYXRlGAUgASgJUglzdGFydERhdGUSGQoIZW5kX2RhdGUYBiABKAlSB2VuZERhdGUSFg'
    'oGc3RhdHVzGAcgASgJUgZzdGF0dXM=');

@$core.Deprecated('Use businessUnitDescriptor instead')
const BusinessUnit$json = {
  '1': 'BusinessUnit',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
  ],
};

/// Descriptor for `BusinessUnit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List businessUnitDescriptor = $convert.base64Decode(
    'CgxCdXNpbmVzc1VuaXQSDgoCaWQYASABKANSAmlkEicKD29yZ2FuaXphdGlvbl9pZBgCIAEoA1'
    'IOb3JnYW5pemF0aW9uSWQSEgoEbmFtZRgDIAEoCVIEbmFtZRISCgRjb2RlGAQgASgJUgRjb2Rl');

@$core.Deprecated('Use payrollGroupDescriptor instead')
const PayrollGroup$json = {
  '1': 'PayrollGroup',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'legal_entity_id', '3': 3, '4': 1, '5': 3, '10': 'legalEntityId'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 5, '4': 1, '5': 9, '10': 'code'},
    {'1': 'frequency', '3': 6, '4': 1, '5': 9, '10': 'frequency'},
    {'1': 'currency', '3': 7, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'payment_day', '3': 8, '4': 1, '5': 5, '10': 'paymentDay'},
    {'1': 'status', '3': 9, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `PayrollGroup`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List payrollGroupDescriptor = $convert.base64Decode(
    'CgxQYXlyb2xsR3JvdXASDgoCaWQYASABKANSAmlkEicKD29yZ2FuaXphdGlvbl9pZBgCIAEoA1'
    'IOb3JnYW5pemF0aW9uSWQSJgoPbGVnYWxfZW50aXR5X2lkGAMgASgDUg1sZWdhbEVudGl0eUlk'
    'EhIKBG5hbWUYBCABKAlSBG5hbWUSEgoEY29kZRgFIAEoCVIEY29kZRIcCglmcmVxdWVuY3kYBi'
    'ABKAlSCWZyZXF1ZW5jeRIaCghjdXJyZW5jeRgHIAEoCVIIY3VycmVuY3kSHwoLcGF5bWVudF9k'
    'YXkYCCABKAVSCnBheW1lbnREYXkSFgoGc3RhdHVzGAkgASgJUgZzdGF0dXM=');

@$core.Deprecated('Use accountingPeriodDescriptor instead')
const AccountingPeriod$json = {
  '1': 'AccountingPeriod',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
    {'1': 'start_date', '3': 5, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 6, '4': 1, '5': 9, '10': 'endDate'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {'1': 'is_locked', '3': 8, '4': 1, '5': 8, '10': 'isLocked'},
  ],
};

/// Descriptor for `AccountingPeriod`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List accountingPeriodDescriptor = $convert.base64Decode(
    'ChBBY2NvdW50aW5nUGVyaW9kEg4KAmlkGAEgASgDUgJpZBInCg9vcmdhbml6YXRpb25faWQYAi'
    'ABKANSDm9yZ2FuaXphdGlvbklkEhIKBG5hbWUYAyABKAlSBG5hbWUSEgoEY29kZRgEIAEoCVIE'
    'Y29kZRIdCgpzdGFydF9kYXRlGAUgASgJUglzdGFydERhdGUSGQoIZW5kX2RhdGUYBiABKAlSB2'
    'VuZERhdGUSFgoGc3RhdHVzGAcgASgJUgZzdGF0dXMSGwoJaXNfbG9ja2VkGAggASgIUghpc0xv'
    'Y2tlZA==');

@$core.Deprecated('Use organizationStructureDescriptor instead')
const OrganizationStructure$json = {
  '1': 'OrganizationStructure',
  '2': [
    {
      '1': 'organization',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.payroll.organization.v1.Organization',
      '10': 'organization'
    },
    {
      '1': 'legal_entities',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.LegalEntity',
      '10': 'legalEntities'
    },
    {
      '1': 'branches',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.Branch',
      '10': 'branches'
    },
    {
      '1': 'departments',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.Department',
      '10': 'departments'
    },
    {
      '1': 'cost_centres',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.CostCentre',
      '10': 'costCentres'
    },
    {
      '1': 'projects',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.Project',
      '10': 'projects'
    },
    {
      '1': 'business_units',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.BusinessUnit',
      '10': 'businessUnits'
    },
    {
      '1': 'payroll_groups',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.PayrollGroup',
      '10': 'payrollGroups'
    },
    {
      '1': 'accounting_periods',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.organization.v1.AccountingPeriod',
      '10': 'accountingPeriods'
    },
  ],
};

/// Descriptor for `OrganizationStructure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List organizationStructureDescriptor = $convert.base64Decode(
    'ChVPcmdhbml6YXRpb25TdHJ1Y3R1cmUSSQoMb3JnYW5pemF0aW9uGAEgASgLMiUucGF5cm9sbC'
    '5vcmdhbml6YXRpb24udjEuT3JnYW5pemF0aW9uUgxvcmdhbml6YXRpb24SSwoObGVnYWxfZW50'
    'aXRpZXMYAiADKAsyJC5wYXlyb2xsLm9yZ2FuaXphdGlvbi52MS5MZWdhbEVudGl0eVINbGVnYW'
    'xFbnRpdGllcxI7CghicmFuY2hlcxgDIAMoCzIfLnBheXJvbGwub3JnYW5pemF0aW9uLnYxLkJy'
    'YW5jaFIIYnJhbmNoZXMSRQoLZGVwYXJ0bWVudHMYBCADKAsyIy5wYXlyb2xsLm9yZ2FuaXphdG'
    'lvbi52MS5EZXBhcnRtZW50UgtkZXBhcnRtZW50cxJGCgxjb3N0X2NlbnRyZXMYBSADKAsyIy5w'
    'YXlyb2xsLm9yZ2FuaXphdGlvbi52MS5Db3N0Q2VudHJlUgtjb3N0Q2VudHJlcxI8Cghwcm9qZW'
    'N0cxgGIAMoCzIgLnBheXJvbGwub3JnYW5pemF0aW9uLnYxLlByb2plY3RSCHByb2plY3RzEkwK'
    'DmJ1c2luZXNzX3VuaXRzGAcgAygLMiUucGF5cm9sbC5vcmdhbml6YXRpb24udjEuQnVzaW5lc3'
    'NVbml0Ug1idXNpbmVzc1VuaXRzEkwKDnBheXJvbGxfZ3JvdXBzGAggAygLMiUucGF5cm9sbC5v'
    'cmdhbml6YXRpb24udjEuUGF5cm9sbEdyb3VwUg1wYXlyb2xsR3JvdXBzElgKEmFjY291bnRpbm'
    'dfcGVyaW9kcxgJIAMoCzIpLnBheXJvbGwub3JnYW5pemF0aW9uLnYxLkFjY291bnRpbmdQZXJp'
    'b2RSEWFjY291bnRpbmdQZXJpb2Rz');
