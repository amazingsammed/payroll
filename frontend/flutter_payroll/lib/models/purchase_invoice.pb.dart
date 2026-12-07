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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'purchase_invoice.pbenum.dart';

class PurchaseInvoiceValueP extends $pb.GeneratedMessage {
  factory PurchaseInvoiceValueP({
    $core.String? valueId,
    $core.String? accountUuid,
    $core.String? desc,
    $core.double? rate,
    $core.double? amount,
  }) {
    final result = create();
    if (valueId != null) result.valueId = valueId;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (desc != null) result.desc = desc;
    if (rate != null) result.rate = rate;
    if (amount != null) result.amount = amount;
    return result;
  }

  PurchaseInvoiceValueP._();

  factory PurchaseInvoiceValueP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PurchaseInvoiceValueP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurchaseInvoiceValueP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'value_id')
    ..aOS(2, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(3, _omitFieldNames ? '' : 'desc')
    ..aD(4, _omitFieldNames ? '' : 'rate')
    ..aD(5, _omitFieldNames ? '' : 'amount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceValueP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceValueP copyWith(
          void Function(PurchaseInvoiceValueP) updates) =>
      super.copyWith((message) => updates(message as PurchaseInvoiceValueP))
          as PurchaseInvoiceValueP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceValueP create() => PurchaseInvoiceValueP._();
  @$core.override
  PurchaseInvoiceValueP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceValueP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurchaseInvoiceValueP>(create);
  static PurchaseInvoiceValueP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get valueId => $_getSZ(0);
  @$pb.TagNumber(1)
  set valueId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValueId() => $_has(0);
  @$pb.TagNumber(1)
  void clearValueId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get accountUuid => $_getSZ(1);
  @$pb.TagNumber(2)
  set accountUuid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccountUuid() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccountUuid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get desc => $_getSZ(2);
  @$pb.TagNumber(3)
  set desc($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDesc() => $_has(2);
  @$pb.TagNumber(3)
  void clearDesc() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get rate => $_getN(3);
  @$pb.TagNumber(4)
  set rate($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRate() => $_has(3);
  @$pb.TagNumber(4)
  void clearRate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get amount => $_getN(4);
  @$pb.TagNumber(5)
  set amount($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAmount() => $_has(4);
  @$pb.TagNumber(5)
  void clearAmount() => $_clearField(5);
}

class PurchaseInvoiceAnalysisP extends $pb.GeneratedMessage {
  factory PurchaseInvoiceAnalysisP({
    $core.String? dimensionUuid,
    $core.String? text,
    $core.double? number,
    $core.String? date,
    $core.String? option,
  }) {
    final result = create();
    if (dimensionUuid != null) result.dimensionUuid = dimensionUuid;
    if (text != null) result.text = text;
    if (number != null) result.number = number;
    if (date != null) result.date = date;
    if (option != null) result.option = option;
    return result;
  }

  PurchaseInvoiceAnalysisP._();

  factory PurchaseInvoiceAnalysisP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PurchaseInvoiceAnalysisP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurchaseInvoiceAnalysisP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'dimension_uuid')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aD(3, _omitFieldNames ? '' : 'number')
    ..aOS(4, _omitFieldNames ? '' : 'date')
    ..aOS(5, _omitFieldNames ? '' : 'option')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceAnalysisP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceAnalysisP copyWith(
          void Function(PurchaseInvoiceAnalysisP) updates) =>
      super.copyWith((message) => updates(message as PurchaseInvoiceAnalysisP))
          as PurchaseInvoiceAnalysisP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceAnalysisP create() => PurchaseInvoiceAnalysisP._();
  @$core.override
  PurchaseInvoiceAnalysisP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceAnalysisP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurchaseInvoiceAnalysisP>(create);
  static PurchaseInvoiceAnalysisP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dimensionUuid => $_getSZ(0);
  @$pb.TagNumber(1)
  set dimensionUuid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDimensionUuid() => $_has(0);
  @$pb.TagNumber(1)
  void clearDimensionUuid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get number => $_getN(2);
  @$pb.TagNumber(3)
  set number($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get date => $_getSZ(3);
  @$pb.TagNumber(4)
  set date($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get option => $_getSZ(4);
  @$pb.TagNumber(5)
  set option($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearOption() => $_clearField(5);
}

class PurchaseInvoiceLineAnalysisP extends $pb.GeneratedMessage {
  factory PurchaseInvoiceLineAnalysisP({
    $core.String? dimensionUuid,
    $core.String? text,
    $core.double? number,
    $core.String? date,
    $core.String? option,
  }) {
    final result = create();
    if (dimensionUuid != null) result.dimensionUuid = dimensionUuid;
    if (text != null) result.text = text;
    if (number != null) result.number = number;
    if (date != null) result.date = date;
    if (option != null) result.option = option;
    return result;
  }

  PurchaseInvoiceLineAnalysisP._();

  factory PurchaseInvoiceLineAnalysisP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PurchaseInvoiceLineAnalysisP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurchaseInvoiceLineAnalysisP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'dimension_uuid')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aD(3, _omitFieldNames ? '' : 'number')
    ..aOS(4, _omitFieldNames ? '' : 'date')
    ..aOS(5, _omitFieldNames ? '' : 'option')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceLineAnalysisP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceLineAnalysisP copyWith(
          void Function(PurchaseInvoiceLineAnalysisP) updates) =>
      super.copyWith(
              (message) => updates(message as PurchaseInvoiceLineAnalysisP))
          as PurchaseInvoiceLineAnalysisP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceLineAnalysisP create() =>
      PurchaseInvoiceLineAnalysisP._();
  @$core.override
  PurchaseInvoiceLineAnalysisP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceLineAnalysisP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurchaseInvoiceLineAnalysisP>(create);
  static PurchaseInvoiceLineAnalysisP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dimensionUuid => $_getSZ(0);
  @$pb.TagNumber(1)
  set dimensionUuid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDimensionUuid() => $_has(0);
  @$pb.TagNumber(1)
  void clearDimensionUuid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get number => $_getN(2);
  @$pb.TagNumber(3)
  set number($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNumber() => $_has(2);
  @$pb.TagNumber(3)
  void clearNumber() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get date => $_getSZ(3);
  @$pb.TagNumber(4)
  set date($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearDate() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get option => $_getSZ(4);
  @$pb.TagNumber(5)
  set option($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearOption() => $_clearField(5);
}

class PurchaseInvoiceLineP extends $pb.GeneratedMessage {
  factory PurchaseInvoiceLineP({
    $fixnum.Int64? id,
    $core.String? desc,
    $core.String? itemUuid,
    $core.String? accountUuid,
    $core.double? quantity,
    $core.double? rate,
    $core.double? discount,
    $core.double? gross,
    $core.double? levies,
    $core.double? amount,
    $core.Iterable<PurchaseInvoiceValueP>? values,
    $core.Iterable<PurchaseInvoiceLineAnalysisP>? analysis,
    $core.String? unit,
    $fixnum.Int64? status,
    $fixnum.Int64? lineNumber,
    $core.String? busid,
    $core.String? storeid,
    $core.String? createdby,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (desc != null) result.desc = desc;
    if (itemUuid != null) result.itemUuid = itemUuid;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (quantity != null) result.quantity = quantity;
    if (rate != null) result.rate = rate;
    if (discount != null) result.discount = discount;
    if (gross != null) result.gross = gross;
    if (levies != null) result.levies = levies;
    if (amount != null) result.amount = amount;
    if (values != null) result.values.addAll(values);
    if (analysis != null) result.analysis.addAll(analysis);
    if (unit != null) result.unit = unit;
    if (status != null) result.status = status;
    if (lineNumber != null) result.lineNumber = lineNumber;
    if (busid != null) result.busid = busid;
    if (storeid != null) result.storeid = storeid;
    if (createdby != null) result.createdby = createdby;
    return result;
  }

  PurchaseInvoiceLineP._();

  factory PurchaseInvoiceLineP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PurchaseInvoiceLineP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurchaseInvoiceLineP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'desc')
    ..aOS(3, _omitFieldNames ? '' : 'item_uuid')
    ..aOS(4, _omitFieldNames ? '' : 'account_uuid')
    ..aD(5, _omitFieldNames ? '' : 'quantity')
    ..aD(6, _omitFieldNames ? '' : 'rate')
    ..aD(7, _omitFieldNames ? '' : 'discount')
    ..aD(8, _omitFieldNames ? '' : 'gross')
    ..aD(9, _omitFieldNames ? '' : 'levies')
    ..aD(10, _omitFieldNames ? '' : 'amount')
    ..pPM<PurchaseInvoiceValueP>(11, _omitFieldNames ? '' : 'values',
        subBuilder: PurchaseInvoiceValueP.create)
    ..pPM<PurchaseInvoiceLineAnalysisP>(12, _omitFieldNames ? '' : 'analysis',
        subBuilder: PurchaseInvoiceLineAnalysisP.create)
    ..aOS(13, _omitFieldNames ? '' : 'unit')
    ..aInt64(14, _omitFieldNames ? '' : 'status')
    ..aInt64(15, _omitFieldNames ? '' : 'line_number')
    ..aOS(16, _omitFieldNames ? '' : 'busid')
    ..aOS(17, _omitFieldNames ? '' : 'storeid')
    ..aOS(18, _omitFieldNames ? '' : 'createdby')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceLineP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceLineP copyWith(void Function(PurchaseInvoiceLineP) updates) =>
      super.copyWith((message) => updates(message as PurchaseInvoiceLineP))
          as PurchaseInvoiceLineP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceLineP create() => PurchaseInvoiceLineP._();
  @$core.override
  PurchaseInvoiceLineP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceLineP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurchaseInvoiceLineP>(create);
  static PurchaseInvoiceLineP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get desc => $_getSZ(1);
  @$pb.TagNumber(2)
  set desc($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDesc() => $_has(1);
  @$pb.TagNumber(2)
  void clearDesc() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get itemUuid => $_getSZ(2);
  @$pb.TagNumber(3)
  set itemUuid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasItemUuid() => $_has(2);
  @$pb.TagNumber(3)
  void clearItemUuid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get accountUuid => $_getSZ(3);
  @$pb.TagNumber(4)
  set accountUuid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountUuid() => $_has(3);
  @$pb.TagNumber(4)
  void clearAccountUuid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get quantity => $_getN(4);
  @$pb.TagNumber(5)
  set quantity($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasQuantity() => $_has(4);
  @$pb.TagNumber(5)
  void clearQuantity() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get rate => $_getN(5);
  @$pb.TagNumber(6)
  set rate($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasRate() => $_has(5);
  @$pb.TagNumber(6)
  void clearRate() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get discount => $_getN(6);
  @$pb.TagNumber(7)
  set discount($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDiscount() => $_has(6);
  @$pb.TagNumber(7)
  void clearDiscount() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get gross => $_getN(7);
  @$pb.TagNumber(8)
  set gross($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasGross() => $_has(7);
  @$pb.TagNumber(8)
  void clearGross() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get levies => $_getN(8);
  @$pb.TagNumber(9)
  set levies($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLevies() => $_has(8);
  @$pb.TagNumber(9)
  void clearLevies() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get amount => $_getN(9);
  @$pb.TagNumber(10)
  set amount($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAmount() => $_has(9);
  @$pb.TagNumber(10)
  void clearAmount() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<PurchaseInvoiceValueP> get values => $_getList(10);

  @$pb.TagNumber(12)
  $pb.PbList<PurchaseInvoiceLineAnalysisP> get analysis => $_getList(11);

  @$pb.TagNumber(13)
  $core.String get unit => $_getSZ(12);
  @$pb.TagNumber(13)
  set unit($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasUnit() => $_has(12);
  @$pb.TagNumber(13)
  void clearUnit() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get status => $_getI64(13);
  @$pb.TagNumber(14)
  set status($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasStatus() => $_has(13);
  @$pb.TagNumber(14)
  void clearStatus() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get lineNumber => $_getI64(14);
  @$pb.TagNumber(15)
  set lineNumber($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(15)
  $core.bool hasLineNumber() => $_has(14);
  @$pb.TagNumber(15)
  void clearLineNumber() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get busid => $_getSZ(15);
  @$pb.TagNumber(16)
  set busid($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasBusid() => $_has(15);
  @$pb.TagNumber(16)
  void clearBusid() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get storeid => $_getSZ(16);
  @$pb.TagNumber(17)
  set storeid($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasStoreid() => $_has(16);
  @$pb.TagNumber(17)
  void clearStoreid() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get createdby => $_getSZ(17);
  @$pb.TagNumber(18)
  set createdby($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasCreatedby() => $_has(17);
  @$pb.TagNumber(18)
  void clearCreatedby() => $_clearField(18);
}

class PurchaseInvoiceP extends $pb.GeneratedMessage {
  factory PurchaseInvoiceP({
    $fixnum.Int64? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $fixnum.Int64? number,
    $core.String? invoiceNumber,
    $core.String? supplierName,
    $core.String? supplierUuid,
    $core.String? phone,
    $core.String? accountUuid,
    $core.String? storeid,
    $core.String? type,
    $core.Iterable<PurchaseInvoiceLineP>? lines,
    $core.Iterable<PurchaseInvoiceAnalysisP>? analysis,
    $core.String? purchaseOrderId,
    $core.String? currency,
    $core.double? amount,
    $core.double? amountPaid,
    $core.double? balanceDue,
    $core.String? reference,
    $core.String? billingAddress,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? source,
    $core.String? dueDate,
    $core.String? postingStatus,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (desc != null) result.desc = desc;
    if (number != null) result.number = number;
    if (invoiceNumber != null) result.invoiceNumber = invoiceNumber;
    if (supplierName != null) result.supplierName = supplierName;
    if (supplierUuid != null) result.supplierUuid = supplierUuid;
    if (phone != null) result.phone = phone;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (storeid != null) result.storeid = storeid;
    if (type != null) result.type = type;
    if (lines != null) result.lines.addAll(lines);
    if (analysis != null) result.analysis.addAll(analysis);
    if (purchaseOrderId != null) result.purchaseOrderId = purchaseOrderId;
    if (currency != null) result.currency = currency;
    if (amount != null) result.amount = amount;
    if (amountPaid != null) result.amountPaid = amountPaid;
    if (balanceDue != null) result.balanceDue = balanceDue;
    if (reference != null) result.reference = reference;
    if (billingAddress != null) result.billingAddress = billingAddress;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (source != null) result.source = source;
    if (dueDate != null) result.dueDate = dueDate;
    if (postingStatus != null) result.postingStatus = postingStatus;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    return result;
  }

  PurchaseInvoiceP._();

  factory PurchaseInvoiceP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PurchaseInvoiceP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PurchaseInvoiceP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aInt64(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'invoice_number')
    ..aOS(7, _omitFieldNames ? '' : 'supplier_name')
    ..aOS(8, _omitFieldNames ? '' : 'supplier_uuid')
    ..aOS(9, _omitFieldNames ? '' : 'phone')
    ..aOS(10, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(11, _omitFieldNames ? '' : 'storeid')
    ..aOS(12, _omitFieldNames ? '' : 'type')
    ..pPM<PurchaseInvoiceLineP>(13, _omitFieldNames ? '' : 'lines',
        subBuilder: PurchaseInvoiceLineP.create)
    ..pPM<PurchaseInvoiceAnalysisP>(14, _omitFieldNames ? '' : 'analysis',
        subBuilder: PurchaseInvoiceAnalysisP.create)
    ..aOS(15, _omitFieldNames ? '' : 'purchase_order_id')
    ..aOS(16, _omitFieldNames ? '' : 'currency')
    ..aD(17, _omitFieldNames ? '' : 'amount')
    ..aD(18, _omitFieldNames ? '' : 'amount_paid')
    ..aD(19, _omitFieldNames ? '' : 'balanceDue')
    ..aOS(20, _omitFieldNames ? '' : 'reference')
    ..aOS(21, _omitFieldNames ? '' : 'billingAddress')
    ..aOS(22, _omitFieldNames ? '' : 'createdby')
    ..aOS(23, _omitFieldNames ? '' : 'busid')
    ..aI(24, _omitFieldNames ? '' : 'status')
    ..aOS(25, _omitFieldNames ? '' : 'source')
    ..aOS(26, _omitFieldNames ? '' : 'dueDate')
    ..aOS(27, _omitFieldNames ? '' : 'postingStatus')
    ..aOS(28, _omitFieldNames ? '' : 'createdAt')
    ..aOS(29, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(30, _omitFieldNames ? '' : 'deletedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PurchaseInvoiceP copyWith(void Function(PurchaseInvoiceP) updates) =>
      super.copyWith((message) => updates(message as PurchaseInvoiceP))
          as PurchaseInvoiceP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceP create() => PurchaseInvoiceP._();
  @$core.override
  PurchaseInvoiceP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PurchaseInvoiceP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PurchaseInvoiceP>(create);
  static PurchaseInvoiceP? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uuid => $_getSZ(1);
  @$pb.TagNumber(2)
  set uuid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUuid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUuid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get date => $_getSZ(2);
  @$pb.TagNumber(3)
  set date($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get desc => $_getSZ(3);
  @$pb.TagNumber(4)
  set desc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDesc() => $_has(3);
  @$pb.TagNumber(4)
  void clearDesc() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get number => $_getI64(4);
  @$pb.TagNumber(5)
  set number($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNumber() => $_has(4);
  @$pb.TagNumber(5)
  void clearNumber() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get invoiceNumber => $_getSZ(5);
  @$pb.TagNumber(6)
  set invoiceNumber($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInvoiceNumber() => $_has(5);
  @$pb.TagNumber(6)
  void clearInvoiceNumber() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get supplierName => $_getSZ(6);
  @$pb.TagNumber(7)
  set supplierName($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSupplierName() => $_has(6);
  @$pb.TagNumber(7)
  void clearSupplierName() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get supplierUuid => $_getSZ(7);
  @$pb.TagNumber(8)
  set supplierUuid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupplierUuid() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupplierUuid() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get phone => $_getSZ(8);
  @$pb.TagNumber(9)
  set phone($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPhone() => $_has(8);
  @$pb.TagNumber(9)
  void clearPhone() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get accountUuid => $_getSZ(9);
  @$pb.TagNumber(10)
  set accountUuid($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAccountUuid() => $_has(9);
  @$pb.TagNumber(10)
  void clearAccountUuid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get storeid => $_getSZ(10);
  @$pb.TagNumber(11)
  set storeid($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasStoreid() => $_has(10);
  @$pb.TagNumber(11)
  void clearStoreid() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get type => $_getSZ(11);
  @$pb.TagNumber(12)
  set type($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasType() => $_has(11);
  @$pb.TagNumber(12)
  void clearType() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<PurchaseInvoiceLineP> get lines => $_getList(12);

  @$pb.TagNumber(14)
  $pb.PbList<PurchaseInvoiceAnalysisP> get analysis => $_getList(13);

  @$pb.TagNumber(15)
  $core.String get purchaseOrderId => $_getSZ(14);
  @$pb.TagNumber(15)
  set purchaseOrderId($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasPurchaseOrderId() => $_has(14);
  @$pb.TagNumber(15)
  void clearPurchaseOrderId() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get currency => $_getSZ(15);
  @$pb.TagNumber(16)
  set currency($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasCurrency() => $_has(15);
  @$pb.TagNumber(16)
  void clearCurrency() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.double get amount => $_getN(16);
  @$pb.TagNumber(17)
  set amount($core.double value) => $_setDouble(16, value);
  @$pb.TagNumber(17)
  $core.bool hasAmount() => $_has(16);
  @$pb.TagNumber(17)
  void clearAmount() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.double get amountPaid => $_getN(17);
  @$pb.TagNumber(18)
  set amountPaid($core.double value) => $_setDouble(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAmountPaid() => $_has(17);
  @$pb.TagNumber(18)
  void clearAmountPaid() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.double get balanceDue => $_getN(18);
  @$pb.TagNumber(19)
  set balanceDue($core.double value) => $_setDouble(18, value);
  @$pb.TagNumber(19)
  $core.bool hasBalanceDue() => $_has(18);
  @$pb.TagNumber(19)
  void clearBalanceDue() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get reference => $_getSZ(19);
  @$pb.TagNumber(20)
  set reference($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasReference() => $_has(19);
  @$pb.TagNumber(20)
  void clearReference() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get billingAddress => $_getSZ(20);
  @$pb.TagNumber(21)
  set billingAddress($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasBillingAddress() => $_has(20);
  @$pb.TagNumber(21)
  void clearBillingAddress() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get createdby => $_getSZ(21);
  @$pb.TagNumber(22)
  set createdby($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasCreatedby() => $_has(21);
  @$pb.TagNumber(22)
  void clearCreatedby() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get busid => $_getSZ(22);
  @$pb.TagNumber(23)
  set busid($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasBusid() => $_has(22);
  @$pb.TagNumber(23)
  void clearBusid() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.int get status => $_getIZ(23);
  @$pb.TagNumber(24)
  set status($core.int value) => $_setSignedInt32(23, value);
  @$pb.TagNumber(24)
  $core.bool hasStatus() => $_has(23);
  @$pb.TagNumber(24)
  void clearStatus() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get source => $_getSZ(24);
  @$pb.TagNumber(25)
  set source($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSource() => $_has(24);
  @$pb.TagNumber(25)
  void clearSource() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get dueDate => $_getSZ(25);
  @$pb.TagNumber(26)
  set dueDate($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasDueDate() => $_has(25);
  @$pb.TagNumber(26)
  void clearDueDate() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.String get postingStatus => $_getSZ(26);
  @$pb.TagNumber(27)
  set postingStatus($core.String value) => $_setString(26, value);
  @$pb.TagNumber(27)
  $core.bool hasPostingStatus() => $_has(26);
  @$pb.TagNumber(27)
  void clearPostingStatus() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.String get createdAt => $_getSZ(27);
  @$pb.TagNumber(28)
  set createdAt($core.String value) => $_setString(27, value);
  @$pb.TagNumber(28)
  $core.bool hasCreatedAt() => $_has(27);
  @$pb.TagNumber(28)
  void clearCreatedAt() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.String get updatedAt => $_getSZ(28);
  @$pb.TagNumber(29)
  set updatedAt($core.String value) => $_setString(28, value);
  @$pb.TagNumber(29)
  $core.bool hasUpdatedAt() => $_has(28);
  @$pb.TagNumber(29)
  void clearUpdatedAt() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.String get deletedAt => $_getSZ(29);
  @$pb.TagNumber(30)
  set deletedAt($core.String value) => $_setString(29, value);
  @$pb.TagNumber(30)
  $core.bool hasDeletedAt() => $_has(29);
  @$pb.TagNumber(30)
  void clearDeletedAt() => $_clearField(30);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
