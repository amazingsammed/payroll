// This is a generated file - do not edit.
//
// Generated from sales_invoice.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class SalesInvoiceStatus extends $pb.ProtobufEnum {
  static const SalesInvoiceStatus INVOICE_STATUS_UNSPECIFIED =
      SalesInvoiceStatus._(
          0, _omitEnumNames ? '' : 'INVOICE_STATUS_UNSPECIFIED');
  static const SalesInvoiceStatus INVOICE_STATUS_DRAFT =
      SalesInvoiceStatus._(1, _omitEnumNames ? '' : 'INVOICE_STATUS_DRAFT');
  static const SalesInvoiceStatus INVOICE_STATUS_ACTIVE =
      SalesInvoiceStatus._(2, _omitEnumNames ? '' : 'INVOICE_STATUS_ACTIVE');
  static const SalesInvoiceStatus INVOICE_STATUS_CANCELLED =
      SalesInvoiceStatus._(3, _omitEnumNames ? '' : 'INVOICE_STATUS_CANCELLED');
  static const SalesInvoiceStatus INVOICE_STATUS_VOID =
      SalesInvoiceStatus._(4, _omitEnumNames ? '' : 'INVOICE_STATUS_VOID');

  static const $core.List<SalesInvoiceStatus> values = <SalesInvoiceStatus>[
    INVOICE_STATUS_UNSPECIFIED,
    INVOICE_STATUS_DRAFT,
    INVOICE_STATUS_ACTIVE,
    INVOICE_STATUS_CANCELLED,
    INVOICE_STATUS_VOID,
  ];

  static final $core.List<SalesInvoiceStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SalesInvoiceStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SalesInvoiceStatus._(super.value, super.name);
}

class SalesInvoicePostingStatus extends $pb.ProtobufEnum {
  static const SalesInvoicePostingStatus POSTING_STATUS_UNSPECIFIED =
      SalesInvoicePostingStatus._(
          0, _omitEnumNames ? '' : 'POSTING_STATUS_UNSPECIFIED');
  static const SalesInvoicePostingStatus POSTING_STATUS_NOT_POSTED =
      SalesInvoicePostingStatus._(
          1, _omitEnumNames ? '' : 'POSTING_STATUS_NOT_POSTED');
  static const SalesInvoicePostingStatus POSTING_STATUS_POSTED =
      SalesInvoicePostingStatus._(
          2, _omitEnumNames ? '' : 'POSTING_STATUS_POSTED');
  static const SalesInvoicePostingStatus POSTING_STATUS_REVERSED =
      SalesInvoicePostingStatus._(
          3, _omitEnumNames ? '' : 'POSTING_STATUS_REVERSED');

  static const $core.List<SalesInvoicePostingStatus> values =
      <SalesInvoicePostingStatus>[
    POSTING_STATUS_UNSPECIFIED,
    POSTING_STATUS_NOT_POSTED,
    POSTING_STATUS_POSTED,
    POSTING_STATUS_REVERSED,
  ];

  static final $core.List<SalesInvoicePostingStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SalesInvoicePostingStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SalesInvoicePostingStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
