// This is a generated file - do not edit.
//
// Generated from purchase_order.proto.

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

@$core.Deprecated('Use purchaseOrderStatusDescriptor instead')
const PurchaseOrderStatus$json = {
  '1': 'PurchaseOrderStatus',
  '2': [
    {'1': 'PURCHASE_ORDER_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PURCHASE_ORDER_STATUS_DRAFT', '2': 1},
    {'1': 'PURCHASE_ORDER_STATUS_ACTIVE', '2': 2},
    {'1': 'PURCHASE_ORDER_STATUS_CANCELLED', '2': 3},
    {'1': 'PURCHASE_ORDER_STATUS_VOID', '2': 4},
  ],
};

/// Descriptor for `PurchaseOrderStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List purchaseOrderStatusDescriptor = $convert.base64Decode(
    'ChNQdXJjaGFzZU9yZGVyU3RhdHVzEiUKIVBVUkNIQVNFX09SREVSX1NUQVRVU19VTlNQRUNJRk'
    'lFRBAAEh8KG1BVUkNIQVNFX09SREVSX1NUQVRVU19EUkFGVBABEiAKHFBVUkNIQVNFX09SREVS'
    'X1NUQVRVU19BQ1RJVkUQAhIjCh9QVVJDSEFTRV9PUkRFUl9TVEFUVVNfQ0FOQ0VMTEVEEAMSHg'
    'oaUFVSQ0hBU0VfT1JERVJfU1RBVFVTX1ZPSUQQBA==');

@$core.Deprecated('Use purchaseOrderPostingStatusDescriptor instead')
const PurchaseOrderPostingStatus$json = {
  '1': 'PurchaseOrderPostingStatus',
  '2': [
    {'1': 'PURCHASE_ORDER_POSTING_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PURCHASE_ORDER_POSTING_STATUS_NOT_POSTED', '2': 1},
    {'1': 'PURCHASE_ORDER_POSTING_STATUS_POSTED', '2': 2},
    {'1': 'PURCHASE_ORDER_POSTING_STATUS_REVERSED', '2': 3},
  ],
};

/// Descriptor for `PurchaseOrderPostingStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List purchaseOrderPostingStatusDescriptor = $convert.base64Decode(
    'ChpQdXJjaGFzZU9yZGVyUG9zdGluZ1N0YXR1cxItCilQVVJDSEFTRV9PUkRFUl9QT1NUSU5HX1'
    'NUQVRVU19VTlNQRUNJRklFRBAAEiwKKFBVUkNIQVNFX09SREVSX1BPU1RJTkdfU1RBVFVTX05P'
    'VF9QT1NURUQQARIoCiRQVVJDSEFTRV9PUkRFUl9QT1NUSU5HX1NUQVRVU19QT1NURUQQAhIqCi'
    'ZQVVJDSEFTRV9PUkRFUl9QT1NUSU5HX1NUQVRVU19SRVZFUlNFRBAD');

