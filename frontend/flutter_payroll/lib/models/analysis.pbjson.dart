// This is a generated file - do not edit.
//
// Generated from analysis.proto.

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

@$core.Deprecated('Use analysisCodePDescriptor instead')
const AnalysisCodeP$json = {
  '1': 'AnalysisCodeP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'category_code', '3': 2, '4': 1, '5': 9, '10': 'categoryCode'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 4, '4': 1, '5': 9, '10': 'code'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 10, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 11, '4': 1, '5': 5, '10': 'status'},
    {'1': 'createdby', '3': 12, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'created_at', '3': 13, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 14, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 15, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `AnalysisCodeP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisCodePDescriptor = $convert.base64Decode(
    'Cg1BbmFseXNpc0NvZGVQEg4KAmlkGAEgASgEUgJpZBIjCg1jYXRlZ29yeV9jb2RlGAIgASgJUg'
    'xjYXRlZ29yeUNvZGUSEgoEbmFtZRgDIAEoCVIEbmFtZRISCgRjb2RlGAQgASgJUgRjb2RlEhgK'
    'B3N0b3JlaWQYCSABKAlSB3N0b3JlaWQSFAoFYnVzaWQYCiABKAlSBWJ1c2lkEhYKBnN0YXR1cx'
    'gLIAEoBVIGc3RhdHVzEhwKCWNyZWF0ZWRieRgMIAEoCVIJY3JlYXRlZGJ5Eh0KCmNyZWF0ZWRf'
    'YXQYDSABKAlSCWNyZWF0ZWRBdBIdCgp1cGRhdGVkX2F0GA4gASgJUgl1cGRhdGVkQXQSHQoKZG'
    'VsZXRlZF9hdBgPIAEoCVIJZGVsZXRlZEF0');

@$core.Deprecated('Use analysisCategoryPDescriptor instead')
const AnalysisCategoryP$json = {
  '1': 'AnalysisCategoryP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 10, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 11, '4': 1, '5': 5, '10': 'status'},
    {'1': 'createdby', '3': 12, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'created_at', '3': 13, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 14, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 15, '4': 1, '5': 9, '10': 'deletedAt'},
  ],
};

/// Descriptor for `AnalysisCategoryP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisCategoryPDescriptor = $convert.base64Decode(
    'ChFBbmFseXNpc0NhdGVnb3J5UBIOCgJpZBgBIAEoBFICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'ISCgRjb2RlGAMgASgJUgRjb2RlEhgKB3N0b3JlaWQYCSABKAlSB3N0b3JlaWQSFAoFYnVzaWQY'
    'CiABKAlSBWJ1c2lkEhYKBnN0YXR1cxgLIAEoBVIGc3RhdHVzEhwKCWNyZWF0ZWRieRgMIAEoCV'
    'IJY3JlYXRlZGJ5Eh0KCmNyZWF0ZWRfYXQYDSABKAlSCWNyZWF0ZWRBdBIdCgp1cGRhdGVkX2F0'
    'GA4gASgJUgl1cGRhdGVkQXQSHQoKZGVsZXRlZF9hdBgPIAEoCVIJZGVsZXRlZEF0');

@$core.Deprecated('Use analysisDimensionPDescriptor instead')
const AnalysisDimensionP$json = {
  '1': 'AnalysisDimensionP',
  '2': [
    {'1': 'uuid', '3': 1, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'module', '3': 3, '4': 1, '5': 9, '10': 'module'},
    {'1': 'text', '3': 4, '4': 1, '5': 9, '9': 0, '10': 'text'},
    {'1': 'number', '3': 5, '4': 1, '5': 1, '9': 0, '10': 'number'},
    {'1': 'date', '3': 6, '4': 1, '5': 9, '9': 0, '10': 'date'},
    {'1': 'option', '3': 7, '4': 1, '5': 9, '9': 0, '10': 'option'},
    {'1': 'flag', '3': 8, '4': 1, '5': 8, '9': 0, '10': 'flag'},
  ],
  '8': [
    {'1': 'value'},
  ],
};

/// Descriptor for `AnalysisDimensionP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisDimensionPDescriptor = $convert.base64Decode(
    'ChJBbmFseXNpc0RpbWVuc2lvblASEgoEdXVpZBgBIAEoCVIEdXVpZBISCgRuYW1lGAIgASgJUg'
    'RuYW1lEhYKBm1vZHVsZRgDIAEoCVIGbW9kdWxlEhQKBHRleHQYBCABKAlIAFIEdGV4dBIYCgZu'
    'dW1iZXIYBSABKAFIAFIGbnVtYmVyEhQKBGRhdGUYBiABKAlIAFIEZGF0ZRIYCgZvcHRpb24YBy'
    'ABKAlIAFIGb3B0aW9uEhQKBGZsYWcYCCABKAhIAFIEZmxhZ0IHCgV2YWx1ZQ==');
