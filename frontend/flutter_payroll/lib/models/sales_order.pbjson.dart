// This is a generated file - do not edit.
//
// Generated from sales_order.proto.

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

@$core.Deprecated('Use salesOrderStatusDescriptor instead')
const SalesOrderStatus$json = {
  '1': 'SalesOrderStatus',
  '2': [
    {'1': 'SALES_ORDER_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'SALES_ORDER_STATUS_DRAFT', '2': 1},
    {'1': 'SALES_ORDER_STATUS_ACTIVE', '2': 2},
    {'1': 'SALES_ORDER_STATUS_CANCELLED', '2': 3},
    {'1': 'SALES_ORDER_STATUS_VOID', '2': 4},
  ],
};

/// Descriptor for `SalesOrderStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List salesOrderStatusDescriptor = $convert.base64Decode(
    'ChBTYWxlc09yZGVyU3RhdHVzEiIKHlNBTEVTX09SREVSX1NUQVRVU19VTlNQRUNJRklFRBAAEh'
    'wKGFNBTEVTX09SREVSX1NUQVRVU19EUkFGVBABEh0KGVNBTEVTX09SREVSX1NUQVRVU19BQ1RJ'
    'VkUQAhIgChxTQUxFU19PUkRFUl9TVEFUVVNfQ0FOQ0VMTEVEEAMSGwoXU0FMRVNfT1JERVJfU1'
    'RBVFVTX1ZPSUQQBA==');

@$core.Deprecated('Use salesOrderPostingStatusDescriptor instead')
const SalesOrderPostingStatus$json = {
  '1': 'SalesOrderPostingStatus',
  '2': [
    {'1': 'SALES_ORDER_POSTING_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'SALES_ORDER_POSTING_STATUS_NOT_POSTED', '2': 1},
    {'1': 'SALES_ORDER_POSTING_STATUS_POSTED', '2': 2},
    {'1': 'SALES_ORDER_POSTING_STATUS_REVERSED', '2': 3},
  ],
};

/// Descriptor for `SalesOrderPostingStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List salesOrderPostingStatusDescriptor = $convert.base64Decode(
    'ChdTYWxlc09yZGVyUG9zdGluZ1N0YXR1cxIqCiZTQUxFU19PUkRFUl9QT1NUSU5HX1NUQVRVU1'
    '9VTlNQRUNJRklFRBAAEikKJVNBTEVTX09SREVSX1BPU1RJTkdfU1RBVFVTX05PVF9QT1NURUQQ'
    'ARIlCiFTQUxFU19PUkRFUl9QT1NUSU5HX1NUQVRVU19QT1NURUQQAhInCiNTQUxFU19PUkRFUl'
    '9QT1NUSU5HX1NUQVRVU19SRVZFUlNFRBAD');

