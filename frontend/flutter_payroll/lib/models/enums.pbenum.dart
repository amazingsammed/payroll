// This is a generated file - do not edit.
//
// Generated from enums.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class DiscountType extends $pb.ProtobufEnum {
  static const DiscountType None =
      DiscountType._(0, _omitEnumNames ? '' : 'None');
  static const DiscountType Percentage =
      DiscountType._(1, _omitEnumNames ? '' : 'Percentage');
  static const DiscountType FixedAmount =
      DiscountType._(2, _omitEnumNames ? '' : 'FixedAmount');

  static const $core.List<DiscountType> values = <DiscountType>[
    None,
    Percentage,
    FixedAmount,
  ];

  static final $core.List<DiscountType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DiscountType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DiscountType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
