// This is a generated file - do not edit.
//
// Generated from import_export/v1/data.proto.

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

@$core.Deprecated('Use importBatchDescriptor instead')
const ImportBatch$json = {
  '1': 'ImportBatch',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'type', '3': 2, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'original_filename',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'originalFilename'
    },
    {'1': 'status', '3': 4, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'mapping',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.payroll.data.v1.ImportBatch.MappingEntry',
      '10': 'mapping'
    },
    {'1': 'rows_total', '3': 6, '4': 1, '5': 5, '10': 'rowsTotal'},
    {'1': 'rows_valid', '3': 7, '4': 1, '5': 5, '10': 'rowsValid'},
    {'1': 'rows_failed', '3': 8, '4': 1, '5': 5, '10': 'rowsFailed'},
    {'1': 'rows_imported', '3': 9, '4': 1, '5': 5, '10': 'rowsImported'},
    {'1': 'created_at', '3': 10, '4': 1, '5': 9, '10': 'createdAt'},
  ],
  '3': [ImportBatch_MappingEntry$json],
};

@$core.Deprecated('Use importBatchDescriptor instead')
const ImportBatch_MappingEntry$json = {
  '1': 'MappingEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ImportBatch`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importBatchDescriptor = $convert.base64Decode(
    'CgtJbXBvcnRCYXRjaBIOCgJpZBgBIAEoA1ICaWQSEgoEdHlwZRgCIAEoCVIEdHlwZRIrChFvcm'
    'lnaW5hbF9maWxlbmFtZRgDIAEoCVIQb3JpZ2luYWxGaWxlbmFtZRIWCgZzdGF0dXMYBCABKAlS'
    'BnN0YXR1cxJDCgdtYXBwaW5nGAUgAygLMikucGF5cm9sbC5kYXRhLnYxLkltcG9ydEJhdGNoLk'
    '1hcHBpbmdFbnRyeVIHbWFwcGluZxIdCgpyb3dzX3RvdGFsGAYgASgFUglyb3dzVG90YWwSHQoK'
    'cm93c192YWxpZBgHIAEoBVIJcm93c1ZhbGlkEh8KC3Jvd3NfZmFpbGVkGAggASgFUgpyb3dzRm'
    'FpbGVkEiMKDXJvd3NfaW1wb3J0ZWQYCSABKAVSDHJvd3NJbXBvcnRlZBIdCgpjcmVhdGVkX2F0'
    'GAogASgJUgljcmVhdGVkQXQaOgoMTWFwcGluZ0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBX'
    'ZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use importPreviewDescriptor instead')
const ImportPreview$json = {
  '1': 'ImportPreview',
  '2': [
    {
      '1': 'batch',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.payroll.data.v1.ImportBatch',
      '10': 'batch'
    },
    {
      '1': 'preview',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.payroll.data.v1.ImportRowPreview',
      '10': 'preview'
    },
    {
      '1': 'errors',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.payroll.data.v1.ImportRowError',
      '10': 'errors'
    },
  ],
};

/// Descriptor for `ImportPreview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importPreviewDescriptor = $convert.base64Decode(
    'Cg1JbXBvcnRQcmV2aWV3EjIKBWJhdGNoGAEgASgLMhwucGF5cm9sbC5kYXRhLnYxLkltcG9ydE'
    'JhdGNoUgViYXRjaBI7CgdwcmV2aWV3GAIgAygLMiEucGF5cm9sbC5kYXRhLnYxLkltcG9ydFJv'
    'd1ByZXZpZXdSB3ByZXZpZXcSNwoGZXJyb3JzGAMgAygLMh8ucGF5cm9sbC5kYXRhLnYxLkltcG'
    '9ydFJvd0Vycm9yUgZlcnJvcnM=');

@$core.Deprecated('Use importRowPreviewDescriptor instead')
const ImportRowPreview$json = {
  '1': 'ImportRowPreview',
  '2': [
    {'1': 'row_number', '3': 1, '4': 1, '5': 5, '10': 'rowNumber'},
    {
      '1': 'values',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.payroll.data.v1.ImportRowPreview.ValuesEntry',
      '10': 'values'
    },
  ],
  '3': [ImportRowPreview_ValuesEntry$json],
};

