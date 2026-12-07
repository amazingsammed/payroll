// This is a generated file - do not edit.
//
// Generated from inventory_receipt.proto.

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

@$core.Deprecated('Use inventoryReceiptValuePDescriptor instead')
const InventoryReceiptValueP$json = {
  '1': 'InventoryReceiptValueP',
  '2': [
    {'1': 'line', '3': 1, '4': 1, '5': 9, '10': 'line'},
    {'1': 'value_id', '3': 2, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'accountUuid', '3': 3, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 5, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 6, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `InventoryReceiptValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryReceiptValuePDescriptor = $convert.base64Decode(
    'ChZJbnZlbnRvcnlSZWNlaXB0VmFsdWVQEhIKBGxpbmUYASABKAlSBGxpbmUSGgoIdmFsdWVfaW'
    'QYAiABKAlSCHZhbHVlX2lkEiEKC2FjY291bnRVdWlkGAMgASgJUgxhY2NvdW50X3V1aWQSEgoE'
    'ZGVzYxgEIAEoCVIEZGVzYxISCgRyYXRlGAUgASgBUgRyYXRlEhYKBmFtb3VudBgGIAEoAVIGYW'
    '1vdW50');

@$core.Deprecated('Use inventoryReceiptLinePDescriptor instead')
const InventoryReceiptLineP$json = {
  '1': 'InventoryReceiptLineP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'desc', '3': 2, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'item_code', '3': 3, '4': 1, '5': 9, '10': 'item_code'},
    {'1': 'quantity', '3': 4, '4': 1, '5': 3, '10': 'quantity'},
    {'1': 'rate', '3': 5, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'discount', '3': 6, '4': 1, '5': 1, '10': 'discount'},
    {'1': 'levies', '3': 7, '4': 1, '5': 1, '10': 'levies'},
    {'1': 'gross', '3': 8, '4': 1, '5': 1, '10': 'gross'},
    {'1': 'amount', '3': 9, '4': 1, '5': 1, '10': 'amount'},
    {
      '1': 'values',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryReceiptValueP',
      '10': 'values'
    },
    {'1': 'unit', '3': 11, '4': 1, '5': 9, '10': 'unit'},
  ],
};

/// Descriptor for `InventoryReceiptLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryReceiptLinePDescriptor = $convert.base64Decode(
    'ChVJbnZlbnRvcnlSZWNlaXB0TGluZVASDgoCaWQYASABKANSAmlkEhIKBGRlc2MYAiABKAlSBG'
    'Rlc2MSHAoJaXRlbV9jb2RlGAMgASgJUglpdGVtX2NvZGUSGgoIcXVhbnRpdHkYBCABKANSCHF1'
    'YW50aXR5EhIKBHJhdGUYBSABKAFSBHJhdGUSGgoIZGlzY291bnQYBiABKAFSCGRpc2NvdW50Eh'
    'YKBmxldmllcxgHIAEoAVIGbGV2aWVzEhQKBWdyb3NzGAggASgBUgVncm9zcxIWCgZhbW91bnQY'
    'CSABKAFSBmFtb3VudBI4CgZ2YWx1ZXMYCiADKAsyIC5zdG9yZWFwcC5JbnZlbnRvcnlSZWNlaX'
    'B0VmFsdWVQUgZ2YWx1ZXMSEgoEdW5pdBgLIAEoCVIEdW5pdA==');

@$core.Deprecated('Use inventoryReceiptPDescriptor instead')
const InventoryReceiptP$json = {
  '1': 'InventoryReceiptP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'type', '3': 6, '4': 1, '5': 9, '10': 'type'},
    {'1': 'received_from', '3': 7, '4': 1, '5': 9, '10': 'received_from'},
    {'1': 'account_uuid', '3': 8, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {
      '1': 'lines',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryReceiptLineP',
      '10': 'lines'
    },
    {'1': 'amount', '3': 11, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'reference', '3': 12, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'billing_address', '3': 13, '4': 1, '5': 9, '10': 'billingAddress'},
    {'1': 'createdby', '3': 14, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 15, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 16, '4': 1, '5': 5, '10': 'status'},
    {'1': 'source', '3': 18, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `InventoryReceiptP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryReceiptPDescriptor = $convert.base64Decode(
    'ChFJbnZlbnRvcnlSZWNlaXB0UBIOCgJpZBgBIAEoA1ICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZB'
    'ISCgRkYXRlGAMgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgD'
    'UgZudW1iZXISEgoEdHlwZRgGIAEoCVIEdHlwZRIkCg1yZWNlaXZlZF9mcm9tGAcgASgJUg1yZW'
    'NlaXZlZF9mcm9tEiIKDGFjY291bnRfdXVpZBgIIAEoCVIMYWNjb3VudF91dWlkEhgKB3N0b3Jl'
    'aWQYCSABKAlSB3N0b3JlaWQSNQoFbGluZXMYCiADKAsyHy5zdG9yZWFwcC5JbnZlbnRvcnlSZW'
    'NlaXB0TGluZVBSBWxpbmVzEhYKBmFtb3VudBgLIAEoAVIGYW1vdW50EhwKCXJlZmVyZW5jZRgM'
    'IAEoCVIJcmVmZXJlbmNlEicKD2JpbGxpbmdfYWRkcmVzcxgNIAEoCVIOYmlsbGluZ0FkZHJlc3'
    'MSHAoJY3JlYXRlZGJ5GA4gASgJUgljcmVhdGVkYnkSFAoFYnVzaWQYDyABKAlSBWJ1c2lkEhYK'
    'BnN0YXR1cxgQIAEoBVIGc3RhdHVzEhYKBnNvdXJjZRgSIAEoCVIGc291cmNl');
