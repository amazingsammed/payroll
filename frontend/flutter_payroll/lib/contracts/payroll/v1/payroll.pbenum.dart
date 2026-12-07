// This is a generated file - do not edit.
//
// Generated from payroll/v1/payroll.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PayrollRunStatus extends $pb.ProtobufEnum {
  static const PayrollRunStatus RUN_STATUS_UNSPECIFIED =
      PayrollRunStatus._(0, _omitEnumNames ? '' : 'RUN_STATUS_UNSPECIFIED');
  static const PayrollRunStatus DRAFT =
      PayrollRunStatus._(1, _omitEnumNames ? '' : 'DRAFT');
  static const PayrollRunStatus CALCULATED =
      PayrollRunStatus._(2, _omitEnumNames ? '' : 'CALCULATED');
  static const PayrollRunStatus VALIDATED =
      PayrollRunStatus._(3, _omitEnumNames ? '' : 'VALIDATED');
  static const PayrollRunStatus REVIEW =
      PayrollRunStatus._(4, _omitEnumNames ? '' : 'REVIEW');
  static const PayrollRunStatus APPROVED =
      PayrollRunStatus._(5, _omitEnumNames ? '' : 'APPROVED');
  static const PayrollRunStatus POSTED =
      PayrollRunStatus._(6, _omitEnumNames ? '' : 'POSTED');
  static const PayrollRunStatus PAID =
      PayrollRunStatus._(7, _omitEnumNames ? '' : 'PAID');
  static const PayrollRunStatus CLOSED =
      PayrollRunStatus._(8, _omitEnumNames ? '' : 'CLOSED');
  static const PayrollRunStatus REVERSED =
      PayrollRunStatus._(9, _omitEnumNames ? '' : 'REVERSED');

  static const $core.List<PayrollRunStatus> values = <PayrollRunStatus>[
    RUN_STATUS_UNSPECIFIED,
    DRAFT,
    CALCULATED,
    VALIDATED,
    REVIEW,
    APPROVED,
    POSTED,
    PAID,
    CLOSED,
    REVERSED,
  ];

  static final $core.List<PayrollRunStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static PayrollRunStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PayrollRunStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
