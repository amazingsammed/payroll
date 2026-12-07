// This is a generated file - do not edit.
//
// Generated from purchase_invoice.proto.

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

@$core.Deprecated('Use purchaseInvoiceStatusDescriptor instead')
const PurchaseInvoiceStatus$json = {
  '1': 'PurchaseInvoiceStatus',
  '2': [
    {'1': 'PURCHASE_INVOICE_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PURCHASE_INVOICE_STATUS_DRAFT', '2': 1},
    {'1': 'PURCHASE_INVOICE_STATUS_ACTIVE', '2': 2},
    {'1': 'PURCHASE_INVOICE_STATUS_CANCELLED', '2': 3},
    {'1': 'PURCHASE_INVOICE_STATUS_VOID', '2': 4},
  ],
};

/// Descriptor for `PurchaseInvoiceStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List purchaseInvoiceStatusDescriptor = $convert.base64Decode(
    'ChVQdXJjaGFzZUludm9pY2VTdGF0dXMSJwojUFVSQ0hBU0VfSU5WT0lDRV9TVEFUVVNfVU5TUE'
    'VDSUZJRUQQABIhCh1QVVJDSEFTRV9JTlZPSUNFX1NUQVRVU19EUkFGVBABEiIKHlBVUkNIQVNF'
    'X0lOVk9JQ0VfU1RBVFVTX0FDVElWRRACEiUKIVBVUkNIQVNFX0lOVk9JQ0VfU1RBVFVTX0NBTk'
    'NFTExFRBADEiAKHFBVUkNIQVNFX0lOVk9JQ0VfU1RBVFVTX1ZPSUQQBA==');

@$core.Deprecated('Use purchaseInvoicePostingStatusDescriptor instead')
const PurchaseInvoicePostingStatus$json = {
  '1': 'PurchaseInvoicePostingStatus',
  '2': [
    {'1': 'PURCHASE_INVOICE_POSTING_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PURCHASE_INVOICE_POSTING_STATUS_NOT_POSTED', '2': 1},
    {'1': 'PURCHASE_INVOICE_POSTING_STATUS_POSTED', '2': 2},
    {'1': 'PURCHASE_INVOICE_POSTING_STATUS_REVERSED', '2': 3},
  ],
};

/// Descriptor for `PurchaseInvoicePostingStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List purchaseInvoicePostingStatusDescriptor = $convert.base64Decode(
    'ChxQdXJjaGFzZUludm9pY2VQb3N0aW5nU3RhdHVzEi8KK1BVUkNIQVNFX0lOVk9JQ0VfUE9TVE'
    'lOR19TVEFUVVNfVU5TUEVDSUZJRUQQABIuCipQVVJDSEFTRV9JTlZPSUNFX1BPU1RJTkdfU1RB'
    'VFVTX05PVF9QT1NURUQQARIqCiZQVVJDSEFTRV9JTlZPSUNFX1BPU1RJTkdfU1RBVFVTX1BPU1'
    'RFRBACEiwKKFBVUkNIQVNFX0lOVk9JQ0VfUE9TVElOR19TVEFUVVNfUkVWRVJTRUQQAw==');

