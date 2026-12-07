// This is a generated file - do not edit.
//
// Generated from audit/v1/audit.proto.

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

@$core.Deprecated('Use auditLogDescriptor instead')
const AuditLog$json = {
  '1': 'AuditLog',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 3, '10': 'userId'},
    {'1': 'employee_id', '3': 4, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'module', '3': 5, '4': 1, '5': 9, '10': 'module'},
    {'1': 'action', '3': 6, '4': 1, '5': 9, '10': 'action'},
    {'1': 'auditable_type', '3': 7, '4': 1, '5': 9, '10': 'auditableType'},
    {'1': 'auditable_id', '3': 8, '4': 1, '5': 3, '10': 'auditableId'},
    {
      '1': 'old_values',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.payroll.audit.v1.AuditLog.OldValuesEntry',
      '10': 'oldValues'
    },
    {
      '1': 'new_values',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.payroll.audit.v1.AuditLog.NewValuesEntry',
      '10': 'newValues'
    },
    {'1': 'ip_address', '3': 11, '4': 1, '5': 9, '10': 'ipAddress'},
    {'1': 'source', '3': 12, '4': 1, '5': 9, '10': 'source'},
    {'1': 'created_at', '3': 13, '4': 1, '5': 9, '10': 'createdAt'},
  ],
  '3': [AuditLog_OldValuesEntry$json, AuditLog_NewValuesEntry$json],
};

@$core.Deprecated('Use auditLogDescriptor instead')
const AuditLog_OldValuesEntry$json = {
  '1': 'OldValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use auditLogDescriptor instead')
const AuditLog_NewValuesEntry$json = {
  '1': 'NewValuesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `AuditLog`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List auditLogDescriptor = $convert.base64Decode(
    'CghBdWRpdExvZxIOCgJpZBgBIAEoA1ICaWQSJwoPb3JnYW5pemF0aW9uX2lkGAIgASgDUg5vcm'
    'dhbml6YXRpb25JZBIXCgd1c2VyX2lkGAMgASgDUgZ1c2VySWQSHwoLZW1wbG95ZWVfaWQYBCAB'
    'KANSCmVtcGxveWVlSWQSFgoGbW9kdWxlGAUgASgJUgZtb2R1bGUSFgoGYWN0aW9uGAYgASgJUg'
    'ZhY3Rpb24SJQoOYXVkaXRhYmxlX3R5cGUYByABKAlSDWF1ZGl0YWJsZVR5cGUSIQoMYXVkaXRh'
    'YmxlX2lkGAggASgDUgthdWRpdGFibGVJZBJICgpvbGRfdmFsdWVzGAkgAygLMikucGF5cm9sbC'
    '5hdWRpdC52MS5BdWRpdExvZy5PbGRWYWx1ZXNFbnRyeVIJb2xkVmFsdWVzEkgKCm5ld192YWx1'
    'ZXMYCiADKAsyKS5wYXlyb2xsLmF1ZGl0LnYxLkF1ZGl0TG9nLk5ld1ZhbHVlc0VudHJ5UgluZX'
    'dWYWx1ZXMSHQoKaXBfYWRkcmVzcxgLIAEoCVIJaXBBZGRyZXNzEhYKBnNvdXJjZRgMIAEoCVIG'
    'c291cmNlEh0KCmNyZWF0ZWRfYXQYDSABKAlSCWNyZWF0ZWRBdBo8Cg5PbGRWYWx1ZXNFbnRyeR'
    'IQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgBGjwKDk5ld1ZhbHVl'
    'c0VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use approvalRequestDescriptor instead')
const ApprovalRequest$json = {
  '1': 'ApprovalRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'approvable_type', '3': 2, '4': 1, '5': 9, '10': 'approvableType'},
    {'1': 'approvable_id', '3': 3, '4': 1, '5': 3, '10': 'approvableId'},
    {'1': 'status', '3': 4, '4': 1, '5': 9, '10': 'status'},
    {'1': 'current_level', '3': 5, '4': 1, '5': 5, '10': 'currentLevel'},
    {'1': 'requested_by', '3': 6, '4': 1, '5': 3, '10': 'requestedBy'},
    {
      '1': 'actions',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.payroll.audit.v1.ApprovalAction',
      '10': 'actions'
    },
  ],
};

/// Descriptor for `ApprovalRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalRequestDescriptor = $convert.base64Decode(
    'Cg9BcHByb3ZhbFJlcXVlc3QSDgoCaWQYASABKANSAmlkEicKD2FwcHJvdmFibGVfdHlwZRgCIA'
    'EoCVIOYXBwcm92YWJsZVR5cGUSIwoNYXBwcm92YWJsZV9pZBgDIAEoA1IMYXBwcm92YWJsZUlk'
    'EhYKBnN0YXR1cxgEIAEoCVIGc3RhdHVzEiMKDWN1cnJlbnRfbGV2ZWwYBSABKAVSDGN1cnJlbn'
    'RMZXZlbBIhCgxyZXF1ZXN0ZWRfYnkYBiABKANSC3JlcXVlc3RlZEJ5EjoKB2FjdGlvbnMYByAD'
    'KAsyIC5wYXlyb2xsLmF1ZGl0LnYxLkFwcHJvdmFsQWN0aW9uUgdhY3Rpb25z');

@$core.Deprecated('Use approvalActionDescriptor instead')
const ApprovalAction$json = {
  '1': 'ApprovalAction',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'level', '3': 2, '4': 1, '5': 5, '10': 'level'},
    {'1': 'actor_id', '3': 3, '4': 1, '5': 3, '10': 'actorId'},
    {'1': 'action', '3': 4, '4': 1, '5': 9, '10': 'action'},
    {'1': 'comments', '3': 5, '4': 1, '5': 9, '10': 'comments'},
    {'1': 'acted_at', '3': 6, '4': 1, '5': 9, '10': 'actedAt'},
  ],
};

/// Descriptor for `ApprovalAction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List approvalActionDescriptor = $convert.base64Decode(
    'Cg5BcHByb3ZhbEFjdGlvbhIOCgJpZBgBIAEoA1ICaWQSFAoFbGV2ZWwYAiABKAVSBWxldmVsEh'
    'kKCGFjdG9yX2lkGAMgASgDUgdhY3RvcklkEhYKBmFjdGlvbhgEIAEoCVIGYWN0aW9uEhoKCGNv'
    'bW1lbnRzGAUgASgJUghjb21tZW50cxIZCghhY3RlZF9hdBgGIAEoCVIHYWN0ZWRBdA==');
