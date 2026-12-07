// This is a generated file - do not edit.
//
// Generated from inventory_receipt.proto.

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

class InventoryReceiptValueP extends $pb.GeneratedMessage {
  factory InventoryReceiptValueP({
    $core.String? line,
    $core.String? valueId,
    $core.String? accountUuid,
    $core.String? desc,
    $core.double? rate,
    $core.double? amount,
  }) {
    final result = create();
    if (line != null) result.line = line;
    if (valueId != null) result.valueId = valueId;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (desc != null) result.desc = desc;
    if (rate != null) result.rate = rate;
    if (amount != null) result.amount = amount;
    return result;
  }

  InventoryReceiptValueP._();

  factory InventoryReceiptValueP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryReceiptValueP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryReceiptValueP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'line')
    ..aOS(2, _omitFieldNames ? '' : 'value_id')
    ..aOS(3, _omitFieldNames ? '' : 'account_uuid', protoName: 'accountUuid')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aD(5, _omitFieldNames ? '' : 'rate')
    ..aD(6, _omitFieldNames ? '' : 'amount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptValueP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptValueP copyWith(
          void Function(InventoryReceiptValueP) updates) =>
      super.copyWith((message) => updates(message as InventoryReceiptValueP))
          as InventoryReceiptValueP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryReceiptValueP create() => InventoryReceiptValueP._();
  @$core.override
  InventoryReceiptValueP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryReceiptValueP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryReceiptValueP>(create);
  static InventoryReceiptValueP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get line => $_getSZ(0);
  @$pb.TagNumber(1)
  set line($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLine() => $_has(0);
  @$pb.TagNumber(1)
  void clearLine() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get valueId => $_getSZ(1);
  @$pb.TagNumber(2)
  set valueId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValueId() => $_has(1);
  @$pb.TagNumber(2)
  void clearValueId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accountUuid => $_getSZ(2);
  @$pb.TagNumber(3)
  set accountUuid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccountUuid() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccountUuid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get desc => $_getSZ(3);
  @$pb.TagNumber(4)
  set desc($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDesc() => $_has(3);
  @$pb.TagNumber(4)
  void clearDesc() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get rate => $_getN(4);
  @$pb.TagNumber(5)
  set rate($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get amount => $_getN(5);
  @$pb.TagNumber(6)
  set amount($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAmount() => $_has(5);
  @$pb.TagNumber(6)
  void clearAmount() => $_clearField(6);
}

class InventoryReceiptLineP extends $pb.GeneratedMessage {
  factory InventoryReceiptLineP({
    $fixnum.Int64? id,
    $core.String? desc,
    $core.String? itemCode,
    $fixnum.Int64? quantity,
    $core.double? rate,
    $core.double? discount,
    $core.double? levies,
    $core.double? gross,
    $core.double? amount,
    $core.Iterable<InventoryReceiptValueP>? values,
    $core.String? unit,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (desc != null) result.desc = desc;
    if (itemCode != null) result.itemCode = itemCode;
    if (quantity != null) result.quantity = quantity;
    if (rate != null) result.rate = rate;
    if (discount != null) result.discount = discount;
    if (levies != null) result.levies = levies;
    if (gross != null) result.gross = gross;
    if (amount != null) result.amount = amount;
    if (values != null) result.values.addAll(values);
    if (unit != null) result.unit = unit;
    return result;
  }

  InventoryReceiptLineP._();

  factory InventoryReceiptLineP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryReceiptLineP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryReceiptLineP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'desc')
    ..aOS(3, _omitFieldNames ? '' : 'item_code')
    ..aInt64(4, _omitFieldNames ? '' : 'quantity')
    ..aD(5, _omitFieldNames ? '' : 'rate')
    ..aD(6, _omitFieldNames ? '' : 'discount')
    ..aD(7, _omitFieldNames ? '' : 'levies')
    ..aD(8, _omitFieldNames ? '' : 'gross')
    ..aD(9, _omitFieldNames ? '' : 'amount')
    ..pPM<InventoryReceiptValueP>(10, _omitFieldNames ? '' : 'values',
        subBuilder: InventoryReceiptValueP.create)
    ..aOS(11, _omitFieldNames ? '' : 'unit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptLineP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptLineP copyWith(
          void Function(InventoryReceiptLineP) updates) =>
      super.copyWith((message) => updates(message as InventoryReceiptLineP))
          as InventoryReceiptLineP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryReceiptLineP create() => InventoryReceiptLineP._();
  @$core.override
  InventoryReceiptLineP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryReceiptLineP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryReceiptLineP>(create);
  static InventoryReceiptLineP? _defaultInstance;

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
  $core.String get itemCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set itemCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasItemCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearItemCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get quantity => $_getI64(3);
  @$pb.TagNumber(4)
  set quantity($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuantity() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantity() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get rate => $_getN(4);
  @$pb.TagNumber(5)
  set rate($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearRate() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get discount => $_getN(5);
  @$pb.TagNumber(6)
  set discount($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDiscount() => $_has(5);
  @$pb.TagNumber(6)
  void clearDiscount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get levies => $_getN(6);
  @$pb.TagNumber(7)
  set levies($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLevies() => $_has(6);
  @$pb.TagNumber(7)
  void clearLevies() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get gross => $_getN(7);
  @$pb.TagNumber(8)
  set gross($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasGross() => $_has(7);
  @$pb.TagNumber(8)
  void clearGross() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get amount => $_getN(8);
  @$pb.TagNumber(9)
  set amount($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAmount() => $_has(8);
  @$pb.TagNumber(9)
  void clearAmount() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<InventoryReceiptValueP> get values => $_getList(9);

  @$pb.TagNumber(11)
  $core.String get unit => $_getSZ(10);
  @$pb.TagNumber(11)
  set unit($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUnit() => $_has(10);
  @$pb.TagNumber(11)
  void clearUnit() => $_clearField(11);
}

class InventoryReceiptP extends $pb.GeneratedMessage {
  factory InventoryReceiptP({
    $fixnum.Int64? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $fixnum.Int64? number,
    $core.String? type,
    $core.String? receivedFrom,
    $core.String? accountUuid,
    $core.String? storeid,
    $core.Iterable<InventoryReceiptLineP>? lines,
    $core.double? amount,
    $core.String? reference,
    $core.String? billingAddress,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? source,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (desc != null) result.desc = desc;
    if (number != null) result.number = number;
    if (type != null) result.type = type;
    if (receivedFrom != null) result.receivedFrom = receivedFrom;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (storeid != null) result.storeid = storeid;
    if (lines != null) result.lines.addAll(lines);
    if (amount != null) result.amount = amount;
    if (reference != null) result.reference = reference;
    if (billingAddress != null) result.billingAddress = billingAddress;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (source != null) result.source = source;
    return result;
  }

  InventoryReceiptP._();

  factory InventoryReceiptP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryReceiptP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryReceiptP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aInt64(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'type')
    ..aOS(7, _omitFieldNames ? '' : 'received_from')
    ..aOS(8, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..pPM<InventoryReceiptLineP>(10, _omitFieldNames ? '' : 'lines',
        subBuilder: InventoryReceiptLineP.create)
    ..aD(11, _omitFieldNames ? '' : 'amount')
    ..aOS(12, _omitFieldNames ? '' : 'reference')
    ..aOS(13, _omitFieldNames ? '' : 'billingAddress')
    ..aOS(14, _omitFieldNames ? '' : 'createdby')
    ..aOS(15, _omitFieldNames ? '' : 'busid')
    ..aI(16, _omitFieldNames ? '' : 'status')
    ..aOS(18, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryReceiptP copyWith(void Function(InventoryReceiptP) updates) =>
      super.copyWith((message) => updates(message as InventoryReceiptP))
          as InventoryReceiptP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryReceiptP create() => InventoryReceiptP._();
  @$core.override
  InventoryReceiptP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryReceiptP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryReceiptP>(create);
  static InventoryReceiptP? _defaultInstance;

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
  $core.String get type => $_getSZ(5);
  @$pb.TagNumber(6)
  set type($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get receivedFrom => $_getSZ(6);
  @$pb.TagNumber(7)
  set receivedFrom($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReceivedFrom() => $_has(6);
  @$pb.TagNumber(7)
  void clearReceivedFrom() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get accountUuid => $_getSZ(7);
  @$pb.TagNumber(8)
  set accountUuid($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountUuid() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountUuid() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(8);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(8);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<InventoryReceiptLineP> get lines => $_getList(9);

  @$pb.TagNumber(11)
  $core.double get amount => $_getN(10);
  @$pb.TagNumber(11)
  set amount($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAmount() => $_has(10);
  @$pb.TagNumber(11)
  void clearAmount() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get reference => $_getSZ(11);
  @$pb.TagNumber(12)
  set reference($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasReference() => $_has(11);
  @$pb.TagNumber(12)
  void clearReference() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get billingAddress => $_getSZ(12);
  @$pb.TagNumber(13)
  set billingAddress($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasBillingAddress() => $_has(12);
  @$pb.TagNumber(13)
  void clearBillingAddress() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get createdby => $_getSZ(13);
  @$pb.TagNumber(14)
  set createdby($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCreatedby() => $_has(13);
  @$pb.TagNumber(14)
  void clearCreatedby() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get busid => $_getSZ(14);
  @$pb.TagNumber(15)
  set busid($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasBusid() => $_has(14);
  @$pb.TagNumber(15)
  void clearBusid() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get status => $_getIZ(15);
  @$pb.TagNumber(16)
  set status($core.int value) => $_setSignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasStatus() => $_has(15);
  @$pb.TagNumber(16)
  void clearStatus() => $_clearField(16);

  @$pb.TagNumber(18)
  $core.String get source => $_getSZ(16);
  @$pb.TagNumber(18)
  set source($core.String value) => $_setString(16, value);
  @$pb.TagNumber(18)
  $core.bool hasSource() => $_has(16);
  @$pb.TagNumber(18)
  void clearSource() => $_clearField(18);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
