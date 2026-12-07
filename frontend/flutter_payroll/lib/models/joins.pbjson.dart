// This is a generated file - do not edit.
//
// Generated from joins.proto.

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

@$core.Deprecated('Use loginOutputDescriptor instead')
const LoginOutput$json = {
  '1': 'LoginOutput',
  '2': [
    {
      '1': 'user',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.storeapp.UserP',
      '10': 'user'
    },
    {
      '1': 'business',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.storeapp.BusinessP',
      '10': 'business'
    },
    {'1': 'token', '3': 3, '4': 1, '5': 9, '10': 'token'},
  ],
};

/// Descriptor for `LoginOutput`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginOutputDescriptor = $convert.base64Decode(
    'CgtMb2dpbk91dHB1dBIjCgR1c2VyGAEgASgLMg8uc3RvcmVhcHAuVXNlclBSBHVzZXISLwoIYn'
    'VzaW5lc3MYAiABKAsyEy5zdG9yZWFwcC5CdXNpbmVzc1BSCGJ1c2luZXNzEhQKBXRva2VuGAMg'
    'ASgJUgV0b2tlbg==');

@$core.Deprecated('Use userStorePDescriptor instead')
const UserStoreP$json = {
  '1': 'UserStoreP',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'storeid', '3': 2, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'role', '3': 3, '4': 1, '5': 9, '10': 'role'},
    {'1': 'status', '3': 4, '4': 1, '5': 5, '10': 'status'},
  ],
};

/// Descriptor for `UserStoreP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userStorePDescriptor = $convert.base64Decode(
    'CgpVc2VyU3RvcmVQEhYKBnVzZXJpZBgBIAEoCVIGdXNlcmlkEhgKB3N0b3JlaWQYAiABKAlSB3'
    'N0b3JlaWQSEgoEcm9sZRgDIAEoCVIEcm9sZRIWCgZzdGF0dXMYBCABKAVSBnN0YXR1cw==');

@$core.Deprecated('Use userBusinessPDescriptor instead')
const UserBusinessP$json = {
  '1': 'UserBusinessP',
  '2': [
    {'1': 'userid', '3': 1, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'busid', '3': 2, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 3, '4': 1, '5': 5, '10': 'status'},
  ],
};

/// Descriptor for `UserBusinessP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userBusinessPDescriptor = $convert.base64Decode(
    'Cg1Vc2VyQnVzaW5lc3NQEhYKBnVzZXJpZBgBIAEoCVIGdXNlcmlkEhQKBWJ1c2lkGAIgASgJUg'
    'VidXNpZBIWCgZzdGF0dXMYAyABKAVSBnN0YXR1cw==');

@$core.Deprecated('Use businessStarterPDescriptor instead')
const BusinessStarterP$json = {
  '1': 'BusinessStarterP',
  '2': [
    {
      '1': 'stores',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.storeapp.StoreP',
      '10': 'stores'
    },
    {
      '1': 'users',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.storeapp.UserP',
      '10': 'users'
    },
    {
      '1': 'userstores',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.storeapp.StoreP',
      '10': 'userstores'
    },
  ],
};

/// Descriptor for `BusinessStarterP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List businessStarterPDescriptor = $convert.base64Decode(
    'ChBCdXNpbmVzc1N0YXJ0ZXJQEigKBnN0b3JlcxgBIAMoCzIQLnN0b3JlYXBwLlN0b3JlUFIGc3'
    'RvcmVzEiUKBXVzZXJzGAIgAygLMg8uc3RvcmVhcHAuVXNlclBSBXVzZXJzEjAKCnVzZXJzdG9y'
    'ZXMYAyADKAsyEC5zdG9yZWFwcC5TdG9yZVBSCnVzZXJzdG9yZXM=');

@$core.Deprecated('Use userResponseDescriptor instead')
const UserResponse$json = {
  '1': 'UserResponse',
  '2': [
    {
      '1': 'users',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.storeapp.UserP',
      '10': 'users'
    },
  ],
};

/// Descriptor for `UserResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userResponseDescriptor = $convert.base64Decode(
    'CgxVc2VyUmVzcG9uc2USJQoFdXNlcnMYASADKAsyDy5zdG9yZWFwcC5Vc2VyUFIFdXNlcnM=');

@$core.Deprecated('Use storeInfoPDescriptor instead')
const StoreInfoP$json = {
  '1': 'StoreInfoP',
  '2': [
    {
      '1': 'categories',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryItemCategory',
      '10': 'categories'
    },
    {
      '1': 'groups',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryItemGroup',
      '10': 'groups'
    },
    {
      '1': 'units',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.storeapp.UnitOfMeasure',
      '10': 'units'
    },
    {
      '1': 'chart_of_accounts',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.storeapp.ChartOfAccountP',
      '10': 'chartOfAccounts'
    },
    {
      '1': 'account_groups',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.storeapp.AccountGroupP',
      '10': 'accountGroups'
    },
    {
      '1': 'items',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryItem',
      '10': 'items'
    },
    {
      '1': 'customer',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.storeapp.CustomerP',
      '10': 'customer'
    },
    {
      '1': 'supplier',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SupplierP',
      '10': 'supplier'
    },
    {
      '1': 'value_labels',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.storeapp.ValueLabelsP',
      '10': 'valueLabels'
    },
  ],
};

/// Descriptor for `StoreInfoP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List storeInfoPDescriptor = $convert.base64Decode(
    'CgpTdG9yZUluZm9QEj8KCmNhdGVnb3JpZXMYASADKAsyHy5zdG9yZWFwcC5JbnZlbnRvcnlJdG'
    'VtQ2F0ZWdvcnlSCmNhdGVnb3JpZXMSNAoGZ3JvdXBzGAIgAygLMhwuc3RvcmVhcHAuSW52ZW50'
    'b3J5SXRlbUdyb3VwUgZncm91cHMSLQoFdW5pdHMYAyADKAsyFy5zdG9yZWFwcC5Vbml0T2ZNZW'
    'FzdXJlUgV1bml0cxJFChFjaGFydF9vZl9hY2NvdW50cxgGIAMoCzIZLnN0b3JlYXBwLkNoYXJ0'
    'T2ZBY2NvdW50UFIPY2hhcnRPZkFjY291bnRzEj4KDmFjY291bnRfZ3JvdXBzGAcgAygLMhcuc3'
    'RvcmVhcHAuQWNjb3VudEdyb3VwUFINYWNjb3VudEdyb3VwcxItCgVpdGVtcxgIIAMoCzIXLnN0'
    'b3JlYXBwLkludmVudG9yeUl0ZW1SBWl0ZW1zEi8KCGN1c3RvbWVyGAkgAygLMhMuc3RvcmVhcH'
    'AuQ3VzdG9tZXJQUghjdXN0b21lchIvCghzdXBwbGllchgKIAMoCzITLnN0b3JlYXBwLlN1cHBs'
    'aWVyUFIIc3VwcGxpZXISOQoMdmFsdWVfbGFiZWxzGAsgAygLMhYuc3RvcmVhcHAuVmFsdWVMYW'
    'JlbHNQUgt2YWx1ZUxhYmVscw==');
