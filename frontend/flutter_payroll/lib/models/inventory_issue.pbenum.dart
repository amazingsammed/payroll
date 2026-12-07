// This is a generated file - do not edit.
//
// Generated from inventory_issue.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class InventoryIssueTypeP extends $pb.ProtobufEnum {
  static const InventoryIssueTypeP INVENTORY_ISSUE_UNSPECIFIED =
      InventoryIssueTypeP._(
          0, _omitEnumNames ? '' : 'INVENTORY_ISSUE_UNSPECIFIED');
  static const InventoryIssueTypeP INVENTORY_ISSUE_CONSUMPTION =
      InventoryIssueTypeP._(
          1, _omitEnumNames ? '' : 'INVENTORY_ISSUE_CONSUMPTION');
  static const InventoryIssueTypeP INVENTORY_ISSUE_TRANSFER =
      InventoryIssueTypeP._(
          2, _omitEnumNames ? '' : 'INVENTORY_ISSUE_TRANSFER');
  static const InventoryIssueTypeP INVENTORY_ISSUE_WRITE_OFF =
      InventoryIssueTypeP._(
          3, _omitEnumNames ? '' : 'INVENTORY_ISSUE_WRITE_OFF');
  static const InventoryIssueTypeP INVENTORY_ISSUE_RETURN =
      InventoryIssueTypeP._(4, _omitEnumNames ? '' : 'INVENTORY_ISSUE_RETURN');

  static const $core.List<InventoryIssueTypeP> values = <InventoryIssueTypeP>[
    INVENTORY_ISSUE_UNSPECIFIED,
    INVENTORY_ISSUE_CONSUMPTION,
    INVENTORY_ISSUE_TRANSFER,
    INVENTORY_ISSUE_WRITE_OFF,
    INVENTORY_ISSUE_RETURN,
  ];

  static final $core.List<InventoryIssueTypeP?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static InventoryIssueTypeP? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InventoryIssueTypeP._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