@$core.Deprecated('Use purchaseInvoiceValuePDescriptor instead')
const PurchaseInvoiceValueP$json = {
  '1': 'PurchaseInvoiceValueP',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'account_uuid', '3': 2, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 3, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 4, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 5, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `PurchaseInvoiceValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseInvoiceValuePDescriptor = $convert.base64Decode(
    'ChVQdXJjaGFzZUludm9pY2VWYWx1ZVASGgoIdmFsdWVfaWQYASABKAlSCHZhbHVlX2lkEiIKDG'
    'FjY291bnRfdXVpZBgCIAEoCVIMYWNjb3VudF91dWlkEhIKBGRlc2MYAyABKAlSBGRlc2MSEgoE'
    'cmF0ZRgEIAEoAVIEcmF0ZRIWCgZhbW91bnQYBSABKAFSBmFtb3VudA==');

@$core.Deprecated('Use purchaseInvoiceAnalysisPDescriptor instead')
const PurchaseInvoiceAnalysisP$json = {
  '1': 'PurchaseInvoiceAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `PurchaseInvoiceAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseInvoiceAnalysisPDescriptor = $convert.base64Decode(
    'ChhQdXJjaGFzZUludm9pY2VBbmFseXNpc1ASJgoOZGltZW5zaW9uX3V1aWQYASABKAlSDmRpbW'
    'Vuc2lvbl91dWlkEhIKBHRleHQYAiABKAlSBHRleHQSFgoGbnVtYmVyGAMgASgBUgZudW1iZXIS'
    'EgoEZGF0ZRgEIAEoCVIEZGF0ZRIWCgZvcHRpb24YBSABKAlSBm9wdGlvbg==');

@$core.Deprecated('Use purchaseInvoiceLineAnalysisPDescriptor instead')
const PurchaseInvoiceLineAnalysisP$json = {
  '1': 'PurchaseInvoiceLineAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `PurchaseInvoiceLineAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseInvoiceLineAnalysisPDescriptor =
    $convert.base64Decode(
        'ChxQdXJjaGFzZUludm9pY2VMaW5lQW5hbHlzaXNQEiYKDmRpbWVuc2lvbl91dWlkGAEgASgJUg'
        '5kaW1lbnNpb25fdXVpZBISCgR0ZXh0GAIgASgJUgR0ZXh0EhYKBm51bWJlchgDIAEoAVIGbnVt'
        'YmVyEhIKBGRhdGUYBCABKAlSBGRhdGUSFgoGb3B0aW9uGAUgASgJUgZvcHRpb24=');

@$core.Deprecated('Use purchaseInvoiceLinePDescriptor instead')
const PurchaseInvoiceLineP$json = {
  '1': 'PurchaseInvoiceLineP',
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
      '6': '.storeapp.PurchaseInvoiceValueP',
      '10': 'values'
    },
    {
      '1': 'analysis',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseInvoiceLineAnalysisP',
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

/// Descriptor for `PurchaseInvoiceLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseInvoiceLinePDescriptor = $convert.base64Decode(
    'ChRQdXJjaGFzZUludm9pY2VMaW5lUBIOCgJpZBgBIAEoA1ICaWQSEgoEZGVzYxgCIAEoCVIEZG'
    'VzYxIcCglpdGVtX3V1aWQYAyABKAlSCWl0ZW1fdXVpZBIiCgxhY2NvdW50X3V1aWQYBCABKAlS'
    'DGFjY291bnRfdXVpZBIaCghxdWFudGl0eRgFIAEoAVIIcXVhbnRpdHkSEgoEcmF0ZRgGIAEoAV'
    'IEcmF0ZRIaCghkaXNjb3VudBgHIAEoAVIIZGlzY291bnQSFAoFZ3Jvc3MYCCABKAFSBWdyb3Nz'
    'EhYKBmxldmllcxgJIAEoAVIGbGV2aWVzEhYKBmFtb3VudBgKIAEoAVIGYW1vdW50EjcKBnZhbH'
    'VlcxgLIAMoCzIfLnN0b3JlYXBwLlB1cmNoYXNlSW52b2ljZVZhbHVlUFIGdmFsdWVzEkIKCGFu'
    'YWx5c2lzGAwgAygLMiYuc3RvcmVhcHAuUHVyY2hhc2VJbnZvaWNlTGluZUFuYWx5c2lzUFIIYW'
    '5hbHlzaXMSEgoEdW5pdBgNIAEoCVIEdW5pdBIWCgZzdGF0dXMYDiABKANSBnN0YXR1cxIgCgts'
    'aW5lX251bWJlchgPIAEoA1ILbGluZV9udW1iZXISFAoFYnVzaWQYECABKAlSBWJ1c2lkEhgKB3'
    'N0b3JlaWQYESABKAlSB3N0b3JlaWQSHAoJY3JlYXRlZGJ5GBIgASgJUgljcmVhdGVkYnk=');

@$core.Deprecated('Use purchaseInvoicePDescriptor instead')
const PurchaseInvoiceP$json = {
  '1': 'PurchaseInvoiceP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'invoice_number', '3': 6, '4': 1, '5': 9, '10': 'invoice_number'},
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
      '6': '.storeapp.PurchaseInvoiceLineP',
      '10': 'lines'
    },
    {
      '1': 'analysis',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.storeapp.PurchaseInvoiceAnalysisP',
      '10': 'analysis'
    },
    {
      '1': 'purchase_order_id',
      '3': 15,
      '4': 1,
      '5': 9,
      '10': 'purchase_order_id'
    },
    {'1': 'currency', '3': 16, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'amount', '3': 17, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'amount_paid', '3': 18, '4': 1, '5': 1, '10': 'amount_paid'},
    {'1': 'balance_due', '3': 19, '4': 1, '5': 1, '10': 'balanceDue'},
    {'1': 'reference', '3': 20, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'billing_address', '3': 21, '4': 1, '5': 9, '10': 'billingAddress'},
    {'1': 'createdby', '3': 22, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 23, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 24, '4': 1, '5': 5, '10': 'status'},
    {'1': 'source', '3': 25, '4': 1, '5': 9, '10': 'source'},
    {'1': 'due_date', '3': 26, '4': 1, '5': 9, '10': 'dueDate'},
    {'1': 'posting_status', '3': 27, '4': 1, '5': 9, '10': 'postingStatus'},
    {'1': 'created_at', '3': 28, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 29, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 30, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `PurchaseInvoiceP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List purchaseInvoicePDescriptor = $convert.base64Decode(
    'ChBQdXJjaGFzZUludm9pY2VQEg4KAmlkGAEgASgDUgJpZBISCgR1dWlkGAIgASgJUgR1dWlkEh'
    'IKBGRhdGUYAyABKAlSBGRhdGUSEgoEZGVzYxgEIAEoCVIEZGVzYxIWCgZudW1iZXIYBSABKANS'
    'Bm51bWJlchImCg5pbnZvaWNlX251bWJlchgGIAEoCVIOaW52b2ljZV9udW1iZXISJAoNc3VwcG'
    'xpZXJfbmFtZRgHIAEoCVINc3VwcGxpZXJfbmFtZRIkCg1zdXBwbGllcl91dWlkGAggASgJUg1z'
    'dXBwbGllcl91dWlkEhQKBXBob25lGAkgASgJUgVwaG9uZRIiCgxhY2NvdW50X3V1aWQYCiABKA'
    'lSDGFjY291bnRfdXVpZBIYCgdzdG9yZWlkGAsgASgJUgdzdG9yZWlkEhIKBHR5cGUYDCABKAlS'
    'BHR5cGUSNAoFbGluZXMYDSADKAsyHi5zdG9yZWFwcC5QdXJjaGFzZUludm9pY2VMaW5lUFIFbG'
    'luZXMSPgoIYW5hbHlzaXMYDiADKAsyIi5zdG9yZWFwcC5QdXJjaGFzZUludm9pY2VBbmFseXNp'
    'c1BSCGFuYWx5c2lzEiwKEXB1cmNoYXNlX29yZGVyX2lkGA8gASgJUhFwdXJjaGFzZV9vcmRlcl'
    '9pZBIaCghjdXJyZW5jeRgQIAEoCVIIY3VycmVuY3kSFgoGYW1vdW50GBEgASgBUgZhbW91bnQS'
    'IAoLYW1vdW50X3BhaWQYEiABKAFSC2Ftb3VudF9wYWlkEh8KC2JhbGFuY2VfZHVlGBMgASgBUg'
    'piYWxhbmNlRHVlEhwKCXJlZmVyZW5jZRgUIAEoCVIJcmVmZXJlbmNlEicKD2JpbGxpbmdfYWRk'
    'cmVzcxgVIAEoCVIOYmlsbGluZ0FkZHJlc3MSHAoJY3JlYXRlZGJ5GBYgASgJUgljcmVhdGVkYn'
    'kSFAoFYnVzaWQYFyABKAlSBWJ1c2lkEhYKBnN0YXR1cxgYIAEoBVIGc3RhdHVzEhYKBnNvdXJj'
    'ZRgZIAEoCVIGc291cmNlEhkKCGR1ZV9kYXRlGBogASgJUgdkdWVEYXRlEiUKDnBvc3Rpbmdfc3'
    'RhdHVzGBsgASgJUg1wb3N0aW5nU3RhdHVzEh0KCmNyZWF0ZWRfYXQYHCABKAlSCWNyZWF0ZWRB'
    'dBIdCgp1cGRhdGVkX2F0GB0gASgJUgl1cGRhdGVkQXQSHQoKZGVsZXRlZF9hdBgeIAEoCVIJZG'
    'VsZXRlZEF0');
