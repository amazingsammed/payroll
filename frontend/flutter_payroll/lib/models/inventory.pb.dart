// This is a generated file - do not edit.
//
// Generated from inventory.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class InventoryItem extends $pb.GeneratedMessage {
  factory InventoryItem({
    $core.String? code,
    $core.String? uuid,
    $core.String? name,
    $core.int? type,
    $core.String? group,
    $core.String? category,
    $core.String? unitOfMeasure,
    $core.Iterable<Price>? prices,
    $core.String? storeid,
    $core.String? busid,
    $core.String? accountUuid,
    $core.String? valuation,
    $core.String? createdby,
    $core.String? partNumber,
    $core.double? salesprice,
    $core.double? purchaseprice,
    $core.int? limit,
    $core.String? desc,
    $core.String? sku,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
    $core.int? status,
    $core.int? id,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (uuid != null) result.uuid = uuid;
    if (name != null) result.name = name;
    if (type != null) result.type = type;
    if (group != null) result.group = group;
    if (category != null) result.category = category;
    if (unitOfMeasure != null) result.unitOfMeasure = unitOfMeasure;
    if (prices != null) result.prices.addAll(prices);
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (accountUuid != null) result.accountUuid = accountUuid;
    if (valuation != null) result.valuation = valuation;
    if (createdby != null) result.createdby = createdby;
    if (partNumber != null) result.partNumber = partNumber;
    if (salesprice != null) result.salesprice = salesprice;
    if (purchaseprice != null) result.purchaseprice = purchaseprice;
    if (limit != null) result.limit = limit;
    if (desc != null) result.desc = desc;
    if (sku != null) result.sku = sku;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (status != null) result.status = status;
    if (id != null) result.id = id;
    return result;
  }

  InventoryItem._();

  factory InventoryItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InventoryItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'uuid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aI(4, _omitFieldNames ? '' : 'type')
    ..aOS(5, _omitFieldNames ? '' : 'group')
    ..aOS(6, _omitFieldNames ? '' : 'category')
    ..aOS(7, _omitFieldNames ? '' : 'unitOfMeasure')
    ..pPM<Price>(8, _omitFieldNames ? '' : 'prices', subBuilder: Price.create)
    ..aOS(9, _omitFieldNames ? '' : 'storeid')
    ..aOS(10, _omitFieldNames ? '' : 'busid')
    ..aOS(11, _omitFieldNames ? '' : 'account_uuid')
    ..aOS(12, _omitFieldNames ? '' : 'valuation')
    ..aOS(13, _omitFieldNames ? '' : 'createdby')
    ..aOS(14, _omitFieldNames ? '' : 'partNumber')
    ..aD(15, _omitFieldNames ? '' : 'salesprice')
    ..aD(16, _omitFieldNames ? '' : 'purchaseprice')
    ..aI(17, _omitFieldNames ? '' : 'limit')
    ..aOS(18, _omitFieldNames ? '' : 'desc')
    ..aOS(19, _omitFieldNames ? '' : 'sku')
    ..aOS(20, _omitFieldNames ? '' : 'createdAt')
    ..aOS(21, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(22, _omitFieldNames ? '' : 'deletedAt')
    ..aI(24, _omitFieldNames ? '' : 'status')
    ..aI(25, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryItem copyWith(void Function(InventoryItem) updates) =>
      super.copyWith((message) => updates(message as InventoryItem))
          as InventoryItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InventoryItem create() => InventoryItem._();
  @$core.override
  InventoryItem createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static InventoryItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InventoryItem>(create);
  static InventoryItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uuid => $_getSZ(1);
  @$pb.TagNumber(2)
  set uuid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUuid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUuid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get type => $_getIZ(3);
  @$pb.TagNumber(4)
  set type($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasType() => $_has(3);
  @$pb.TagNumber(4)
  void clearType() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get group => $_getSZ(4);
  @$pb.TagNumber(5)
  set group($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGroup() => $_has(4);
  @$pb.TagNumber(5)
  void clearGroup() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get category => $_getSZ(5);
  @$pb.TagNumber(6)
  set category($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCategory() => $_has(5);
  @$pb.TagNumber(6)
  void clearCategory() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get unitOfMeasure => $_getSZ(6);
  @$pb.TagNumber(7)
  set unitOfMeasure($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnitOfMeasure() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnitOfMeasure() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<Price> get prices => $_getList(7);

  @$pb.TagNumber(9)
  $core.String get storeid => $_getSZ(8);
  @$pb.TagNumber(9)
  set storeid($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreid() => $_has(8);
  @$pb.TagNumber(9)
  void clearStoreid() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get busid => $_getSZ(9);
  @$pb.TagNumber(10)
  set busid($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasBusid() => $_has(9);
  @$pb.TagNumber(10)
  void clearBusid() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get accountUuid => $_getSZ(10);
  @$pb.TagNumber(11)
  set accountUuid($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAccountUuid() => $_has(10);
  @$pb.TagNumber(11)
  void clearAccountUuid() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get valuation => $_getSZ(11);
  @$pb.TagNumber(12)
  set valuation($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasValuation() => $_has(11);
  @$pb.TagNumber(12)
  void clearValuation() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get createdby => $_getSZ(12);
  @$pb.TagNumber(13)
  set createdby($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedby() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedby() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get partNumber => $_getSZ(13);
  @$pb.TagNumber(14)
  set partNumber($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasPartNumber() => $_has(13);
  @$pb.TagNumber(14)
  void clearPartNumber() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.double get salesprice => $_getN(14);
  @$pb.TagNumber(15)
  set salesprice($core.double value) => $_setDouble(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSalesprice() => $_has(14);
  @$pb.TagNumber(15)
  void clearSalesprice() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.double get purchaseprice => $_getN(15);
  @$pb.TagNumber(16)
  set purchaseprice($core.double value) => $_setDouble(15, value);
  @$pb.TagNumber(16)
  $core.bool hasPurchaseprice() => $_has(15);
  @$pb.TagNumber(16)
  void clearPurchaseprice() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get limit => $_getIZ(16);
  @$pb.TagNumber(17)
  set limit($core.int value) => $_setSignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasLimit() => $_has(16);
  @$pb.TagNumber(17)
  void clearLimit() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get desc => $_getSZ(17);
  @$pb.TagNumber(18)
  set desc($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasDesc() => $_has(17);
  @$pb.TagNumber(18)
  void clearDesc() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get sku => $_getSZ(18);
  @$pb.TagNumber(19)
  set sku($core.String value) => $_setString(18, value);
  @$pb.TagNumber(19)
  $core.bool hasSku() => $_has(18);
  @$pb.TagNumber(19)
  void clearSku() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.String get createdAt => $_getSZ(19);
  @$pb.TagNumber(20)
  set createdAt($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasCreatedAt() => $_has(19);
  @$pb.TagNumber(20)
  void clearCreatedAt() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get updatedAt => $_getSZ(20);
  @$pb.TagNumber(21)
  set updatedAt($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasUpdatedAt() => $_has(20);
  @$pb.TagNumber(21)
  void clearUpdatedAt() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get deletedAt => $_getSZ(21);
  @$pb.TagNumber(22)
  set deletedAt($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasDeletedAt() => $_has(21);
  @$pb.TagNumber(22)
  void clearDeletedAt() => $_clearField(22);

  @$pb.TagNumber(24)
  $core.int get status => $_getIZ(22);
  @$pb.TagNumber(24)
  set status($core.int value) => $_setSignedInt32(22, value);
  @$pb.TagNumber(24)
  $core.bool hasStatus() => $_has(22);
  @$pb.TagNumber(24)
  void clearStatus() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.int get id => $_getIZ(23);
  @$pb.TagNumber(25)
  set id($core.int value) => $_setSignedInt32(23, value);
  @$pb.TagNumber(25)
  $core.bool hasId() => $_has(23);
  @$pb.TagNumber(25)
  void clearId() => $_clearField(25);
}

class Price extends $pb.GeneratedMessage {
  factory Price({
    $core.String? itemCode,
    $core.double? salesprice,
    $core.double? purchaseprice,
    $core.String? storeid,
    $core.String? busid,
    $core.int? status,
    $core.String? createdby,
    $core.String? createdAt,
    $core.String? updatedAt,
    $core.String? deletedAt,
    $core.int? id,
  }) {
    final result = create();
    if (itemCode != null) result.itemCode = itemCode;
    if (salesprice != null) result.salesprice = salesprice;
    if (purchaseprice != null) result.purchaseprice = purchaseprice;
    if (storeid != null) result.storeid = storeid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (createdby != null) result.createdby = createdby;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (id != null) result.id = id;
    return result;
  }

  Price._();

  factory Price.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Price.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Price',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'itemCode')
    ..aD(2, _omitFieldNames ? '' : 'salesprice')
    ..aD(3, _omitFieldNames ? '' : 'purchaseprice')
    ..aOS(4, _omitFieldNames ? '' : 'storeid')
    ..aOS(5, _omitFieldNames ? '' : 'busid')
    ..aI(6, _omitFieldNames ? '' : 'status')
    ..aOS(7, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'createdAt')
    ..aOS(14, _omitFieldNames ? '' : 'updatedAt')
    ..aOS(15, _omitFieldNames ? '' : 'deletedAt')
    ..aI(90, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Price clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Price copyWith(void Function(Price) updates) =>
      super.copyWith((message) => updates(message as Price)) as Price;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Price create() => Price._();
  @$core.override
  Price createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Price getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Price>(create);
  static Price? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get salesprice => $_getN(1);
  @$pb.TagNumber(2)
  set salesprice($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSalesprice() => $_has(1);
  @$pb.TagNumber(2)
  void clearSalesprice() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get purchaseprice => $_getN(2);
  @$pb.TagNumber(3)
  set purchaseprice($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPurchaseprice() => $_has(2);
  @$pb.TagNumber(3)
  void clearPurchaseprice() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get storeid => $_getSZ(3);
  @$pb.TagNumber(4)
  set storeid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStoreid() => $_has(3);
  @$pb.TagNumber(4)
  void clearStoreid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get busid => $_getSZ(4);
  @$pb.TagNumber(5)
  set busid($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBusid() => $_has(4);
  @$pb.TagNumber(5)
  void clearBusid() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get status => $_getIZ(5);
  @$pb.TagNumber(6)
  set status($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get createdby => $_getSZ(6);
  @$pb.TagNumber(7)
  set createdby($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedby() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedby() => $_clearField(7);

  @$pb.TagNumber(13)
  $core.String get createdAt => $_getSZ(7);
  @$pb.TagNumber(13)
  set createdAt($core.String value) => $_setString(7, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedAt() => $_has(7);
  @$pb.TagNumber(13)
  void clearCreatedAt() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get updatedAt => $_getSZ(8);
  @$pb.TagNumber(14)
  set updatedAt($core.String value) => $_setString(8, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedAt() => $_has(8);
  @$pb.TagNumber(14)
  void clearUpdatedAt() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get deletedAt => $_getSZ(9);
  @$pb.TagNumber(15)
  set deletedAt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(15)
  $core.bool hasDeletedAt() => $_has(9);
  @$pb.TagNumber(15)
  void clearDeletedAt() => $_clearField(15);

  @$pb.TagNumber(90)
  $core.int get id => $_getIZ(10);
  @$pb.TagNumber(90)
  set id($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(90)
  $core.bool hasId() => $_has(10);
  @$pb.TagNumber(90)
  void clearId() => $_clearField(90);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
