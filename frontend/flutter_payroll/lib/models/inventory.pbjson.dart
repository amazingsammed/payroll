// This is a generated file - do not edit.
//
// Generated from inventory.proto.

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

@$core.Deprecated('Use inventoryItemDescriptor instead')
const InventoryItem$json = {
  '1': 'InventoryItem',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'uuid', '3': 2, '4': 1, '5': 9, '10': 'uuid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'type', '3': 4, '4': 1, '5': 5, '10': 'type'},
    {'1': 'group', '3': 5, '4': 1, '5': 9, '10': 'group'},
    {'1': 'category', '3': 6, '4': 1, '5': 9, '10': 'category'},
    {'1': 'unit_of_measure', '3': 7, '4': 1, '5': 9, '10': 'unitOfMeasure'},
    {
      '1': 'prices',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.storeapp.Price',
      '10': 'prices'
    },
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 10, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'account_uuid', '3': 11, '4': 1, '5': 9, '10': 'account_uuid'},
    {'1': 'valuation', '3': 12, '4': 1, '5': 9, '10': 'valuation'},
    {'1': 'createdby', '3': 13, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'part_number', '3': 14, '4': 1, '5': 9, '10': 'partNumber'},
    {'1': 'salesprice', '3': 15, '4': 1, '5': 1, '10': 'salesprice'},
    {'1': 'purchaseprice', '3': 16, '4': 1, '5': 1, '10': 'purchaseprice'},
    {'1': 'limit', '3': 17, '4': 1, '5': 5, '10': 'limit'},
    {'1': 'desc', '3': 18, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'sku', '3': 19, '4': 1, '5': 9, '10': 'sku'},
    {'1': 'created_at', '3': 20, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 21, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 22, '4': 1, '5': 9, '10': 'deletedAt'},
    {'1': 'status', '3': 24, '4': 1, '5': 5, '10': 'status'},
    {'1': 'id', '3': 25, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `InventoryItem`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inventoryItemDescriptor = $convert.base64Decode(
    'Cg1JbnZlbnRvcnlJdGVtEhIKBGNvZGUYASABKAlSBGNvZGUSEgoEdXVpZBgCIAEoCVIEdXVpZB'
    'ISCgRuYW1lGAMgASgJUgRuYW1lEhIKBHR5cGUYBCABKAVSBHR5cGUSFAoFZ3JvdXAYBSABKAlS'
    'BWdyb3VwEhoKCGNhdGVnb3J5GAYgASgJUghjYXRlZ29yeRImCg91bml0X29mX21lYXN1cmUYBy'
    'ABKAlSDXVuaXRPZk1lYXN1cmUSJwoGcHJpY2VzGAggAygLMg8uc3RvcmVhcHAuUHJpY2VSBnBy'
    'aWNlcxIYCgdzdG9yZWlkGAkgASgJUgdzdG9yZWlkEhQKBWJ1c2lkGAogASgJUgVidXNpZBIiCg'
    'xhY2NvdW50X3V1aWQYCyABKAlSDGFjY291bnRfdXVpZBIcCgl2YWx1YXRpb24YDCABKAlSCXZh'
    'bHVhdGlvbhIcCgljcmVhdGVkYnkYDSABKAlSCWNyZWF0ZWRieRIfCgtwYXJ0X251bWJlchgOIA'
    'EoCVIKcGFydE51bWJlchIeCgpzYWxlc3ByaWNlGA8gASgBUgpzYWxlc3ByaWNlEiQKDXB1cmNo'
    'YXNlcHJpY2UYECABKAFSDXB1cmNoYXNlcHJpY2USFAoFbGltaXQYESABKAVSBWxpbWl0EhIKBG'
    'Rlc2MYEiABKAlSBGRlc2MSEAoDc2t1GBMgASgJUgNza3USHQoKY3JlYXRlZF9hdBgUIAEoCVIJ'
    'Y3JlYXRlZEF0Eh0KCnVwZGF0ZWRfYXQYFSABKAlSCXVwZGF0ZWRBdBIdCgpkZWxldGVkX2F0GB'
    'YgASgJUglkZWxldGVkQXQSFgoGc3RhdHVzGBggASgFUgZzdGF0dXMSDgoCaWQYGSABKAVSAmlk');

@$core.Deprecated('Use priceDescriptor instead')
const Price$json = {
  '1': 'Price',
  '2': [
    {'1': 'item_code', '3': 1, '4': 1, '5': 9, '10': 'itemCode'},
    {'1': 'salesprice', '3': 2, '4': 1, '5': 1, '10': 'salesprice'},
    {'1': 'purchaseprice', '3': 3, '4': 1, '5': 1, '10': 'purchaseprice'},
    {'1': 'storeid', '3': 4, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 5, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 6, '4': 1, '5': 5, '10': 'status'},
    {'1': 'createdby', '3': 7, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'created_at', '3': 13, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 14, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 15, '4': 1, '5': 9, '10': 'deletedAt'},
    {'1': 'id', '3': 90, '4': 1, '5': 5, '10': 'id'},
  ],
};

/// Descriptor for `Price`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List priceDescriptor = $convert.base64Decode(
    'CgVQcmljZRIbCglpdGVtX2NvZGUYASABKAlSCGl0ZW1Db2RlEh4KCnNhbGVzcHJpY2UYAiABKA'
    'FSCnNhbGVzcHJpY2USJAoNcHVyY2hhc2VwcmljZRgDIAEoAVINcHVyY2hhc2VwcmljZRIYCgdz'
    'dG9yZWlkGAQgASgJUgdzdG9yZWlkEhQKBWJ1c2lkGAUgASgJUgVidXNpZBIWCgZzdGF0dXMYBi'
    'ABKAVSBnN0YXR1cxIcCgljcmVhdGVkYnkYByABKAlSCWNyZWF0ZWRieRIdCgpjcmVhdGVkX2F0'
    'GA0gASgJUgljcmVhdGVkQXQSHQoKdXBkYXRlZF9hdBgOIAEoCVIJdXBkYXRlZEF0Eh0KCmRlbG'
    'V0ZWRfYXQYDyABKAlSCWRlbGV0ZWRBdBIOCgJpZBhaIAEoBVICaWQ=');
