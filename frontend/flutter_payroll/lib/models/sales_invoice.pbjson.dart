// This is a generated file - do not edit.
//
// Generated from sales_invoice.proto.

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

@$core.Deprecated('Use salesInvoiceStatusDescriptor instead')
const SalesInvoiceStatus$json = {
  '1': 'SalesInvoiceStatus',
  '2': [
    {'1': 'INVOICE_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'INVOICE_STATUS_DRAFT', '2': 1},
    {'1': 'INVOICE_STATUS_ACTIVE', '2': 2},
    {'1': 'INVOICE_STATUS_CANCELLED', '2': 3},
    {'1': 'INVOICE_STATUS_VOID', '2': 4},
  ],
};

/// Descriptor for `SalesInvoiceStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List salesInvoiceStatusDescriptor = $convert.base64Decode(
    'ChJTYWxlc0ludm9pY2VTdGF0dXMSHgoaSU5WT0lDRV9TVEFUVVNfVU5TUEVDSUZJRUQQABIYCh'
    'RJTlZPSUNFX1NUQVRVU19EUkFGVBABEhkKFUlOVk9JQ0VfU1RBVFVTX0FDVElWRRACEhwKGElO'
    'Vk9JQ0VfU1RBVFVTX0NBTkNFTExFRBADEhcKE0lOVk9JQ0VfU1RBVFVTX1ZPSUQQBA==');

@$core.Deprecated('Use salesInvoicePostingStatusDescriptor instead')
const SalesInvoicePostingStatus$json = {
  '1': 'SalesInvoicePostingStatus',
  '2': [
    {'1': 'POSTING_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'POSTING_STATUS_NOT_POSTED', '2': 1},
    {'1': 'POSTING_STATUS_POSTED', '2': 2},
    {'1': 'POSTING_STATUS_REVERSED', '2': 3},
  ],
};

/// Descriptor for `SalesInvoicePostingStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List salesInvoicePostingStatusDescriptor = $convert.base64Decode(
    'ChlTYWxlc0ludm9pY2VQb3N0aW5nU3RhdHVzEh4KGlBPU1RJTkdfU1RBVFVTX1VOU1BFQ0lGSU'
    'VEEAASHQoZUE9TVElOR19TVEFUVVNfTk9UX1BPU1RFRBABEhkKFVBPU1RJTkdfU1RBVFVTX1BP'
    'U1RFRBACEhsKF1BPU1RJTkdfU1RBVFVTX1JFVkVSU0VEEAM=');

