// This is a generated file - do not edit.
//
// Generated from movement_order.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class MovementOrdeLineP extends $pb.GeneratedMessage {
  factory MovementOrdeLineP({
    $core.int? id,
    $core.String? desc,
    $core.String? itemCode,
    $core.int? quantity,
    $core.double? rate,
    $core.double? discount,
    $core.double? levies,
    $core.double? gross,
    $core.double? amount,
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
    if (unit != null) result.unit = unit;
    return result;
  }

  MovementOrdeLineP._();

  factory MovementOrdeLineP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementOrdeLineP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementOrdeLineP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'desc')
    ..aOS(3, _omitFieldNames ? '' : 'item_code')
    ..aI(4, _omitFieldNames ? '' : 'quantity')
    ..aD(5, _omitFieldNames ? '' : 'rate')
    ..aD(6, _omitFieldNames ? '' : 'discount')
    ..aD(7, _omitFieldNames ? '' : 'levies')
    ..aD(8, _omitFieldNames ? '' : 'gross')
    ..aD(9, _omitFieldNames ? '' : 'amount')
    ..aOS(11, _omitFieldNames ? '' : 'unit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementOrdeLineP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementOrdeLineP copyWith(void Function(MovementOrdeLineP) updates) =>
      super.copyWith((message) => updates(message as MovementOrdeLineP))
          as MovementOrdeLineP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementOrdeLineP create() => MovementOrdeLineP._();
  @$core.override
  MovementOrdeLineP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementOrdeLineP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementOrdeLineP>(create);
  static MovementOrdeLineP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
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
  $core.int get quantity => $_getIZ(3);
  @$pb.TagNumber(4)
  set quantity($core.int value) => $_setSignedInt32(3, value);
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

  @$pb.TagNumber(11)
  $core.String get unit => $_getSZ(9);
  @$pb.TagNumber(11)
  set unit($core.String value) => $_setString(9, value);
  @$pb.TagNumber(11)
  $core.bool hasUnit() => $_has(9);
  @$pb.TagNumber(11)
  void clearUnit() => $_clearField(11);
}

