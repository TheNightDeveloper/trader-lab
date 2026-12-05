// This is a generated file - do not edit.
//
// Generated from lab/v1/pnl.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PerpetualSide extends $pb.ProtobufEnum {
  static const PerpetualSide PERPETUAL_SIDE_UNSPECIFIED =
      PerpetualSide._(0, _omitEnumNames ? '' : 'PERPETUAL_SIDE_UNSPECIFIED');
  static const PerpetualSide PERPETUAL_SIDE_LONG =
      PerpetualSide._(1, _omitEnumNames ? '' : 'PERPETUAL_SIDE_LONG');
  static const PerpetualSide PERPETUAL_SIDE_SHORT =
      PerpetualSide._(2, _omitEnumNames ? '' : 'PERPETUAL_SIDE_SHORT');

  static const $core.List<PerpetualSide> values = <PerpetualSide>[
    PERPETUAL_SIDE_UNSPECIFIED,
    PERPETUAL_SIDE_LONG,
    PERPETUAL_SIDE_SHORT,
  ];

  static final $core.List<PerpetualSide?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PerpetualSide? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PerpetualSide._(super.value, super.name);
}

class PerpetualStopBasis extends $pb.ProtobufEnum {
  static const PerpetualStopBasis PERPETUAL_STOP_BASIS_UNSPECIFIED =
      PerpetualStopBasis._(
          0, _omitEnumNames ? '' : 'PERPETUAL_STOP_BASIS_UNSPECIFIED');
  static const PerpetualStopBasis PERPETUAL_STOP_BASIS_LAST =
      PerpetualStopBasis._(
          1, _omitEnumNames ? '' : 'PERPETUAL_STOP_BASIS_LAST');
  static const PerpetualStopBasis PERPETUAL_STOP_BASIS_MARK =
      PerpetualStopBasis._(
          2, _omitEnumNames ? '' : 'PERPETUAL_STOP_BASIS_MARK');

  static const $core.List<PerpetualStopBasis> values = <PerpetualStopBasis>[
    PERPETUAL_STOP_BASIS_UNSPECIFIED,
    PERPETUAL_STOP_BASIS_LAST,
    PERPETUAL_STOP_BASIS_MARK,
  ];

  static final $core.List<PerpetualStopBasis?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PerpetualStopBasis? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PerpetualStopBasis._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
