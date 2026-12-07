// This is a generated file - do not edit.
//
// Generated from customer.proto.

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

@$core.Deprecated('Use customerPDescriptor instead')
const CustomerP$json = {
  '1': 'CustomerP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 4, '4': 1, '5': 9, '10': 'name'},
    {'1': 'type', '3': 5, '4': 1, '5': 5, '10': 'type'},
    {'1': 'address', '3': 6, '4': 1, '5': 9, '10': 'address'},
    {'1': 'email', '3': 7, '4': 1, '5': 9, '10': 'email'},
    {'1': 'phone', '3': 8, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'account_uuid', '3': 9, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'credit_limit', '3': 10, '4': 1, '5': 1, '10': 'creditLimit'},
    {'1': 'storeid', '3': 11, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 12, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 13, '4': 1, '5': 5, '10': 'status'},
    {'1': 'createdby', '3': 14, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'created_at', '3': 15, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 16, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 17, '4': 1, '5': 9, '10': 'deletedAt'},
    {'1': 'gender', '3': 18, '4': 1, '5': 9, '10': 'gender'},
  ],
};

/// Descriptor for `CustomerP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customerPDescriptor = $convert.base64Decode(
    'CglDdXN0b21lclASDgoCaWQYASABKAlSAmlkEhIKBHV1aWQYAiABKAlSBHV1aWQSEgoEY29kZR'
    'gDIAEoCVIEY29kZRISCgRuYW1lGAQgASgJUgRuYW1lEhIKBHR5cGUYBSABKAVSBHR5cGUSGAoH'
    'YWRkcmVzcxgGIAEoCVIHYWRkcmVzcxIUCgVlbWFpbBgHIAEoCVIFZW1haWwSFAoFcGhvbmUYCC'
    'ABKAlSBXBob25lEiIKDGFjY291bnRfdXVpZBgJIAEoCVIMYWNjb3VudF91dWlkEiEKDGNyZWRp'
    'dF9saW1pdBgKIAEoAVILY3JlZGl0TGltaXQSGAoHc3RvcmVpZBgLIAEoCVIHc3RvcmVpZBIUCg'
    'VidXNpZBgMIAEoCVIFYnVzaWQSFgoGc3RhdHVzGA0gASgFUgZzdGF0dXMSHAoJY3JlYXRlZGJ5'
    'GA4gASgJUgljcmVhdGVkYnkSHQoKY3JlYXRlZF9hdBgPIAEoCVIJY3JlYXRlZEF0Eh0KCnVwZG'
    'F0ZWRfYXQYECABKAlSCXVwZGF0ZWRBdBIdCgpkZWxldGVkX2F0GBEgASgJUglkZWxldGVkQXQS'
    'FgoGZ2VuZGVyGBIgASgJUgZnZW5kZXI=');

@$core.Deprecated('Use customerReportDescriptor instead')
const CustomerReport$json = {
  '1': 'CustomerReport',
  '2': [
    {'1': 'date', '3': 1, '4': 1, '5': 9, '10': 'date'},
    {'1': 'type', '3': 2, '4': 1, '5': 9, '10': 'type'},
    {'1': 'reference', '3': 3, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'number', '3': 4, '4': 1, '5': 5, '10': 'number'},
    {'1': 'credit', '3': 6, '4': 1, '5': 1, '10': 'credit'},
    {'1': 'debit', '3': 7, '4': 1, '5': 1, '10': 'debit'},
    {'1': 'balance', '3': 8, '4': 1, '5': 1, '10': 'balance'},
  ],
};

/// Descriptor for `CustomerReport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List customerReportDescriptor = $convert.base64Decode(
    'Cg5DdXN0b21lclJlcG9ydBISCgRkYXRlGAEgASgJUgRkYXRlEhIKBHR5cGUYAiABKAlSBHR5cG'
    'USHAoJcmVmZXJlbmNlGAMgASgJUglyZWZlcmVuY2USFgoGbnVtYmVyGAQgASgFUgZudW1iZXIS'
    'FgoGY3JlZGl0GAYgASgBUgZjcmVkaXQSFAoFZGViaXQYByABKAFSBWRlYml0EhgKB2JhbGFuY2'
    'UYCCABKAFSB2JhbGFuY2U=');
