// This is a generated file - do not edit.
//
// Generated from journal.proto.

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

@$core.Deprecated('Use journalPDescriptor instead')
const JournalP$json = {
  '1': 'JournalP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'date', '3': 3, '4': 1, '5': 9, '10': 'date'},
    {'1': 'desc', '3': 4, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'number', '3': 5, '4': 1, '5': 3, '10': 'number'},
    {'1': 'type', '3': 6, '4': 1, '5': 9, '10': 'type'},
    {'1': 'source', '3': 7, '4': 1, '5': 9, '10': 'source'},
    {'1': 'storeid', '3': 8, '4': 1, '5': 9, '10': 'storeid'},
    {
      '1': 'journalLines',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.storeapp.JournalLineP',
      '10': 'journalLines'
    },
    {
      '1': 'analysis',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.storeapp.JournalAnalysisP',
      '10': 'analysis'
    },
    {'1': 'amount', '3': 11, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'reference', '3': 12, '4': 1, '5': 9, '10': 'reference'},
    {'1': 'createdby', '3': 13, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'busid', '3': 14, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 15, '4': 1, '5': 5, '10': 'status'},
    {'1': 'created_at', '3': 16, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 17, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 18, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `JournalP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalPDescriptor = $convert.base64Decode(
    'CghKb3VybmFsUBIOCgJpZBgBIAEoA1ICaWQSEgoEdXVpZBgCIAEoCVIEdXVpZBISCgRkYXRlGA'
    'MgASgJUgRkYXRlEhIKBGRlc2MYBCABKAlSBGRlc2MSFgoGbnVtYmVyGAUgASgDUgZudW1iZXIS'
    'EgoEdHlwZRgGIAEoCVIEdHlwZRIWCgZzb3VyY2UYByABKAlSBnNvdXJjZRIYCgdzdG9yZWlkGA'
    'ggASgJUgdzdG9yZWlkEjoKDGpvdXJuYWxMaW5lcxgJIAMoCzIWLnN0b3JlYXBwLkpvdXJuYWxM'
    'aW5lUFIMam91cm5hbExpbmVzEjYKCGFuYWx5c2lzGAogAygLMhouc3RvcmVhcHAuSm91cm5hbE'
    'FuYWx5c2lzUFIIYW5hbHlzaXMSFgoGYW1vdW50GAsgASgBUgZhbW91bnQSHAoJcmVmZXJlbmNl'
    'GAwgASgJUglyZWZlcmVuY2USHAoJY3JlYXRlZGJ5GA0gASgJUgljcmVhdGVkYnkSFAoFYnVzaW'
    'QYDiABKAlSBWJ1c2lkEhYKBnN0YXR1cxgPIAEoBVIGc3RhdHVzEh0KCmNyZWF0ZWRfYXQYECAB'
    'KAlSCWNyZWF0ZWRBdBIdCgp1cGRhdGVkX2F0GBEgASgJUgl1cGRhdGVkQXQSHQoKZGVsZXRlZF'
    '9hdBgSIAEoCVIJZGVsZXRlZEF0');

@$core.Deprecated('Use journalLinePDescriptor instead')
const JournalLineP$json = {
  '1': 'JournalLineP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'journal_id', '3': 2, '4': 1, '5': 3, '10': 'journalId'},
    {'1': 'desc', '3': 3, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'account_uuid', '3': 4, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'amount', '3': 5, '4': 1, '5': 1, '10': 'amount'},
    {'1': 'status', '3': 6, '4': 1, '5': 5, '10': 'status'},
    {
      '1': 'analysis',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.storeapp.JournalLineAnalysisP',
      '10': 'analysis'
    },
  ],
};

/// Descriptor for `JournalLineP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalLinePDescriptor = $convert.base64Decode(
    'CgxKb3VybmFsTGluZVASDgoCaWQYASABKANSAmlkEh0KCmpvdXJuYWxfaWQYAiABKANSCWpvdX'
    'JuYWxJZBISCgRkZXNjGAMgASgJUgRkZXNjEiIKDGFjY291bnRfdXVpZBgEIAEoCVIMYWNjb3Vu'
    'dF91dWlkEhYKBmFtb3VudBgFIAEoAVIGYW1vdW50EhYKBnN0YXR1cxgGIAEoBVIGc3RhdHVzEj'
    'oKCGFuYWx5c2lzGAcgAygLMh4uc3RvcmVhcHAuSm91cm5hbExpbmVBbmFseXNpc1BSCGFuYWx5'
    'c2lz');

@$core.Deprecated('Use journalAnalysisPDescriptor instead')
const JournalAnalysisP$json = {
  '1': 'JournalAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `JournalAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalAnalysisPDescriptor = $convert.base64Decode(
    'ChBKb3VybmFsQW5hbHlzaXNQEiYKDmRpbWVuc2lvbl91dWlkGAEgASgJUg5kaW1lbnNpb25fdX'
    'VpZBISCgR0ZXh0GAIgASgJUgR0ZXh0EhYKBm51bWJlchgDIAEoAVIGbnVtYmVyEhIKBGRhdGUY'
    'BCABKAlSBGRhdGUSFgoGb3B0aW9uGAUgASgJUgZvcHRpb24=');

@$core.Deprecated('Use journalLineAnalysisPDescriptor instead')
const JournalLineAnalysisP$json = {
  '1': 'JournalLineAnalysisP',
  '2': [
    {'1': 'dimension_uuid', '3': 1, '4': 1, '5': 9, '10': 'dimension_uuid'},
    {'1': 'text', '3': 2, '4': 1, '5': 9, '10': 'text'},
    {'1': 'number', '3': 3, '4': 1, '5': 1, '10': 'number'},
    {'1': 'date', '3': 4, '4': 1, '5': 9, '10': 'date'},
    {'1': 'option', '3': 5, '4': 1, '5': 9, '10': 'option'},
  ],
};

/// Descriptor for `JournalLineAnalysisP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List journalLineAnalysisPDescriptor = $convert.base64Decode(
    'ChRKb3VybmFsTGluZUFuYWx5c2lzUBImCg5kaW1lbnNpb25fdXVpZBgBIAEoCVIOZGltZW5zaW'
    '9uX3V1aWQSEgoEdGV4dBgCIAEoCVIEdGV4dBIWCgZudW1iZXIYAyABKAFSBm51bWJlchISCgRk'
    'YXRlGAQgASgJUgRkYXRlEhYKBm9wdGlvbhgFIAEoCVIGb3B0aW9u');
