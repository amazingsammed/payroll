// This is a generated file - do not edit.
//
// Generated from employee/v1/employee.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class EmploymentStatus extends $pb.ProtobufEnum {
  static const EmploymentStatus EMPLOYMENT_STATUS_UNSPECIFIED =
      EmploymentStatus._(
          0, _omitEnumNames ? '' : 'EMPLOYMENT_STATUS_UNSPECIFIED');
  static const EmploymentStatus ACTIVE =
      EmploymentStatus._(1, _omitEnumNames ? '' : 'ACTIVE');
  static const EmploymentStatus PROBATION =
      EmploymentStatus._(2, _omitEnumNames ? '' : 'PROBATION');
  static const EmploymentStatus CONFIRMED =
      EmploymentStatus._(3, _omitEnumNames ? '' : 'CONFIRMED');
  static const EmploymentStatus SUSPENDED =
      EmploymentStatus._(4, _omitEnumNames ? '' : 'SUSPENDED');
  static const EmploymentStatus ON_LEAVE =
      EmploymentStatus._(5, _omitEnumNames ? '' : 'ON_LEAVE');
  static const EmploymentStatus RESIGNED =
      EmploymentStatus._(6, _omitEnumNames ? '' : 'RESIGNED');
  static const EmploymentStatus TERMINATED =
      EmploymentStatus._(7, _omitEnumNames ? '' : 'TERMINATED');
  static const EmploymentStatus RETIRED =
      EmploymentStatus._(8, _omitEnumNames ? '' : 'RETIRED');

  static const $core.List<EmploymentStatus> values = <EmploymentStatus>[
    EMPLOYMENT_STATUS_UNSPECIFIED,
    ACTIVE,
    PROBATION,
    CONFIRMED,
    SUSPENDED,
    ON_LEAVE,
    RESIGNED,
    TERMINATED,
    RETIRED,
  ];

  static final $core.List<EmploymentStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static EmploymentStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EmploymentStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