@$core.Deprecated('Use importRowPreviewDescriptor instead')
const ImportRowPreview_ValuesEntry$json = {
  '1': 'ValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ImportRowPreview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importRowPreviewDescriptor = $convert.base64Decode(
    'ChBJbXBvcnRSb3dQcmV2aWV3Eh0KCnJvd19udW1iZXIYASABKAVSCXJvd051bWJlchJFCgZ2YW'
    'x1ZXMYAiADKAsyLS5wYXlyb2xsLmRhdGEudjEuSW1wb3J0Um93UHJldmlldy5WYWx1ZXNFbnRy'
    'eVIGdmFsdWVzGjkKC1ZhbHVlc0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgAS'
    'gJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use importRowErrorDescriptor instead')
const ImportRowError$json = {
  '1': 'ImportRowError',
  '2': [
    {'1': 'row_number', '3': 1, '4': 1, '5': 5, '10': 'rowNumber'},
    {'1': 'column', '3': 2, '4': 1, '5': 9, '10': 'column'},
    {'1': 'message', '3': 3, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `ImportRowError`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importRowErrorDescriptor = $convert.base64Decode(
    'Cg5JbXBvcnRSb3dFcnJvchIdCgpyb3dfbnVtYmVyGAEgASgFUglyb3dOdW1iZXISFgoGY29sdW'
    '1uGAIgASgJUgZjb2x1bW4SGAoHbWVzc2FnZRgDIAEoCVIHbWVzc2FnZQ==');

@$core.Deprecated('Use exportJobDescriptor instead')
const ExportJob$json = {
  '1': 'ExportJob',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'type', '3': 2, '4': 1, '5': 9, '10': 'type'},
    {'1': 'format', '3': 3, '4': 1, '5': 9, '10': 'format'},
    {'1': 'status', '3': 4, '4': 1, '5': 9, '10': 'status'},
    {'1': 'file_path', '3': 5, '4': 1, '5': 9, '10': 'filePath'},
    {'1': 'row_count', '3': 6, '4': 1, '5': 3, '10': 'rowCount'},
    {'1': 'created_at', '3': 7, '4': 1, '5': 9, '10': 'createdAt'},
  ],
};

/// Descriptor for `ExportJob`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportJobDescriptor = $convert.base64Decode(
    'CglFeHBvcnRKb2ISDgoCaWQYASABKANSAmlkEhIKBHR5cGUYAiABKAlSBHR5cGUSFgoGZm9ybW'
    'F0GAMgASgJUgZmb3JtYXQSFgoGc3RhdHVzGAQgASgJUgZzdGF0dXMSGwoJZmlsZV9wYXRoGAUg'
    'ASgJUghmaWxlUGF0aBIbCglyb3dfY291bnQYBiABKANSCHJvd0NvdW50Eh0KCmNyZWF0ZWRfYX'
    'QYByABKAlSCWNyZWF0ZWRBdA==');

@$core.Deprecated('Use exportTemplateDescriptor instead')
const ExportTemplate$json = {
  '1': 'ExportTemplate',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'type', '3': 3, '4': 1, '5': 9, '10': 'type'},
    {'1': 'columns', '3': 4, '4': 3, '5': 9, '10': 'columns'},
    {'1': 'schedule', '3': 5, '4': 1, '5': 9, '10': 'schedule'},
  ],
};

/// Descriptor for `ExportTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List exportTemplateDescriptor = $convert.base64Decode(
    'Cg5FeHBvcnRUZW1wbGF0ZRIOCgJpZBgBIAEoA1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZRISCg'
    'R0eXBlGAMgASgJUgR0eXBlEhgKB2NvbHVtbnMYBCADKAlSB2NvbHVtbnMSGgoIc2NoZWR1bGUY'
    'BSABKAlSCHNjaGVkdWxl');
