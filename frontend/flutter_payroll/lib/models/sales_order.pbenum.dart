// This is a generated file - do not edit.
//
// Generated from sales_order.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class SalesOrderStatus extends $pb.ProtobufEnum {
  static const SalesOrderStatus SALES_ORDER_STATUS_UNSPECIFIED =
      SalesOrderStatus._(
          0, _omitEnumNames ? '' : 'SALES_ORDER_STATUS_UNSPECIFIED');
  static const SalesOrderStatus SALES_ORDER_STATUS_DRAFT =
      SalesOrderStatus._(1, _omitEnumNames ? '' : 'SALES_ORDER_STATUS_DRAFT');
  static const SalesOrderStatus SALES_ORDER_STATUS_ACTIVE =
      SalesOrderStatus._(2, _omitEnumNames ? '' : 'SALES_ORDER_STATUS_ACTIVE');
  static const SalesOrderStatus SALES_ORDER_STATUS_CANCELLED =
      SalesOrderStatus._(
          3, _omitEnumNames ? '' : 'SALES_ORDER_STATUS_CANCELLED');
  static const SalesOrderStatus SALES_ORDER_STATUS_VOID =
      SalesOrderStatus._(4, _omitEnumNames ? '' : 'SALES_ORDER_STATUS_VOID');

  static const $core.List<SalesOrderStatus> values = <SalesOrderStatus>[
    SALES_ORDER_STATUS_UNSPECIFIED,
    SALES_ORDER_STATUS_DRAFT,
    SALES_ORDER_STATUS_ACTIVE,
    SALES_ORDER_STATUS_CANCELLED,
    SALES_ORDER_STATUS_VOID,
  ];

  static final $core.List<SalesOrderStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SalesOrderStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SalesOrderStatus._(super.value, super.name);
}

class SalesOrderPostingStatus extends $pb.ProtobufEnum {
  static const SalesOrderPostingStatus SALES_ORDER_POSTING_STATUS_UNSPECIFIED =
      SalesOrderPostingStatus._(
          0, _omitEnumNames ? '' : 'SALES_ORDER_POSTING_STATUS_UNSPECIFIED');
  static const SalesOrderPostingStatus SALES_ORDER_POSTING_STATUS_NOT_POSTED =
      SalesOrderPostingStatus._(
          1, _omitEnumNames ? '' : 'SALES_ORDER_POSTING_STATUS_NOT_POSTED');
  static const SalesOrderPostingStatus SALES_ORDER_POSTING_STATUS_POSTED =
      SalesOrderPostingStatus._(
          2, _omitEnumNames ? '' : 'SALES_ORDER_POSTING_STATUS_POSTED');
  static const SalesOrderPostingStatus SALES_ORDER_POSTING_STATUS_REVERSED =
      SalesOrderPostingStatus._(
          3, _omitEnumNames ? '' : 'SALES_ORDER_POSTING_STATUS_REVERSED');

  static const $core.List<SalesOrderPostingStatus> values =
      <SalesOrderPostingStatus>[
    SALES_ORDER_POSTING_STATUS_UNSPECIFIED,
    SALES_ORDER_POSTING_STATUS_NOT_POSTED,
    SALES_ORDER_POSTING_STATUS_POSTED,
    SALES_ORDER_POSTING_STATUS_REVERSED,
  ];

  static final $core.List<SalesOrderPostingStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SalesOrderPostingStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SalesOrderPostingStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
