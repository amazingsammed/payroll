// This is a generated file - do not edit.
//
// Generated from employee.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class EmployeeStatus extends $pb.ProtobufEnum {
  static const EmployeeStatus None =
      EmployeeStatus._(0, _omitEnumNames ? '' : 'None');
  static const EmployeeStatus Active =
      EmployeeStatus._(1, _omitEnumNames ? '' : 'Active');
  static const EmployeeStatus InActive =
      EmployeeStatus._(2, _omitEnumNames ? '' : 'InActive');

  static const $core.List<EmployeeStatus> values = <EmployeeStatus>[
    None,
    Active,
    InActive,
  ];

  static final $core.List<EmployeeStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static EmployeeStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EmployeeStatus._(super.value, super.name);
}

class EmployeeType extends $pb.ProtobufEnum {
  static const EmployeeType NoneS =
      EmployeeType._(0, _omitEnumNames ? '' : 'NoneS');
  static const EmployeeType Permanent =
      EmployeeType._(1, _omitEnumNames ? '' : 'Permanent');
  static const EmployeeType Casual =
      EmployeeType._(2, _omitEnumNames ? '' : 'Casual');

  static const $core.List<EmployeeType> values = <EmployeeType>[
    NoneS,
    Permanent,
    Casual,
  ];

  static final $core.List<EmployeeType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static EmployeeType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EmployeeType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
