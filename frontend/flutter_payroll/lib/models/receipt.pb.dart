// This is a generated file - do not edit.
//
// Generated from receipt.proto.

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

class ReceiptP extends $pb.GeneratedMessage {
  factory ReceiptP({
    $fixnum.Int64? id,
    $core.String? uuid,
    $core.String? date,
    $core.String? desc,
    $fixnum.Int64? number,
    $core.String? type,
    $core.String? receivedFrom,
    $core.String? accountUuid,
    $core.String? storeid,
    $core.double? amount,
    $core.String? reference,
    $core.String? createdby,
    $core.String? busid,
    $core.int? status,
    $core.String? source,
    $core.String? currency,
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
    if (amount != null) result.amount = amount;
    if (reference != null) result.reference = reference;
    if (createdby != null) result.createdby = createdby;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    if (source != null) result.source = source;
    if (currency != null) result.currency = currency;
    return result;
  }

  ReceiptP._();

  factory ReceiptP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReceiptP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReceiptP',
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
    ..aD(10, _omitFieldNames ? '' : 'amount')
    ..aOS(11, _omitFieldNames ? '' : 'reference')
    ..aOS(12, _omitFieldNames ? '' : 'createdby')
    ..aOS(13, _omitFieldNames ? '' : 'busid')
    ..aI(14, _omitFieldNames ? '' : 'status')
    ..aOS(15, _omitFieldNames ? '' : 'source')
    ..aOS(16, _omitFieldNames ? '' : 'currency')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReceiptP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReceiptP copyWith(void Function(ReceiptP) updates) =>
      super.copyWith((message) => updates(message as ReceiptP)) as ReceiptP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReceiptP create() => ReceiptP._();
  @$core.override
  ReceiptP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ReceiptP getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReceiptP>(create);
  static ReceiptP? _defaultInstance;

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
  $core.double get amount => $_getN(9);
  @$pb.TagNumber(10)
  set amount($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAmount() => $_has(9);
  @$pb.TagNumber(10)
  void clearAmount() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get reference => $_getSZ(10);
  @$pb.TagNumber(11)
  set reference($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasReference() => $_has(10);
  @$pb.TagNumber(11)
  void clearReference() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get createdby => $_getSZ(11);
  @$pb.TagNumber(12)
  set createdby($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCreatedby() => $_has(11);
  @$pb.TagNumber(12)
  void clearCreatedby() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get busid => $_getSZ(12);
  @$pb.TagNumber(13)
  set busid($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasBusid() => $_has(12);
  @$pb.TagNumber(13)
  void clearBusid() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get status => $_getIZ(13);
  @$pb.TagNumber(14)
  set status($core.int value) => $_setSignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasStatus() => $_has(13);
  @$pb.TagNumber(14)
  void clearStatus() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get source => $_getSZ(14);
  @$pb.TagNumber(15)
  set source($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSource() => $_has(14);
  @$pb.TagNumber(15)
  void clearSource() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.String get currency => $_getSZ(15);
  @$pb.TagNumber(16)
  set currency($core.String value) => $_setString(15, value);
  @$pb.TagNumber(16)
  $core.bool hasCurrency() => $_has(15);
  @$pb.TagNumber(16)
  void clearCurrency() => $_clearField(16);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