@$core.Deprecated('Use salesOrderValuePDescriptor instead')
const SalesOrderValueP$json = {
  '1': 'SalesOrderValueP',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'account_uuid', '3': 2, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 3, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 4, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 5, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `SalesOrderValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesOrderValuePDescriptor = $convert.base64Decode(
    'ChBTYWxlc09yZGVyVmFsdWVQEhoKCHZhbHVlX2lkGAEgASgJUgh2YWx1ZV9pZBIiCgxhY2NvdW'
    '50X3V1aWQYAiABKAlSDGFjY291bnRfdXVpZBISCgRkZXNjGAMgASgJUgRkZXNjEhIKBHJhdGUY'
    'BCABKAFSBHJhdGUSFgoGYW1vdW50GAUgASgBUgZhbW91bnQ=');

@$core.Deprecated('Use salesOrderAnalysisPDescriptor instead')
const SalesOrderAnalysisP$json = {
  '1': 'SalesOrderAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `SalesOrderAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesOrderAnalysisPDescriptor = $convert.base64Decode(
    'ChNTYWxlc09yZGVyQW5hbHlzaXNQEiYKDmRpbWVuc2lvbl91dWlkGAEgASgJUg5kaW1lbnNpb2'
    '5fdXVpZBISCgR0ZXh0GAIgASgJUgR0ZXh0EhYKBm51bWJlchgDIAEoAVIGbnVtYmVyEhIKBGRh'
    'dGUYBCABKAlSBGRhdGUSFgoGb3B0aW9uGAUgASgJUgZvcHRpb24=');

@$core.Deprecated('Use salesOrderLineAnalysisPDescriptor instead')
const SalesOrderLineAnalysisP$json = {
  '1': 'SalesOrderLineAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `SalesOrderLineAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesOrderLineAnalysisPDescriptor = $convert.base64Decode(
    'ChdTYWxlc09yZGVyTGluZUFuYWx5c2lzUBImCg5kaW1lbnNpb25fdXVpZBgBIAEoCVIOZGltZW'
    '5zaW9uX3V1aWQSEgoEdGV4dBgCIAEoCVIEdGV4dBIWCgZudW1iZXIYAyABKAFSBm51bWJlchIS'
    'CgRkYXRlGAQgASgJUgRkYXRlEhYKBm9wdGlvbhgFIAEoCVIGb3B0aW9u');

@$core.Deprecated('Use salesOrderLinePDescriptor instead')
const SalesOrderLineP$json = {
  '1': 'SalesOrderLineP',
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
      '6': '.storeapp.SalesOrderValueP',
      '10': 'values'
    },
    {
      '1': 'analysis',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SalesOrderLineAnalysisP',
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

/// Descriptor for `SalesOrderLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesOrderLinePDescriptor = $convert.base64Decode(
    'Cg9TYWxlc09yZGVyTGluZVASDgoCaWQYASABKANSAmlkEhIKBGRlc2MYAiABKAlSBGRlc2MSHA'
    'oJaXRlbV91dWlkGAMgASgJUglpdGVtX3V1aWQSIgoMYWNjb3VudF91dWlkGAQgASgJUgxhY2Nv'
    'dW50X3V1aWQSGgoIcXVhbnRpdHkYBSABKAFSCHF1YW50aXR5EhIKBHJhdGUYBiABKAFSBHJhdG'
    'USGgoIZGlzY291bnQYByABKAFSCGRpc2NvdW50EhQKBWdyb3NzGAggASgBUgVncm9zcxIWCgZs'
    'ZXZpZXMYCSABKAFSBmxldmllcxIWCgZhbW91bnQYCiABKAFSBmFtb3VudBIyCgZ2YWx1ZXMYCy'
    'ADKAsyGi5zdG9yZWFwcC5TYWxlc09yZGVyVmFsdWVQUgZ2YWx1ZXMSPQoIYW5hbHlzaXMYDCAD'
    'KAsyIS5zdG9yZWFwcC5TYWxlc09yZGVyTGluZUFuYWx5c2lzUFIIYW5hbHlzaXMSEgoEdW5pdB'
    'gNIAEoCVIEdW5pdBIWCgZzdGF0dXMYDiABKANSBnN0YXR1cxIgCgtsaW5lX251bWJlchgPIAEo'
    'A1ILbGluZV9udW1iZXISFAoFYnVzaWQYECABKAlSBWJ1c2lkEhgKB3N0b3JlaWQYESABKAlSB3'
    'N0b3JlaWQSHAoJY3JlYXRlZGJ5GBIgASgJUgljcmVhdGVkYnk=');

@$core.Deprecated('Use salesOrderPDescriptor instead')
const SalesOrderP$json = {
  '1': 'SalesOrderP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'order_number', '3': 6, '4': 1, '5': 9, '10': 'order_number'},
    {'1': 'customer_name', '3': 7, '4': 1, '5': 9, '10': 'customer_name'},
    {'1': 'customer_uuid', '3': 8, '4': 1, '5': 9, '10': 'customer_uuid'},
    {'1': 'phone', '3': 9, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'account_uuid', '3': 10, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 11, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'type', '3': 12, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'lines',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SalesOrderLineP',
      '10': 'lines'
    },
    {
      '1': 'analysis',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SalesOrderAnalysisP',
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
    {'1': 'posting_status', '3': 26, '4': 1, '5': 5, '10': 'postingStatus'},
    {'1': 'created_at', '3': 27, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 28, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 29, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `SalesOrderP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesOrderPDescriptor = $convert.base64Decode(
    'CgtTYWxlc09yZGVyUBIOCgJpZBgBIAEoA1ICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZBISCgRkYX'
    'RlGAMgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgDUgZudW1i'
    'ZXISIgoMb3JkZXJfbnVtYmVyGAYgASgJUgxvcmRlcl9udW1iZXISJAoNY3VzdG9tZXJfbmFtZR'
    'gHIAEoCVINY3VzdG9tZXJfbmFtZRIkCg1jdXN0b21lcl91dWlkGAggASgJUg1jdXN0b21lcl91'
    'dWlkEhQKBXBob25lGAkgASgJUgVwaG9uZRIiCgxhY2NvdW50X3V1aWQYCiABKAlSDGFjY291bn'
    'RfdXVpZBIYCgdzdG9yZWlkGAsgASgJUgdzdG9yZWlkEhIKBHR5cGUYDCABKAlSBHR5cGUSLwoF'
    'bGluZXMYDSADKAsyGS5zdG9yZWFwcC5TYWxlc09yZGVyTGluZVBSBWxpbmVzEjkKCGFuYWx5c2'
    'lzGA4gAygLMh0uc3RvcmVhcHAuU2FsZXNPcmRlckFuYWx5c2lzUFIIYW5hbHlzaXMSGgoIY3Vy'
    'cmVuY3kYDyABKAlSCGN1cnJlbmN5EhYKBmFtb3VudBgQIAEoAVIGYW1vdW50EiAKC2Ftb3VudF'
    '9wYWlkGBEgASgBUgthbW91bnRfcGFpZBIfCgtiYWxhbmNlX2R1ZRgSIAEoAVIKYmFsYW5jZUR1'
    'ZRIcCglyZWZlcmVuY2UYEyABKAlSCXJlZmVyZW5jZRInCg9iaWxsaW5nX2FkZHJlc3MYFCABKA'
    'lSDmJpbGxpbmdBZGRyZXNzEhwKCWNyZWF0ZWRieRgVIAEoCVIJY3JlYXRlZGJ5EhQKBWJ1c2lk'
    'GBYgASgJUgVidXNpZBIWCgZzdGF0dXMYFyABKAVSBnN0YXR1cxIWCgZzb3VyY2UYGCABKAlSBn'
    'NvdXJjZRIZCghkdWVfZGF0ZRgZIAEoCVIHZHVlRGF0ZRIlCg5wb3N0aW5nX3N0YXR1cxgaIAEo'
    'BVINcG9zdGluZ1N0YXR1cxIdCgpjcmVhdGVkX2F0GBsgASgJUgljcmVhdGVkQXQSHQoKdXBkYX'
    'RlZF9hdBgcIAEoCVIJdXBkYXRlZEF0Eh0KCmRlbGV0ZWRfYXQYHSABKAlSCWRlbGV0ZWRBdA==');