@$core.Deprecated('Use purchaseOrderValuePDescriptor instead')
const PurchaseOrderValueP$json = {
  '1': 'PurchaseOrderValueP',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'account_uuid', '3': 2, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 3, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 4, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 5, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `PurchaseOrderValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseOrderValuePDescriptor = $convert.base64Decode(
    'ChNQdXJjaGFzZU9yZGVyVmFsdWVQEhoKCHZhbHVlX2lkGAEgASgJUgh2YWx1ZV9pZBIiCgxhY2'
    'NvdW50X3V1aWQYAiABKAlSDGFjY291bnRfdXVpZBISCgRkZXNjGAMgASgJUgRkZXNjEhIKBHJh'
    'dGUYBCABKAFSBHJhdGUSFgoGYW1vdW50GAUgASgBUgZhbW91bnQ=');

@$core.Deprecated('Use purchaseOrderAnalysisPDescriptor instead')
const PurchaseOrderAnalysisP$json = {
  '1': 'PurchaseOrderAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `PurchaseOrderAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseOrderAnalysisPDescriptor = $convert.base64Decode(
    'ChZQdXJjaGFzZU9yZGVyQW5hbHlzaXNQEiYKDmRpbWVuc2lvbl91dWlkGAEgASgJUg5kaW1lbn'
    'Npb25fdXVpZBISCgR0ZXh0GAIgASgJUgR0ZXh0EhYKBm51bWJlchgDIAEoAVIGbnVtYmVyEhIK'
    'BGRhdGUYBCABKAlSBGRhdGUSFgoGb3B0aW9uGAUgASgJUgZvcHRpb24=');

@$core.Deprecated('Use purchaseOrderLineAnalysisPDescriptor instead')
const PurchaseOrderLineAnalysisP$json = {
  '1': 'PurchaseOrderLineAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `PurchaseOrderLineAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseOrderLineAnalysisPDescriptor =
    $convert.base64Decode(
        'ChpQdXJjaGFzZU9yZGVyTGluZUFuYWx5c2lzUBImCg5kaW1lbnNpb25fdXVpZBgBIAEoCVIOZG'
        'ltZW5zaW9uX3V1aWQSEgoEdGV4dBgCIAEoCVIEdGV4dBIWCgZudW1iZXIYAyABKAFSBm51bWJl'
        'chISCgRkYXRlGAQgASgJUgRkYXRlEhYKBm9wdGlvbhgFIAEoCVIGb3B0aW9u');

@$core.Deprecated('Use purchaseOrderLinePDescriptor instead')
const PurchaseOrderLineP$json = {
  '1': 'PurchaseOrderLineP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'desc', '3': 2, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'item_uuid', '3': 3, '4': 1, '5': 9, '10': 'item_uuid'},
    {'1': 'account_uuid', '3': 4, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'quantity', '3': 5, '4': 1, '5': 1, '10': 'quantity'},
    {'1': 'rate', '3': 6, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'discount', '3': 7, '4': 1, '5': 1, '10': 'discount'},
    {'1': 'gross', '3': 8, '4': 1, '5': 1, '10': 'gross'},
    {'1': 'levies', '3': 9, '4': 1, '5': 1, '10': 'levies'},
    {'1': 'amount', '3': 10, '4': 1, '5': 1, '10': 'amount'},
    {
      '1': 'values',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseOrderValueP',
      '10': 'values'
    },
    {
      '1': 'analysis',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseOrderLineAnalysisP',
      '10': 'analysis'
    },
    {'1': 'unit', '3': 13, '4': 1, '5': 9, '10': 'unit'},
    {'1': 'status', '3': 14, '4': 1, '5': 3, '10': 'status'},
    {'1': 'line_number', '3': 15, '4': 1, '5': 3, '10': 'line_number'},
    {'1': 'busid', '3': 16, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'storeid', '3': 17, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'createdby', '3': 18, '4': 1, '5': 9, '10': 'createdby'},
  ],
};

/// Descriptor for `PurchaseOrderLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseOrderLinePDescriptor = $convert.base64Decode(
    'ChJQdXJjaGFzZU9yZGVyTGluZVASDgoCaWQYASABKANSAmlkEhIKBGRlc2MYAiABKAlSBGRlc2'
    'MSHAoJaXRlbV91dWlkGAMgASgJUglpdGVtX3V1aWQSIgoMYWNjb3VudF91dWlkGAQgASgJUgxh'
    'Y2NvdW50X3V1aWQSGgoIcXVhbnRpdHkYBSABKAFSCHF1YW50aXR5EhIKBHJhdGUYBiABKAFSBH'
    'JhdGUSGgoIZGlzY291bnQYByABKAFSCGRpc2NvdW50EhQKBWdyb3NzGAggASgBUgVncm9zcxIW'
    'CgZsZXZpZXMYCSABKAFSBmxldmllcxIWCgZhbW91bnQYCiABKAFSBmFtb3VudBI1CgZ2YWx1ZX'
    'MYCyADKAsyHS5zdG9yZWFwcC5QdXJjaGFzZU9yZGVyVmFsdWVQUgZ2YWx1ZXMSQAoIYW5hbHlz'
    'aXMYDCADKAsyJC5zdG9yZWFwcC5QdXJjaGFzZU9yZGVyTGluZUFuYWx5c2lzUFIIYW5hbHlzaX'
    'MSEgoEdW5pdBgNIAEoCVIEdW5pdBIWCgZzdGF0dXMYDiABKANSBnN0YXR1cxIgCgtsaW5lX251'
    'bWJlchgPIAEoA1ILbGluZV9udW1iZXISFAoFYnVzaWQYECABKAlSBWJ1c2lkEhgKB3N0b3JlaW'
    'QYESABKAlSB3N0b3JlaWQSHAoJY3JlYXRlZGJ5GBIgASgJUgljcmVhdGVkYnk=');