@$core.Deprecated('Use salesInvoiceValuePDescriptor instead')
const SalesInvoiceValueP$json = {
  '1': 'SalesInvoiceValueP',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'account_uuid', '3': 2, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 3, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 4, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 5, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `SalesInvoiceValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesInvoiceValuePDescriptor = $convert.base64Decode(
    'ChJTYWxlc0ludm9pY2VWYWx1ZVASGgoIdmFsdWVfaWQYASABKAlSCHZhbHVlX2lkEiIKDGFjY2'
    '91bnRfdXVpZBgCIAEoCVIMYWNjb3VudF91dWlkEhIKBGRlc2MYAyABKAlSBGRlc2MSEgoEcmF0'
    'ZRgEIAEoAVIEcmF0ZRIWCgZhbW91bnQYBSABKAFSBmFtb3VudA==');

@$core.Deprecated('Use salesInvoiceAnalysisPDescriptor instead')
const SalesInvoiceAnalysisP$json = {
  '1': 'SalesInvoiceAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `SalesInvoiceAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesInvoiceAnalysisPDescriptor = $convert.base64Decode(
    'ChVTYWxlc0ludm9pY2VBbmFseXNpc1ASJgoOZGltZW5zaW9uX3V1aWQYASABKAlSDmRpbWVuc2'
    'lvbl91dWlkEhIKBHRleHQYAiABKAlSBHRleHQSFgoGbnVtYmVyGAMgASgBUgZudW1iZXISEgoE'
    'ZGF0ZRgEIAEoCVIEZGF0ZRIWCgZvcHRpb24YBSABKAlSBm9wdGlvbg==');

@$core.Deprecated('Use salesInvoiceLineAnalysisPDescriptor instead')
const SalesInvoiceLineAnalysisP$json = {
  '1': 'SalesInvoiceLineAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `SalesInvoiceLineAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesInvoiceLineAnalysisPDescriptor = $convert.base64Decode(
    'ChlTYWxlc0ludm9pY2VMaW5lQW5hbHlzaXNQEiYKDmRpbWVuc2lvbl91dWlkGAEgASgJUg5kaW'
    '1lbnNpb25fdXVpZBISCgR0ZXh0GAIgASgJUgR0ZXh0EhYKBm51bWJlchgDIAEoAVIGbnVtYmVy'
    'EhIKBGRhdGUYBCABKAlSBGRhdGUSFgoGb3B0aW9uGAUgASgJUgZvcHRpb24=');

@$core.Deprecated('Use salesInvoiceLinePDescriptor instead')
const SalesInvoiceLineP$json = {
  '1': 'SalesInvoiceLineP',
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
      '6': '.storeapp.SalesInvoiceValueP',
      '10': 'values'
    },
    {
      '1': 'analysis',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SalesInvoiceLineAnalysisP',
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

/// Descriptor for `SalesInvoiceLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesInvoiceLinePDescriptor = $convert.base64Decode(
    'ChFTYWxlc0ludm9pY2VMaW5lUBIOCgJpZBgBIAEoA1ICaWQSEgoEZGVzYxgCIAEoCVIEZGVzYx'
    'IcCglpdGVtX3V1aWQYAyABKAlSCWl0ZW1fdXVpZBIiCgxhY2NvdW50X3V1aWQYBCABKAlSDGFj'
    'Y291bnRfdXVpZBIaCghxdWFudGl0eRgFIAEoAVIIcXVhbnRpdHkSEgoEcmF0ZRgGIAEoAVIEcm'
    'F0ZRIaCghkaXNjb3VudBgHIAEoAVIIZGlzY291bnQSFAoFZ3Jvc3MYCCABKAFSBWdyb3NzEhYK'
    'BmxldmllcxgJIAEoAVIGbGV2aWVzEhYKBmFtb3VudBgKIAEoAVIGYW1vdW50EjQKBnZhbHVlcx'
    'gLIAMoCzIcLnN0b3JlYXBwLlNhbGVzSW52b2ljZVZhbHVlUFIGdmFsdWVzEj8KCGFuYWx5c2lz'
    'GAwgAygLMiMuc3RvcmVhcHAuU2FsZXNJbnZvaWNlTGluZUFuYWx5c2lzUFIIYW5hbHlzaXMSEg'
    'oEdW5pdBgNIAEoCVIEdW5pdBIWCgZzdGF0dXMYDiABKANSBnN0YXR1cxIgCgtsaW5lX251bWJl'
    'chgPIAEoA1ILbGluZV9udW1iZXISFAoFYnVzaWQYECABKAlSBWJ1c2lkEhgKB3N0b3JlaWQYES'
    'ABKAlSB3N0b3JlaWQSHAoJY3JlYXRlZGJ5GBIgASgJUgljcmVhdGVkYnk=');

@$core.Deprecated('Use salesInvoicePDescriptor instead')
const SalesInvoiceP$json = {
  '1': 'SalesInvoiceP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'invoice_number', '3': 6, '4': 1, '5': 9, '10': 'invoice_number'},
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
      '6': '.storeapp.SalesInvoiceLineP',
      '10': 'lines'
    },
    {
      '1': 'analysis',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.storeapp.SalesInvoiceAnalysisP',
      '10': 'analysis'
    },
    {'1': 'sales_order_id', '3': 15, '4': 1, '5': 9, '10': 'salesOrderId'},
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

/// Descriptor for `SalesInvoiceP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List salesInvoicePDescriptor = $convert.base64Decode(
    'Cg1TYWxlc0ludm9pY2VQEg4KAmlkGAEgASgDUgJpZBISCgR1dWlkGAIgASgJUgR1dWlkEhIKBG'
    'RhdGUYAyABKAlSBGRhdGUSEgoEZGVzYxgEIAEoCVIEZGVzYxIWCgZudW1iZXIYBSABKANSBm51'
    'bWJlchImCg5pbnZvaWNlX251bWJlchgGIAEoCVIOaW52b2ljZV9udW1iZXISJAoNY3VzdG9tZX'
    'JfbmFtZRgHIAEoCVINY3VzdG9tZXJfbmFtZRIkCg1jdXN0b21lcl91dWlkGAggASgJUg1jdXN0'
    'b21lcl91dWlkEhQKBXBob25lGAkgASgJUgVwaG9uZRIiCgxhY2NvdW50X3V1aWQYCiABKAlSDG'
    'FjY291bnRfdXVpZBIYCgdzdG9yZWlkGAsgASgJUgdzdG9yZWlkEhIKBHR5cGUYDCABKAlSBHR5'
    'cGUSMQoFbGluZXMYDSADKAsyGy5zdG9yZWFwcC5TYWxlc0ludm9pY2VMaW5lUFIFbGluZXMSOw'
    'oIYW5hbHlzaXMYDiADKAsyHy5zdG9yZWFwcC5TYWxlc0ludm9pY2VBbmFseXNpc1BSCGFuYWx5'
    'c2lzEiQKDnNhbGVzX29yZGVyX2lkGA8gASgJUgxzYWxlc09yZGVySWQSGgoIY3VycmVuY3kYEC'
    'ABKAlSCGN1cnJlbmN5EhYKBmFtb3VudBgRIAEoAVIGYW1vdW50EiAKC2Ftb3VudF9wYWlkGBIg'
    'ASgBUgthbW91bnRfcGFpZBIfCgtiYWxhbmNlX2R1ZRgTIAEoAVIKYmFsYW5jZUR1ZRIcCglyZW'
    'ZlcmVuY2UYFCABKAlSCXJlZmVyZW5jZRInCg9iaWxsaW5nX2FkZHJlc3MYFSABKAlSDmJpbGxp'
    'bmdBZGRyZXNzEhwKCWNyZWF0ZWRieRgWIAEoCVIJY3JlYXRlZGJ5EhQKBWJ1c2lkGBcgASgJUg'
    'VidXNpZBIWCgZzdGF0dXMYGCABKAVSBnN0YXR1cxIWCgZzb3VyY2UYGSABKAlSBnNvdXJjZRIZ'
    'CghkdWVfZGF0ZRgaIAEoCVIHZHVlRGF0ZRIlCg5wb3N0aW5nX3N0YXR1cxgbIAEoCVINcG9zdG'
    'luZ1N0YXR1cxIdCgpjcmVhdGVkX2F0GBwgASgJUgljcmVhdGVkQXQSHQoKdXBkYXRlZF9hdBgd'
    'IAEoCVIJdXBkYXRlZEF0Eh0KCmRlbGV0ZWRfYXQYHiABKAlSCWRlbGV0ZWRBdA==');
