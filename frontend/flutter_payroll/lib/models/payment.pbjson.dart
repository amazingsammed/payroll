// This is a generated file - do not edit.
//
// Generated from payment.proto.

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

@$core.Deprecated('Use paymentPDescriptor instead')
const PaymentP$json = {
  '1': 'PaymentP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'type', '3': 6, '4': 1, '5': 9, '10': 'type'},
    {'1': 'paid_to', '3': 7, '4': 1, '5': 9, '10': 'paid_to'},
    {'1': 'account_uuid', '3': 8, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'amount', '3': 10, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'reference', '3': 11, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'createdby', '3': 12, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 13, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 14, '4': 1, '5': 5, '10': 'status'},
    {'1': 'source', '3': 15, '4': 1, '5': 9, '10': 'source'},
    {'1': 'currency', '3': 16, '4': 1, '5': 9, '10': 'currency'},
  ],
};

/// Descriptor for `PaymentP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paymentPDescriptor = $convert.base64Decode(
    'CghQYXltZW50UBIOCgJpZBgBIAEoA1ICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZBISCgRkYXRlGA'
    'MgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgDUgZudW1iZXIS'
    'EgoEdHlwZRgGIAEoCVIEdHlwZRIYCgdwYWlkX3RvGAcgASgJUgdwYWlkX3RvEiIKDGFjY291bn'
    'RfdXVpZBgIIAEoCVIMYWNjb3VudF91dWlkEhgKB3N0b3JlaWQYCSABKAlSB3N0b3JlaWQSFgoG'
    'YW1vdW50GAogASgBUgZhbW91bnQSHAoJcmVmZXJlbmNlGAsgASgJUglyZWZlcmVuY2USHAoJY3'
    'JlYXRlZGJ5GAwgASgJUgljcmVhdGVkYnkSFAoFYnVzaWQYDSABKAlSBWJ1c2lkEhYKBnN0YXR1'
    'cxgOIAEoBVIGc3RhdHVzEhYKBnNvdXJjZRgPIAEoCVIGc291cmNlEhoKCGN1cnJlbmN5GBAgAS'
    'gJUghjdXJyZW5jeQ==');
