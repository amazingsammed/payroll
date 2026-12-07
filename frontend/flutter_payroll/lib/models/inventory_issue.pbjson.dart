// This is a generated file - do not edit.
//
// Generated from inventory_issue.proto.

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

@$core.Deprecated('Use inventoryIssueTypePDescriptor instead')
const InventoryIssueTypeP$json = {
  '1': 'InventoryIssueTypeP',
  '2': [
    {'1': 'INVENTORY_ISSUE_UNSPECIFIED', '2': 0},
    {'1': 'INVENTORY_ISSUE_CONSUMPTION', '2': 1},
    {'1': 'INVENTORY_ISSUE_TRANSFER', '2': 2},
    {'1': 'INVENTORY_ISSUE_WRITE_OFF', '2': 3},
    {'1': 'INVENTORY_ISSUE_RETURN', '2': 4},
  ],
};

/// Descriptor for `InventoryIssueTypeP`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List inventoryIssueTypePDescriptor = $convert.base64Decode(
    'ChNJbnZlbnRvcnlJc3N1ZVR5cGVQEh8KG0lOVkVOVE9SWV9JU1NVRV9VTlNQRUNJRklFRBAAEh'
    '8KG0lOVkVOVE9SWV9JU1NVRV9DT05TVU1QVElPThABEhwKGElOVkVOVE9SWV9JU1NVRV9UUkFO'
    'U0ZFUhACEh0KGUlOVkVOVE9SWV9JU1NVRV9XUklURV9PRkYQAxIaChZJTlZFTlRPUllfSVNTVU'
    'VfUkVUVVJOEAQ=');

@$core.Deprecated('Use inventoryIssueValuePDescriptor instead')
const InventoryIssueValueP$json = {
  '1': 'InventoryIssueValueP',
  '2': [
    {'1': 'line', '3': 1, '4': 1, '5': 9, '10': 'line'},
    {'1': 'value_id', '3': 2, '4': 1, '5': 9, '10': 'value_id'},
    {'1': 'account_uuid', '3': 3, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'rate', '3': 5, '4': 1, '5': 1, '10': 'rate'},
    {'1': 'amount', '3': 6, '4': 1, '5': 1, '10': 'amount'},
  ],
};

/// Descriptor for `InventoryIssueValueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryIssueValuePDescriptor = $convert.base64Decode(
    'ChRJbnZlbnRvcnlJc3N1ZVZhbHVlUBISCgRsaW5lGAEgASgJUgRsaW5lEhoKCHZhbHVlX2lkGA'
    'IgASgJUgh2YWx1ZV9pZBIiCgxhY2NvdW50X3V1aWQYAyABKAlSDGFjY291bnRfdXVpZBISCgRk'
    'ZXNjGAQgASgJUgRkZXNjEhIKBHJhdGUYBSABKAFSBHJhdGUSFgoGYW1vdW50GAYgASgBUgZhbW'
    '91bnQ=');

@$core.Deprecated('Use inventoryIssueLinePDescriptor instead')
const InventoryIssueLineP$json = {
  '1': 'InventoryIssueLineP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'desc', '3': 2, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'item_code', '3': 3, '4': 1, '5': 9, '10': 'item_code'},
    {'1': 'quantity', '3': 4, '4': 1, '5': 5, '10': 'quantity'},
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
      '6': '.storeapp.InventoryIssueValueP',
      '10': 'values'
    },
    {'1': 'unit', '3': 11, '4': 1, '5': 9, '10': 'unit'},
  ],
};

/// Descriptor for `InventoryIssueLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryIssueLinePDescriptor = $convert.base64Decode(
    'ChNJbnZlbnRvcnlJc3N1ZUxpbmVQEg4KAmlkGAEgASgFUgJpZBISCgRkZXNjGAIgASgJUgRkZX'
    'NjEhwKCWl0ZW1fY29kZRgDIAEoCVIJaXRlbV9jb2RlEhoKCHF1YW50aXR5GAQgASgFUghxdWFu'
    'dGl0eRISCgRyYXRlGAUgASgBUgRyYXRlEhoKCGRpc2NvdW50GAYgASgBUghkaXNjb3VudBIWCg'
    'ZsZXZpZXMYByABKAFSBmxldmllcxIUCgVncm9zcxgIIAEoAVIFZ3Jvc3MSFgoGYW1vdW50GAkg'
    'ASgBUgZhbW91bnQSNgoGdmFsdWVzGAogAygLMh4uc3RvcmVhcHAuSW52ZW50b3J5SXNzdWVWYW'
    'x1ZVBSBnZhbHVlcxISCgR1bml0GAsgASgJUgR1bml0');

@$core.Deprecated('Use inventoryIssuePDescriptor instead')
const InventoryIssueP$json = {
  '1': 'InventoryIssueP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 5, '10': 'number'},
    {'1': 'issued_to', '3': 6, '4': 1, '5': 9, '10': 'issuedTo'},
    {'1': 'issuedToUuid', '3': 7, '4': 1, '5': 9, '10': 'issued_to_uuid'},
    {'1': 'accountCode', '3': 8, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {
      '1': 'type',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.storeapp.InventoryIssueTypeP',
      '10': 'type'
    },
    {
      '1': 'lines',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.storeapp.InventoryIssueLineP',
      '10': 'lines'
    },
    {'1': 'amount', '3': 12, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'reference', '3': 13, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'createdby', '3': 14, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 15, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 16, '4': 1, '5': 5, '10': 'status'},
    {'1': 'status2', '3': 17, '4': 1, '5': 9, '10': 'status2'},
    {'1': 'source', '3': 18, '4': 1, '5': 9, '10': 'source'},
  ],
};

/// Descriptor for `InventoryIssueP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryIssuePDescriptor = $convert.base64Decode(
    'Cg9JbnZlbnRvcnlJc3N1ZVASDgoCaWQYASABKAVSAmlkEhIKBHV1aWQYAiABKAlSBHV1aWQSEg'
    'oEZGF0ZRgDIAEoCVIEZGF0ZRISCgRkZXNjGAQgASgJUgRkZXNjEhYKBm51bWJlchgFIAEoBVIG'
    'bnVtYmVyEhsKCWlzc3VlZF90bxgGIAEoCVIIaXNzdWVkVG8SJAoMaXNzdWVkVG9VdWlkGAcgAS'
    'gJUg5pc3N1ZWRfdG9fdXVpZBIhCgthY2NvdW50Q29kZRgIIAEoCVIMYWNjb3VudF91dWlkEhgK'
    'B3N0b3JlaWQYCSABKAlSB3N0b3JlaWQSMQoEdHlwZRgKIAEoDjIdLnN0b3JlYXBwLkludmVudG'
    '9yeUlzc3VlVHlwZVBSBHR5cGUSMwoFbGluZXMYCyADKAsyHS5zdG9yZWFwcC5JbnZlbnRvcnlJ'
    'c3N1ZUxpbmVQUgVsaW5lcxIWCgZhbW91bnQYDCABKAFSBmFtb3VudBIcCglyZWZlcmVuY2UYDS'
    'ABKAlSCXJlZmVyZW5jZRIcCgljcmVhdGVkYnkYDiABKAlSCWNyZWF0ZWRieRIUCgVidXNpZBgP'
    'IAEoCVIFYnVzaWQSFgoGc3RhdHVzGBAgASgFUgZzdGF0dXMSGAoHc3RhdHVzMhgRIAEoCVIHc3'
    'RhdHVzMhIWCgZzb3VyY2UYEiABKAlSBnNvdXJjZQ==');