@$core.Deprecated('Use purchaseOrderPDescriptor instead')
const PurchaseOrderP$json = {
  '1': 'PurchaseOrderP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'order_number', '3': 6, '4': 1, '5': 9, '10': 'order_number'},
    {'1': 'supplier_name', '3': 7, '4': 1, '5': 9, '10': 'supplier_name'},
    {'1': 'supplier_uuid', '3': 8, '4': 1, '5': 9, '10': 'supplier_uuid'},
    {'1': 'phone', '3': 9, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'account_uuid', '3': 10, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 11, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'type', '3': 12, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'lines',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseOrderLineP',
      '10': 'lines'
    },
    {
      '1': 'analysis',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseOrderAnalysisP',
      '10': 'analysis'
    },
    {'1': 'currency', '3': 15, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'amount', '3': 16, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'amount_paid', '3': 17, '4': 1, '5': 1, '10': 'amount_paid'},
    {'1': 'balance_due', '3': 18, '4': 1, '5': 1, '10': 'balanceDue'},
    {'1': 'reference', '3': 19, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'billing_address', '3': 20, '4': 1, '5': 9, '10': 'billingAddress'},
    {'1': 'createdby', '3': 21, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 22, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 23, '4': 1, '5': 5, '10': 'status'},
    {'1': 'source', '3': 24, '4': 1, '5': 9, '10': 'source'},
    {'1': 'due_date', '3': 25, '4': 1, '5': 9, '10': 'dueDate'},
    {'1': 'posting_status', '3': 26, '4': 1, '5': 9, '10': 'postingStatus'},
    {'1': 'created_at', '3': 27, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 28, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 29, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `PurchaseOrderP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseOrderPDescriptor = $convert.base64Decode(
    'Cg5QdXJjaGFzZU9yZGVyUBIOCgJpZBgBIAEoA1ICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZBISCg'
    'RkYXRlGAMgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgDUgZu'
    'dW1iZXISIgoMb3JkZXJfbnVtYmVyGAYgASgJUgxvcmRlcl9udW1iZXISJAoNc3VwcGxpZXJfbm'
    'FtZRgHIAEoCVINc3VwcGxpZXJfbmFtZRIkCg1zdXBwbGllcl91dWlkGAggASgJUg1zdXBwbGll'
    'cl91dWlkEhQKBXBob25lGAkgASgJUgVwaG9uZRIiCgxhY2NvdW50X3V1aWQYCiABKAlSDGFjY2'
    '91bnRfdXVpZBIYCgdzdG9yZWlkGAsgASgJUgdzdG9yZWlkEhIKBHR5cGUYDCABKAlSBHR5cGUS'
    'MgoFbGluZXMYDSADKAsyHC5zdG9yZWFwcC5QdXJjaGFzZU9yZGVyTGluZVBSBWxpbmVzEjwKCG'
    'FuYWx5c2lzGA4gAygLMiAuc3RvcmVhcHAuUHVyY2hhc2VPcmRlckFuYWx5c2lzUFIIYW5hbHlz'
    'aXMSGgoIY3VycmVuY3kYDyABKAlSCGN1cnJlbmN5EhYKBmFtb3VudBgQIAEoAVIGYW1vdW50Ei'
    'AKC2Ftb3VudF9wYWlkGBEgASgBUgthbW91bnRfcGFpZBIfCgtiYWxhbmNlX2R1ZRgSIAEoAVIK'
    'YmFsYW5jZUR1ZRIcCglyZWZlcmVuY2UYEyABKAlSCXJlZmVyZW5jZRInCg9iaWxsaW5nX2FkZH'
    'Jlc3MYFCABKAlSDmJpbGxpbmdBZGRyZXNzEhwKCWNyZWF0ZWRieRgVIAEoCVIJY3JlYXRlZGJ5'
    'EhQKBWJ1c2lkGBYgASgJUgVidXNpZBIWCgZzdGF0dXMYFyABKAVSBnN0YXR1cxIWCgZzb3VyY2'
    'UYGCABKAlSBnNvdXJjZRIZCghkdWVfZGF0ZRgZIAEoCVIHZHVlRGF0ZRIlCg5wb3N0aW5nX3N0'
    'YXR1cxgaIAEoCVINcG9zdGluZ1N0YXR1cxIdCgpjcmVhdGVkX2F0GBsgASgJUgljcmVhdGVkQX'
    'QSHQoKdXBkYXRlZF9hdBgcIAEoCVIJdXBkYXRlZEF0Eh0KCmRlbGV0ZWRfYXQYHSABKAlSCWRl'
    'bGV0ZWRBdA==');
