// This is a generated file - do not edit.
//
// Generated from movement_order.proto.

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

@$core.Deprecated('Use movementOrdeLinePDescriptor instead')
const MovementOrdeLineP$json = {
  '1': 'MovementOrdeLineP',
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
    {'1': 'unit', '3': 11, '4': 1, '5': 9, '10': 'unit'},
  ],
};

/// Descriptor for `MovementOrdeLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementOrdeLinePDescriptor = $convert.base64Decode(
    'ChFNb3ZlbWVudE9yZGVMaW5lUBIOCgJpZBgBIAEoBVICaWQSEgoEZGVzYxgCIAEoCVIEZGVzYx'
    'IcCglpdGVtX2NvZGUYAyABKAlSCWl0ZW1fY29kZRIaCghxdWFudGl0eRgEIAEoBVIIcXVhbnRp'
    'dHkSEgoEcmF0ZRgFIAEoAVIEcmF0ZRIaCghkaXNjb3VudBgGIAEoAVIIZGlzY291bnQSFgoGbG'
    'V2aWVzGAcgASgBUgZsZXZpZXMSFAoFZ3Jvc3MYCCABKAFSBWdyb3NzEhYKBmFtb3VudBgJIAEo'
    'AVIGYW1vdW50EhIKBHVuaXQYCyABKAlSBHVuaXQ=');

@$core.Deprecated('Use movementOrderPDescriptor instead')
const MovementOrderP$json = {
  '1': 'MovementOrderP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 5, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 5, '10': 'number'},
    {'1': 'customer', '3': 6, '4': 1, '5': 9, '10': 'customer'},
    {'1': 'customerCode', '3': 7, '4': 1, '5': 9, '10': 'customer_code'},
    {'1': 'phone', '3': 8, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'accountCode', '3': 9, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 10, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'sales_order_id', '3': 13, '4': 1, '5': 9, '10': 'salesOrderId'},
    {'1': 'amount', '3': 14, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'amount_paid', '3': 15, '4': 1, '5': 1, '10': 'amount_paid'},
    {'1': 'balance_due', '3': 16, '4': 1, '5': 1, '10': 'balanceDue'},
    {'1': 'reference', '3': 17, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'billing_address', '3': 18, '4': 1, '5': 9, '10': 'billingAddress'},
    {'1': 'createdby', '3': 19, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 20, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 21, '4': 1, '5': 5, '10': 'status'},
    {'1': 'status2', '3': 22, '4': 1, '5': 9, '10': 'status2'},
    {'1': 'source', '3': 23, '4': 1, '5': 9, '10': 'source'},
    {'1': 'due_date', '3': 24, '4': 1, '5': 9, '10': 'dueDate'},
  ],
};

/// Descriptor for `MovementOrderP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List movementOrderPDescriptor = $convert.base64Decode(
    'Cg5Nb3ZlbWVudE9yZGVyUBIOCgJpZBgBIAEoBVICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZBISCg'
    'RkYXRlGAMgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgFUgZu'
    'dW1iZXISGgoIY3VzdG9tZXIYBiABKAlSCGN1c3RvbWVyEiMKDGN1c3RvbWVyQ29kZRgHIAEoCV'
    'INY3VzdG9tZXJfY29kZRIUCgVwaG9uZRgIIAEoCVIFcGhvbmUSIQoLYWNjb3VudENvZGUYCSAB'
    'KAlSDGFjY291bnRfdXVpZBIYCgdzdG9yZWlkGAogASgJUgdzdG9yZWlkEiQKDnNhbGVzX29yZG'
    'VyX2lkGA0gASgJUgxzYWxlc09yZGVySWQSFgoGYW1vdW50GA4gASgBUgZhbW91bnQSIAoLYW1v'
    'dW50X3BhaWQYDyABKAFSC2Ftb3VudF9wYWlkEh8KC2JhbGFuY2VfZHVlGBAgASgBUgpiYWxhbm'
    'NlRHVlEhwKCXJlZmVyZW5jZRgRIAEoCVIJcmVmZXJlbmNlEicKD2JpbGxpbmdfYWRkcmVzcxgS'
    'IAEoCVIOYmlsbGluZ0FkZHJlc3MSHAoJY3JlYXRlZGJ5GBMgASgJUgljcmVhdGVkYnkSFAoFYn'
    'VzaWQYFCABKAlSBWJ1c2lkEhYKBnN0YXR1cxgVIAEoBVIGc3RhdHVzEhgKB3N0YXR1czIYFiAB'
    'KAlSB3N0YXR1czISFgoGc291cmNlGBcgASgJUgZzb3VyY2USGQoIZHVlX2RhdGUYGCABKAlSB2'
    'R1ZURhdGU=');
