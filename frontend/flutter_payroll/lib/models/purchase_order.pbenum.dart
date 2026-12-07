// This is a generated file - do not edit.
//
// Generated from purchase_order.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PurchaseOrderStatus extends $pb.ProtobufEnum {
  static const PurchaseOrderStatus PURCHASE_ORDER_STATUS_UNSPECIFIED =
      PurchaseOrderStatus._(
          0, _omitEnumNames ? '' : 'PURCHASE_ORDER_STATUS_UNSPECIFIED');
  static const PurchaseOrderStatus PURCHASE_ORDER_STATUS_DRAFT =
      PurchaseOrderStatus._(
          1, _omitEnumNames ? '' : 'PURCHASE_ORDER_STATUS_DRAFT');
  static const PurchaseOrderStatus PURCHASE_ORDER_STATUS_ACTIVE =
      PurchaseOrderStatus._(
          2, _omitEnumNames ? '' : 'PURCHASE_ORDER_STATUS_ACTIVE');
  static const PurchaseOrderStatus PURCHASE_ORDER_STATUS_CANCELLED =
      PurchaseOrderStatus._(
          3, _omitEnumNames ? '' : 'PURCHASE_ORDER_STATUS_CANCELLED');
  static const PurchaseOrderStatus PURCHASE_ORDER_STATUS_VOID =
      PurchaseOrderStatus._(
          4, _omitEnumNames ? '' : 'PURCHASE_ORDER_STATUS_VOID');

  static const $core.List<PurchaseOrderStatus> values = <PurchaseOrderStatus>[
    PURCHASE_ORDER_STATUS_UNSPECIFIED,
    PURCHASE_ORDER_STATUS_DRAFT,
    PURCHASE_ORDER_STATUS_ACTIVE,
    PURCHASE_ORDER_STATUS_CANCELLED,
    PURCHASE_ORDER_STATUS_VOID,
  ];

  static final $core.List<PurchaseOrderStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PurchaseOrderStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PurchaseOrderStatus._(super.value, super.name);
}

class PurchaseOrderPostingStatus extends $pb.ProtobufEnum {
  static const PurchaseOrderPostingStatus
      PURCHASE_ORDER_POSTING_STATUS_UNSPECIFIED = PurchaseOrderPostingStatus._(
          0, _omitEnumNames ? '' : 'PURCHASE_ORDER_POSTING_STATUS_UNSPECIFIED');
  static const PurchaseOrderPostingStatus
      PURCHASE_ORDER_POSTING_STATUS_NOT_POSTED = PurchaseOrderPostingStatus._(
          1, _omitEnumNames ? '' : 'PURCHASE_ORDER_POSTING_STATUS_NOT_POSTED');
  static const PurchaseOrderPostingStatus PURCHASE_ORDER_POSTING_STATUS_POSTED =
      PurchaseOrderPostingStatus._(
          2, _omitEnumNames ? '' : 'PURCHASE_ORDER_POSTING_STATUS_POSTED');
  static const PurchaseOrderPostingStatus
      PURCHASE_ORDER_POSTING_STATUS_REVERSED = PurchaseOrderPostingStatus._(
          3, _omitEnumNames ? '' : 'PURCHASE_ORDER_POSTING_STATUS_REVERSED');

  static const $core.List<PurchaseOrderPostingStatus> values =
      <PurchaseOrderPostingStatus>[
    PURCHASE_ORDER_POSTING_STATUS_UNSPECIFIED,
    PURCHASE_ORDER_POSTING_STATUS_NOT_POSTED,
    PURCHASE_ORDER_POSTING_STATUS_POSTED,
    PURCHASE_ORDER_POSTING_STATUS_REVERSED,
  ];

  static final $core.List<PurchaseOrderPostingStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PurchaseOrderPostingStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PurchaseOrderPostingStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
