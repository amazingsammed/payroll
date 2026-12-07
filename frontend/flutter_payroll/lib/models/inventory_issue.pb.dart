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

import 'inventory_issue.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'inventory_issue.pbenum.dart';

class InventoryIssueValueP extends $pb.GeneratedMessage {
  factory InventoryIssueValueP({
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

  InventoryIssueValueP._();

  factory InventoryIssueValueP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryIssueValueP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryIssueValueP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'line')
    ..aOS(2, _omitFieldNames ? '' : 'value_id')
    ..aOS(3, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aD(5, _omitFieldNames ? '' : 'rate')
    ..aD(6, _omitFieldNames ? '' : 'amount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueValueP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueValueP copyWith(void Function(InventoryIssueValueP) updates) =>
      super.copyWith((message) => updates(message as InventoryIssueValueP))
          as InventoryIssueValueP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryIssueValueP create() => InventoryIssueValueP._();
  @$core.override
  InventoryIssueValueP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryIssueValueP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryIssueValueP>(create);
  static InventoryIssueValueP? _defaultInstance;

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

class InventoryIssueLineP extends $pb.GeneratedMessage {
  factory InventoryIssueLineP({
    $core.int? id,
    $core.String? desc,
    $core.String? itemCode,
    $core.int? quantity,
    $core.double? rate,
    $core.double? discount,
    $core.double? levies,
    $core.double? gross,
    $core.double? amount,
    $core.Iterable<InventoryIssueValueP>? values,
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

  InventoryIssueLineP._();

  factory InventoryIssueLineP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryIssueLineP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryIssueLineP',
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
    ..pPM<InventoryIssueValueP>(10, _omitFieldNames ? '' : 'values',
        subBuilder: InventoryIssueValueP.create)
    ..aOS(11, _omitFieldNames ? '' : 'unit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueLineP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueLineP copyWith(void Function(InventoryIssueLineP) updates) =>
      super.copyWith((message) => updates(message as InventoryIssueLineP))
          as InventoryIssueLineP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryIssueLineP create() => InventoryIssueLineP._();
  @$core.override
  InventoryIssueLineP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryIssueLineP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryIssueLineP>(create);
  static InventoryIssueLineP? _defaultInstance;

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

  @$pb.TagNumber(10)
  $pb.PbList<InventoryIssueValueP> get values => $_getList(9);

  @$pb.TagNumber(11)
  $core.String get unit => $_getSZ(10);
  @$pb.TagNumber(11)
  set unit($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUnit() => $_has(10);
  @$pb.TagNumber(11)
  void clearUnit() => $_clearField(11);
}

class InventoryIssueP extends $pb.GeneratedMessage {
  factory InventoryIssueP({
    $core.int? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $core.int? number,
    $core.String? issuedTo,
    $core.String? issuedToUuid,
    $core.String? accountCode,
    $core.String? storeid,
    InventoryIssueTypeP? type,
    $core.Iterable<InventoryIssueLineP>? lines,
    $core.double? amount,
    $core.String? reference,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? status2,
    $core.String? source,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (uuid != null) result.uuid = uuid;
    if (date != null) result.date = date;
    if (desc != null) result.desc = desc;
    if (number != null) result.number = number;
    if (issuedTo != null) result.issuedTo = issuedTo;
    if (issuedToUuid != null) result.issuedToUuid = issuedToUuid;
    if (accountCode != null) result.accountCode = accountCode;
    if (storeid != null) result.storeid = storeid;
    if (type != null) result.type = type;
    if (lines != null) result.lines.addAll(lines);
    if (amount != null) result.amount = amount;
    if (reference != null) result.reference = reference;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (status2 != null) result.status2 = status2;
    if (source != null) result.source = source;
    return result;
  }

  InventoryIssueP._();

  factory InventoryIssueP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryIssueP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryIssueP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'date')
    ..aOS(4, _omitFieldNames ? '' : 'desc')
    ..aI(5, _omitFieldNames ? '' : 'number')
    ..aOS(6, _omitFieldNames ? '' : 'issuedTo')
    ..aOS(7, _omitFieldNames ? '' : 'issued_to_uuid', protoName: 'issuedToUuid')
    ..aOS(8, _omitFieldNames ? '' : 'account_uuid', protoName: 'accountCode')
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aE<InventoryIssueTypeP>(10, _omitFieldNames ? '' : 'type',
        enumValues: InventoryIssueTypeP.values)
    ..pPM<InventoryIssueLineP>(11, _omitFieldNames ? '' : 'lines',
        subBuilder: InventoryIssueLineP.create)
    ..aD(12, _omitFieldNames ? '' : 'amount')
    ..aOS(13, _omitFieldNames ? '' : 'reference')
    ..aOS(14, _omitFieldNames ? '' : 'createdby')
    ..aOS(15, _omitFieldNames ? '' : 'busid')
    ..aI(16, _omitFieldNames ? '' : 'status')
    ..aOS(17, _omitFieldNames ? '' : 'status2')
    ..aOS(18, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryIssueP copyWith(void Function(InventoryIssueP) updates) =>
      super.copyWith((message) => updates(message as InventoryIssueP))
          as InventoryIssueP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryIssueP create() => InventoryIssueP._();
  @$core.override
  InventoryIssueP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryIssueP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryIssueP>(create);
  static InventoryIssueP? _defaultInstance;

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
  $core.String get issuedTo => $_getSZ(5);
  @$pb.TagNumber(6)
  set issuedTo($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIssuedTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearIssuedTo() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get issuedToUuid => $_getSZ(6);
  @$pb.TagNumber(7)
  set issuedToUuid($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIssuedToUuid() => $_has(6);
  @$pb.TagNumber(7)
  void clearIssuedToUuid() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get accountCode => $_getSZ(7);
  @$pb.TagNumber(8)
  set accountCode($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountCode() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountCode() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(8);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(8);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  InventoryIssueTypeP get type => $_getN(9);
  @$pb.TagNumber(10)
  set type(InventoryIssueTypeP value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasType() => $_has(9);
  @$pb.TagNumber(10)
  void clearType() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<InventoryIssueLineP> get lines => $_getList(10);

  @$pb.TagNumber(12)
  $core.double get amount => $_getN(11);
  @$pb.TagNumber(12)
  set amount($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAmount() => $_has(11);
  @$pb.TagNumber(12)
  void clearAmount() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get reference => $_getSZ(12);
  @$pb.TagNumber(13)
  set reference($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasReference() => $_has(12);
  @$pb.TagNumber(13)
  void clearReference() => $_clearField(13);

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

  @$pb.TagNumber(17)
  $core.String get status2 => $_getSZ(16);
  @$pb.TagNumber(17)
  set status2($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasStatus2() => $_has(16);
  @$pb.TagNumber(17)
  void clearStatus2() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get source => $_getSZ(17);
  @$pb.TagNumber(18)
  set source($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasSource() => $_has(17);
  @$pb.TagNumber(18)
  void clearSource() => $_clearField(18);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
