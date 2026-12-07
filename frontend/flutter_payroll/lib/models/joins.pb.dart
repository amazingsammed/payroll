// This is a generated file - do not edit.
//
// Generated from joins.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'business.pb.dart' as $1;
import 'chart_of_account.pb.dart' as $6;
import 'chart_of_account_group.pb.dart' as $7;
import 'customer.pb.dart' as $9;
import 'inventory.pb.dart' as $8;
import 'inventory_category.pb.dart' as $3;
import 'inventory_group.pb.dart' as $4;
import 'inventory_unit_of_measurement.pb.dart' as $5;
import 'store.pb.dart' as $2;
import 'supplier.pb.dart' as $10;
import 'user.pb.dart' as $0;
import 'value_labels.pb.dart' as $11;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class LoginOutput extends $pb.GeneratedMessage {
  factory LoginOutput({
    $0.UserP? user,
    $1.BusinessP? business,
    $core.String? token,
  }) {
    final result = create();
    if (user != null) result.user = user;
    if (business != null) result.business = business;
    if (token != null) result.token = token;
    return result;
  }

  LoginOutput._();

  factory LoginOutput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LoginOutput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LoginOutput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOM<$0.UserP>(1, _omitFieldNames ? '' : 'user',
        subBuilder: $0.UserP.create)
    ..aOM<$1.BusinessP>(2, _omitFieldNames ? '' : 'business',
        subBuilder: $1.BusinessP.create)
    ..aOS(3, _omitFieldNames ? '' : 'token')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginOutput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LoginOutput copyWith(void Function(LoginOutput) updates) =>
      super.copyWith((message) => updates(message as LoginOutput))
          as LoginOutput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LoginOutput create() => LoginOutput._();
  @$core.override
  LoginOutput createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static LoginOutput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LoginOutput>(create);
  static LoginOutput? _defaultInstance;

  @$pb.TagNumber(1)
  $0.UserP get user => $_getN(0);
  @$pb.TagNumber(1)
  set user($0.UserP value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.UserP ensureUser() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.BusinessP get business => $_getN(1);
  @$pb.TagNumber(2)
  set business($1.BusinessP value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBusiness() => $_has(1);
  @$pb.TagNumber(2)
  void clearBusiness() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.BusinessP ensureBusiness() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get token => $_getSZ(2);
  @$pb.TagNumber(3)
  set token($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearToken() => $_clearField(3);
}

class UserStoreP extends $pb.GeneratedMessage {
  factory UserStoreP({
    $core.String? userid,
    $core.String? storeid,
    $core.String? role,
    $core.int? status,
  }) {
    final result = create();
    if (userid != null) result.userid = userid;
    if (storeid != null) result.storeid = storeid;
    if (role != null) result.role = role;
    if (status != null) result.status = status;
    return result;
  }

  UserStoreP._();

  factory UserStoreP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UserStoreP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserStoreP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'storeid')
    ..aOS(3, _omitFieldNames ? '' : 'role')
    ..aI(4, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserStoreP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserStoreP copyWith(void Function(UserStoreP) updates) =>
      super.copyWith((message) => updates(message as UserStoreP)) as UserStoreP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserStoreP create() => UserStoreP._();
  @$core.override
  UserStoreP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UserStoreP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserStoreP>(create);
  static UserStoreP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get storeid => $_getSZ(1);
  @$pb.TagNumber(2)
  set storeid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStoreid() => $_has(1);
  @$pb.TagNumber(2)
  void clearStoreid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get role => $_getSZ(2);
  @$pb.TagNumber(3)
  set role($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get status => $_getIZ(3);
  @$pb.TagNumber(4)
  set status($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);
}

class UserBusinessP extends $pb.GeneratedMessage {
  factory UserBusinessP({
    $core.String? userid,
    $core.String? busid,
    $core.int? status,
  }) {
    final result = create();
    if (userid != null) result.userid = userid;
    if (busid != null) result.busid = busid;
    if (status != null) result.status = status;
    return result;
  }

  UserBusinessP._();

  factory UserBusinessP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UserBusinessP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserBusinessP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'busid')
    ..aI(3, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserBusinessP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserBusinessP copyWith(void Function(UserBusinessP) updates) =>
      super.copyWith((message) => updates(message as UserBusinessP))
          as UserBusinessP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserBusinessP create() => UserBusinessP._();
  @$core.override
  UserBusinessP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UserBusinessP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserBusinessP>(create);
  static UserBusinessP? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get busid => $_getSZ(1);
  @$pb.TagNumber(2)
  set busid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBusid() => $_has(1);
  @$pb.TagNumber(2)
  void clearBusid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get status => $_getIZ(2);
  @$pb.TagNumber(3)
  set status($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatus() => $_clearField(3);
}

class BusinessStarterP extends $pb.GeneratedMessage {
  factory BusinessStarterP({
    $core.Iterable<$2.StoreP>? stores,
    $core.Iterable<$0.UserP>? users,
    $core.Iterable<$2.StoreP>? userstores,
  }) {
    final result = create();
    if (stores != null) result.stores.addAll(stores);
    if (users != null) result.users.addAll(users);
    if (userstores != null) result.userstores.addAll(userstores);
    return result;
  }

  BusinessStarterP._();

  factory BusinessStarterP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BusinessStarterP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessStarterP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..pPM<$2.StoreP>(1, _omitFieldNames ? '' : 'stores',
        subBuilder: $2.StoreP.create)
    ..pPM<$0.UserP>(2, _omitFieldNames ? '' : 'users',
        subBuilder: $0.UserP.create)
    ..pPM<$2.StoreP>(3, _omitFieldNames ? '' : 'userstores',
        subBuilder: $2.StoreP.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessStarterP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessStarterP copyWith(void Function(BusinessStarterP) updates) =>
      super.copyWith((message) => updates(message as BusinessStarterP))
          as BusinessStarterP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BusinessStarterP create() => BusinessStarterP._();
  @$core.override
  BusinessStarterP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BusinessStarterP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessStarterP>(create);
  static BusinessStarterP? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$2.StoreP> get stores => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.UserP> get users => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$2.StoreP> get userstores => $_getList(2);
}

class UserResponse extends $pb.GeneratedMessage {
  factory UserResponse({
    $core.Iterable<$0.UserP>? users,
  }) {
    final result = create();
    if (users != null) result.users.addAll(users);
    return result;
  }

  UserResponse._();

  factory UserResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UserResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..pPM<$0.UserP>(1, _omitFieldNames ? '' : 'users',
        subBuilder: $0.UserP.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserResponse copyWith(void Function(UserResponse) updates) =>
      super.copyWith((message) => updates(message as UserResponse))
          as UserResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserResponse create() => UserResponse._();
  @$core.override
  UserResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UserResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserResponse>(create);
  static UserResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.UserP> get users => $_getList(0);
}

class StoreInfoP extends $pb.GeneratedMessage {
  factory StoreInfoP({
    $core.Iterable<$3.InventoryItemCategory>? categories,
    $core.Iterable<$4.InventoryItemGroup>? groups,
    $core.Iterable<$5.UnitOfMeasure>? units,
    $core.Iterable<$6.ChartOfAccountP>? chartOfAccounts,
    $core.Iterable<$7.AccountGroupP>? accountGroups,
    $core.Iterable<$8.InventoryItem>? items,
    $core.Iterable<$9.CustomerP>? customer,
    $core.Iterable<$10.SupplierP>? supplier,
    $core.Iterable<$11.ValueLabelsP>? valueLabels,
  }) {
    final result = create();
    if (categories != null) result.categories.addAll(categories);
    if (groups != null) result.groups.addAll(groups);
    if (units != null) result.units.addAll(units);
    if (chartOfAccounts != null) result.chartOfAccounts.addAll(chartOfAccounts);
    if (accountGroups != null) result.accountGroups.addAll(accountGroups);
    if (items != null) result.items.addAll(items);
    if (customer != null) result.customer.addAll(customer);
    if (supplier != null) result.supplier.addAll(supplier);
    if (valueLabels != null) result.valueLabels.addAll(valueLabels);
    return result;
  }

  StoreInfoP._();

  factory StoreInfoP.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory StoreInfoP.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StoreInfoP',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'storeapp'),
      createEmptyInstance: create)
    ..pPM<$3.InventoryItemCategory>(1, _omitFieldNames ? '' : 'categories',
        subBuilder: $3.InventoryItemCategory.create)
    ..pPM<$4.InventoryItemGroup>(2, _omitFieldNames ? '' : 'groups',
        subBuilder: $4.InventoryItemGroup.create)
    ..pPM<$5.UnitOfMeasure>(3, _omitFieldNames ? '' : 'units',
        subBuilder: $5.UnitOfMeasure.create)
    ..pPM<$6.ChartOfAccountP>(6, _omitFieldNames ? '' : 'chartOfAccounts',
        subBuilder: $6.ChartOfAccountP.create)
    ..pPM<$7.AccountGroupP>(7, _omitFieldNames ? '' : 'accountGroups',
        subBuilder: $7.AccountGroupP.create)
    ..pPM<$8.InventoryItem>(8, _omitFieldNames ? '' : 'items',
        subBuilder: $8.InventoryItem.create)
    ..pPM<$9.CustomerP>(9, _omitFieldNames ? '' : 'customer',
        subBuilder: $9.CustomerP.create)
    ..pPM<$10.SupplierP>(10, _omitFieldNames ? '' : 'supplier',
        subBuilder: $10.SupplierP.create)
    ..pPM<$11.ValueLabelsP>(11, _omitFieldNames ? '' : 'valueLabels',
        subBuilder: $11.ValueLabelsP.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StoreInfoP clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StoreInfoP copyWith(void Function(StoreInfoP) updates) =>
      super.copyWith((message) => updates(message as StoreInfoP)) as StoreInfoP;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StoreInfoP create() => StoreInfoP._();
  @$core.override
  StoreInfoP createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static StoreInfoP getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StoreInfoP>(create);
  static StoreInfoP? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$3.InventoryItemCategory> get categories => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$4.InventoryItemGroup> get groups => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$5.UnitOfMeasure> get units => $_getList(2);

  @$pb.TagNumber(6)
  $pb.PbList<$6.ChartOfAccountP> get chartOfAccounts => $_getList(3);

  @$pb.TagNumber(7)
  $pb.PbList<$7.AccountGroupP> get accountGroups => $_getList(4);

  @$pb.TagNumber(8)
  $pb.PbList<$8.InventoryItem> get items => $_getList(5);

  @$pb.TagNumber(9)
  $pb.PbList<$9.CustomerP> get customer => $_getList(6);

  @$pb.TagNumber(10)
  $pb.PbList<$10.SupplierP> get supplier => $_getList(7);

  @$pb.TagNumber(11)
  $pb.PbList<$11.ValueLabelsP> get valueLabels => $_getList(8);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
