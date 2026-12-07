// This is a generated file - do not edit.
//
// Generated from purchase_invoice.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PurchaseInvoiceStatus extends $pb.ProtobufEnum {
  static const PurchaseInvoiceStatus PURCHASE_INVOICE_STATUS_UNSPECIFIED =
      PurchaseInvoiceStatus._(
          0, _omitEnumNames ? '' : 'PURCHASE_INVOICE_STATUS_UNSPECIFIED');
  static const PurchaseInvoiceStatus PURCHASE_INVOICE_STATUS_DRAFT =
      PurchaseInvoiceStatus._(
          1, _omitEnumNames ? '' : 'PURCHASE_INVOICE_STATUS_DRAFT');
  static const PurchaseInvoiceStatus PURCHASE_INVOICE_STATUS_ACTIVE =
      PurchaseInvoiceStatus._(
          2, _omitEnumNames ? '' : 'PURCHASE_INVOICE_STATUS_ACTIVE');
  static const PurchaseInvoiceStatus PURCHASE_INVOICE_STATUS_CANCELLED =
      PurchaseInvoiceStatus._(
          3, _omitEnumNames ? '' : 'PURCHASE_INVOICE_STATUS_CANCELLED');
  static const PurchaseInvoiceStatus PURCHASE_INVOICE_STATUS_VOID =
      PurchaseInvoiceStatus._(
          4, _omitEnumNames ? '' : 'PURCHASE_INVOICE_STATUS_VOID');

  static const $core.List<PurchaseInvoiceStatus> values =
      <PurchaseInvoiceStatus>[
    PURCHASE_INVOICE_STATUS_UNSPECIFIED,
    PURCHASE_INVOICE_STATUS_DRAFT,
    PURCHASE_INVOICE_STATUS_ACTIVE,
    PURCHASE_INVOICE_STATUS_CANCELLED,
    PURCHASE_INVOICE_STATUS_VOID,
  ];

  static final $core.List<PurchaseInvoiceStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PurchaseInvoiceStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PurchaseInvoiceStatus._(super.value, super.name);
}

class PurchaseInvoicePostingStatus extends $pb.ProtobufEnum {
  static const PurchaseInvoicePostingStatus
      PURCHASE_INVOICE_POSTING_STATUS_UNSPECIFIED =
      PurchaseInvoicePostingStatus._(0,
          _omitEnumNames ? '' : 'PURCHASE_INVOICE_POSTING_STATUS_UNSPECIFIED');
  static const PurchaseInvoicePostingStatus
      PURCHASE_INVOICE_POSTING_STATUS_NOT_POSTED =
      PurchaseInvoicePostingStatus._(1,
          _omitEnumNames ? '' : 'PURCHASE_INVOICE_POSTING_STATUS_NOT_POSTED');
  static const PurchaseInvoicePostingStatus
      PURCHASE_INVOICE_POSTING_STATUS_POSTED = PurchaseInvoicePostingStatus._(
          2, _omitEnumNames ? '' : 'PURCHASE_INVOICE_POSTING_STATUS_POSTED');
  static const PurchaseInvoicePostingStatus
      PURCHASE_INVOICE_POSTING_STATUS_REVERSED = PurchaseInvoicePostingStatus._(
          3, _omitEnumNames ? '' : 'PURCHASE_INVOICE_POSTING_STATUS_REVERSED');

  static const $core.List<PurchaseInvoicePostingStatus> values =
      <PurchaseInvoicePostingStatus>[
    PURCHASE_INVOICE_POSTING_STATUS_UNSPECIFIED,
    PURCHASE_INVOICE_POSTING_STATUS_NOT_POSTED,
    PURCHASE_INVOICE_POSTING_STATUS_POSTED,
    PURCHASE_INVOICE_POSTING_STATUS_REVERSED,
  ];

  static final $core.List<PurchaseInvoicePostingStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PurchaseInvoicePostingStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PurchaseInvoicePostingStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
