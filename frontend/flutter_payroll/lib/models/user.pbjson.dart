// This is a generated file - do not edit.
//
// Generated from user.proto.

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

@$core.Deprecated('Use userPDescriptor instead')
const UserP$json = {
  '1': 'UserP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'email', '3': 4, '4': 1, '5': 9, '10': 'email'},
    {'1': 'password', '3': 5, '4': 1, '5': 9, '10': 'password'},
    {'1': 'imageurl', '3': 6, '4': 1, '5': 9, '10': 'imageurl'},
    {'1': 'phone', '3': 7, '4': 1, '5': 9, '10': 'phone'},
    {'1': 'type', '3': 8, '4': 1, '5': 9, '10': 'type'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 10, '4': 1, '5': 9, '10': 'busid'},
    {'1': 'status', '3': 11, '4': 1, '5': 5, '10': 'status'},
    {'1': 'createdby', '3': 12, '4': 1, '5': 9, '10': 'createdby'},
    {'1': 'created_at', '3': 13, '4': 1, '5': 9, '10': 'createdAt'},
    {'1': 'updated_at', '3': 14, '4': 1, '5': 9, '10': 'updatedAt'},
    {'1': 'deleted_at', '3': 15, '4': 1, '5': 9, '10': 'deletedAt'},
    {'1': 'edited_by', '3': 16, '4': 1, '5': 9, '10': 'editedBy'},
    {'1': 'oldpassword', '3': 17, '4': 1, '5': 9, '10': 'oldpassword'},
    {'1': 'newpassword', '3': 20, '4': 1, '5': 9, '10': 'newpassword'},
    {'1': 'permissions', '3': 18, '4': 3, '5': 9, '10': 'permissions'},
    {'1': 'roles', '3': 19, '4': 3, '5': 9, '10': 'roles'},
  ],
};

/// Descriptor for `UserP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userPDescriptor = $convert.base64Decode(
    'CgVVc2VyUBIOCgJpZBgBIAEoBFICaWQSFgoGdXNlcmlkGAIgASgJUgZ1c2VyaWQSEgoEbmFtZR'
    'gDIAEoCVIEbmFtZRIUCgVlbWFpbBgEIAEoCVIFZW1haWwSGgoIcGFzc3dvcmQYBSABKAlSCHBh'
    'c3N3b3JkEhoKCGltYWdldXJsGAYgASgJUghpbWFnZXVybBIUCgVwaG9uZRgHIAEoCVIFcGhvbm'
    'USEgoEdHlwZRgIIAEoCVIEdHlwZRIYCgdzdG9yZWlkGAkgASgJUgdzdG9yZWlkEhQKBWJ1c2lk'
    'GAogASgJUgVidXNpZBIWCgZzdGF0dXMYCyABKAVSBnN0YXR1cxIcCgljcmVhdGVkYnkYDCABKA'
    'lSCWNyZWF0ZWRieRIdCgpjcmVhdGVkX2F0GA0gASgJUgljcmVhdGVkQXQSHQoKdXBkYXRlZF9h'
    'dBgOIAEoCVIJdXBkYXRlZEF0Eh0KCmRlbGV0ZWRfYXQYDyABKAlSCWRlbGV0ZWRBdBIbCgllZG'
    'l0ZWRfYnkYECABKAlSCGVkaXRlZEJ5EiAKC29sZHBhc3N3b3JkGBEgASgJUgtvbGRwYXNzd29y'
    'ZBIgCgtuZXdwYXNzd29yZBgUIAEoCVILbmV3cGFzc3dvcmQSIAoLcGVybWlzc2lvbnMYEiADKA'
    'lSC3Blcm1pc3Npb25zEhQKBXJvbGVzGBMgAygJUgVyb2xlcw==');

@$core.Deprecated('Use rolesPDescriptor instead')
const RolesP$json = {
  '1': 'RolesP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'guard_name', '3': 4, '4': 1, '5': 9, '10': 'guardName'},
    {'1': 'permissions', '3': 5, '4': 3, '5': 9, '10': 'permissions'},
  ],
};

/// Descriptor for `RolesP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rolesPDescriptor = $convert.base64Decode(
    'CgZSb2xlc1ASDgoCaWQYASABKARSAmlkEhYKBnVzZXJpZBgCIAEoCVIGdXNlcmlkEhIKBG5hbW'
    'UYAyABKAlSBG5hbWUSHQoKZ3VhcmRfbmFtZRgEIAEoCVIJZ3VhcmROYW1lEiAKC3Blcm1pc3Np'
    'b25zGAUgAygJUgtwZXJtaXNzaW9ucw==');

@$core.Deprecated('Use permissionPDescriptor instead')
const PermissionP$json = {
  '1': 'PermissionP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'guard_name', '3': 4, '4': 1, '5': 9, '10': 'guardName'},
    {'1': 'module_id', '3': 5, '4': 1, '5': 9, '10': 'moduleId'},
  ],
};

/// Descriptor for `PermissionP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List permissionPDescriptor = $convert.base64Decode(
    'CgtQZXJtaXNzaW9uUBIOCgJpZBgBIAEoBFICaWQSFgoGdXNlcmlkGAIgASgJUgZ1c2VyaWQSEg'
    'oEbmFtZRgDIAEoCVIEbmFtZRIdCgpndWFyZF9uYW1lGAQgASgJUglndWFyZE5hbWUSGwoJbW9k'
    'dWxlX2lkGAUgASgJUghtb2R1bGVJZA==');

@$core.Deprecated('Use modulesPDescriptor instead')
const ModulesP$json = {
  '1': 'ModulesP',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 4, '10': 'id'},
    {'1': 'userid', '3': 2, '4': 1, '5': 9, '10': 'userid'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'slug', '3': 4, '4': 1, '5': 9, '10': 'slug'},
    {'1': 'desc', '3': 5, '4': 1, '5': 9, '10': 'desc'},
    {'1': 'storeid', '3': 9, '4': 1, '5': 9, '10': 'storeid'},
    {'1': 'busid', '3': 10, '4': 1, '5': 9, '10': 'busid'},
  ],
};

/// Descriptor for `ModulesP`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modulesPDescriptor = $convert.base64Decode(
    'CghNb2R1bGVzUBIOCgJpZBgBIAEoBFICaWQSFgoGdXNlcmlkGAIgASgJUgZ1c2VyaWQSEgoEbm'
    'FtZRgDIAEoCVIEbmFtZRISCgRzbHVnGAQgASgJUgRzbHVnEhIKBGRlc2MYBSABKAlSBGRlc2MS'
    'GAoHc3RvcmVpZBgJIAEoCVIHc3RvcmVpZBIUCgVidXNpZBgKIAEoCVIFYnVzaWQ=');