class MovementOrderP extends $pb.GeneratedMessage {
  factory MovementOrderP({
    $core.int? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $core.int? number,
    $core.String? customer,
    $core.String? customerCode,
    $core.String? phone,
    $core.String? accountCode,
    $core.String? storeid,
    $core.String? salesOrderId,
    $core.double? amount,
    $core.double? amountPaid,
    $core.double? balanceDue,
    $core.String? reference,
    $core.String? billingAddress,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? status2,
    $core.String? source,
    $core.String? dueDate,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (desc != null) result.desc = desc;
    if (number != null) result.number = number;
    if (customer != null) result.customer = customer;
    if (customerCode != null) result.customerCode = customerCode;
    if (phone != null) result.phone = phone;
    if (accountCode != null) result.accountCode = accountCode;
    if (storeid != null) result.storeid = storeid;
    if (salesOrderId != null) result.salesOrderId = salesOrderId;
    if (amount != null) result.amount = amount;
    if (amountPaid != null) result.amountPaid = amountPaid;
    if (balanceDue != null) result.balanceDue = balanceDue;
    if (reference != null) result.reference = reference;
    if (billingAddress != null) result.billingAddress = billingAddress;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (status2 != null) result.status2 = status2;
    if (source != null) result.source = source;
    if (dueDate != null) result.dueDate = dueDate;
    return result;
  }

  MovementOrderP._();

  factory MovementOrderP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MovementOrderP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MovementOrderP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aI(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'customer')
    ..aOS(7, _omitFieldNames ? '' : 'customer_code', protoName: 'customerCode')
    ..aOS(8, _omitFieldNames ? '' : 'phone')
    ..aOS(9, _omitFieldNames ? '' : 'account_uuid', protoName: 'accountCode')
    ..aOS(10, _omitFieldNames ? '' : 'storeid')
    ..aOS(13, _omitFieldNames ? '' : 'salesOrderId')
    ..aD(14, _omitFieldNames ? '' : 'amount')
    ..aD(15, _omitFieldNames ? '' : 'amount_paid')
    ..aD(16, _omitFieldNames ? '' : 'balanceDue')
    ..aOS(17, _omitFieldNames ? '' : 'reference')
    ..aOS(18, _omitFieldNames ? '' : 'billingAddress')
    ..aOS(19, _omitFieldNames ? '' : 'createdby')
    ..aOS(20, _omitFieldNames ? '' : 'busid')
    ..aI(21, _omitFieldNames ? '' : 'status')
    ..aOS(22, _omitFieldNames ? '' : 'status2')
    ..aOS(23, _omitFieldNames ? '' : 'source')
    ..aOS(24, _omitFieldNames ? '' : 'dueDate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementOrderP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MovementOrderP copyWith(void Function(MovementOrderP) updates) =>
      super.copyWith((message) => updates(message as MovementOrderP))
          as MovementOrderP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MovementOrderP create() => MovementOrderP._();
  @$core.override
  MovementOrderP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static MovementOrderP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MovementOrderP>(create);
  static MovementOrderP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setSignedInt32(0, value);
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
  $core.int get number => $_getIZ(4);
  @$pb.TagNumber(5)
  set number($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNumber() => $_has(4);
  @$pb.TagNumber(5)
  void clearNumber() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get customer => $_getSZ(5);
  @$pb.TagNumber(6)
  set customer($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCustomer() => $_has(5);
  @$pb.TagNumber(6)
  void clearCustomer() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get customerCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set customerCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCustomerCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearCustomerCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get phone => $_getSZ(7);
  @$pb.TagNumber(8)
  set phone($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPhone() => $_has(7);
  @$pb.TagNumber(8)
  void clearPhone() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get accountCode => $_getSZ(8);
  @$pb.TagNumber(9)
  set accountCode($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAccountCode() => $_has(8);
  @$pb.TagNumber(9)
  void clearAccountCode() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get storeid => $_getSZ(9);
  @$pb.TagNumber(10)
  set storeid($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasStoreid() => $_has(9);
  @$pb.TagNumber(10)
  void clearStoreid() => $_clearField(10);

  @$pb.TagNumber(13)
  $core.String get salesOrderId => $_getSZ(10);
  @$pb.TagNumber(13)
  set salesOrderId($core.String value) => $_setString(10, value);
  @$pb.TagNumber(13)
  $core.bool hasSalesOrderId() => $_has(10);
  @$pb.TagNumber(13)
  void clearSalesOrderId() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.double get amount => $_getN(11);
  @$pb.TagNumber(14)
  set amount($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(14)
  $core.bool hasAmount() => $_has(11);
  @$pb.TagNumber(14)
  void clearAmount() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get amountPaid => $_getN(12);
  @$pb.TagNumber(15)
  set amountPaid($core.double value) => $_setDouble(12, value);
  @$pb.TagNumber(15)
  $core.bool hasAmountPaid() => $_has(12);
  @$pb.TagNumber(15)
  void clearAmountPaid() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.double get balanceDue => $_getN(13);
  @$pb.TagNumber(16)
  set balanceDue($core.double value) => $_setDouble(13, value);
  @$pb.TagNumber(16)
  $core.bool hasBalanceDue() => $_has(13);
  @$pb.TagNumber(16)
  void clearBalanceDue() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get reference => $_getSZ(14);
  @$pb.TagNumber(17)
  set reference($core.String value) => $_setString(14, value);
  @$pb.TagNumber(17)
  $core.bool hasReference() => $_has(14);
  @$pb.TagNumber(17)
  void clearReference() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get billingAddress => $_getSZ(15);
  @$pb.TagNumber(18)
  set billingAddress($core.String value) => $_setString(15, value);
  @$pb.TagNumber(18)
  $core.bool hasBillingAddress() => $_has(15);
  @$pb.TagNumber(18)
  void clearBillingAddress() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get createdby => $_getSZ(16);
  @$pb.TagNumber(19)
  set createdby($core.String value) => $_setString(16, value);
  @$pb.TagNumber(19)
  $core.bool hasCreatedby() => $_has(16);
  @$pb.TagNumber(19)
  void clearCreatedby() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get busid => $_getSZ(17);
  @$pb.TagNumber(20)
  set busid($core.String value) => $_setString(17, value);
  @$pb.TagNumber(20)
  $core.bool hasBusid() => $_has(17);
  @$pb.TagNumber(20)
  void clearBusid() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.int get status => $_getIZ(18);
  @$pb.TagNumber(21)
  set status($core.int value) => $_setSignedInt32(18, value);
  @$pb.TagNumber(21)
  $core.bool hasStatus() => $_has(18);
  @$pb.TagNumber(21)
  void clearStatus() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get status2 => $_getSZ(19);
  @$pb.TagNumber(22)
  set status2($core.String value) => $_setString(19, value);
  @$pb.TagNumber(22)
  $core.bool hasStatus2() => $_has(19);
  @$pb.TagNumber(22)
  void clearStatus2() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get source => $_getSZ(20);
  @$pb.TagNumber(23)
  set source($core.String value) => $_setString(20, value);
  @$pb.TagNumber(23)
  $core.bool hasSource() => $_has(20);
  @$pb.TagNumber(23)
  void clearSource() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get dueDate => $_getSZ(21);
  @$pb.TagNumber(24)
  set dueDate($core.String value) => $_setString(21, value);
  @$pb.TagNumber(24)
  $core.bool hasDueDate() => $_has(21);
  @$pb.TagNumber(24)
  void clearDueDate() => $_clearField(24);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
