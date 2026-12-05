// This is a generated file - do not edit.
//
// Generated from lab/v1/pnl.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'common.pbjson.dart' as $0;
import 'report.pbjson.dart' as $1;

@$core.Deprecated('Use perpetualSideDescriptor instead')
const PerpetualSide$json = {
  '1': 'PerpetualSide',
  '2': [
    {'1': 'PERPETUAL_SIDE_UNSPECIFIED', '2': 0},
    {'1': 'PERPETUAL_SIDE_LONG', '2': 1},
    {'1': 'PERPETUAL_SIDE_SHORT', '2': 2},
  ],
};

/// Descriptor for `PerpetualSide`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List perpetualSideDescriptor = $convert.base64Decode(
    'Cg1QZXJwZXR1YWxTaWRlEh4KGlBFUlBFVFVBTF9TSURFX1VOU1BFQ0lGSUVEEAASFwoTUEVSUE'
    'VUVUFMX1NJREVfTE9ORxABEhgKFFBFUlBFVFVBTF9TSURFX1NIT1JUEAI=');

@$core.Deprecated('Use perpetualStopBasisDescriptor instead')
const PerpetualStopBasis$json = {
  '1': 'PerpetualStopBasis',
  '2': [
    {'1': 'PERPETUAL_STOP_BASIS_UNSPECIFIED', '2': 0},
    {'1': 'PERPETUAL_STOP_BASIS_LAST', '2': 1},
    {'1': 'PERPETUAL_STOP_BASIS_MARK', '2': 2},
  ],
};

/// Descriptor for `PerpetualStopBasis`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List perpetualStopBasisDescriptor = $convert.base64Decode(
    'ChJQZXJwZXR1YWxTdG9wQmFzaXMSJAogUEVSUEVUVUFMX1NUT1BfQkFTSVNfVU5TUEVDSUZJRU'
    'QQABIdChlQRVJQRVRVQUxfU1RPUF9CQVNJU19MQVNUEAESHQoZUEVSUEVUVUFMX1NUT1BfQkFT'
    'SVNfTUFSSxAC');

@$core.Deprecated('Use recalculateRequestDescriptor instead')
const RecalculateRequest$json = {
  '1': 'RecalculateRequest',
  '2': [
    {'1': 'report_id', '3': 1, '4': 1, '5': 9, '10': 'reportId'},
    {
      '1': 'capital',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'capital'
    },
    {
      '1': 'position_size',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'positionSize'
    },
    {'1': 'fee', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'fee'},
    {
      '1': 'slippage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'slippage'
    },
    {'1': 'fx_rate_id', '3': 6, '4': 1, '5': 3, '10': 'fxRateId'},
  ],
};

/// Descriptor for `RecalculateRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recalculateRequestDescriptor = $convert.base64Decode(
    'ChJSZWNhbGN1bGF0ZVJlcXVlc3QSGwoJcmVwb3J0X2lkGAEgASgJUghyZXBvcnRJZBInCgdjYX'
    'BpdGFsGAIgASgLMg0ubGFiLnYxLk1vbmV5UgdjYXBpdGFsEjQKDXBvc2l0aW9uX3NpemUYAyAB'
    'KAsyDy5sYWIudjEuRGVjaW1hbFIMcG9zaXRpb25TaXplEiEKA2ZlZRgEIAEoCzIPLmxhYi52MS'
    '5EZWNpbWFsUgNmZWUSKwoIc2xpcHBhZ2UYBSABKAsyDy5sYWIudjEuRGVjaW1hbFIIc2xpcHBh'
    'Z2USHAoKZnhfcmF0ZV9pZBgGIAEoA1IIZnhSYXRlSWQ=');

@$core.Deprecated('Use waterfallDescriptor instead')
const Waterfall$json = {
  '1': 'Waterfall',
  '2': [
    {
      '1': 'gross',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'gross'
    },
    {'1': 'fees', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'fees'},
    {
      '1': 'slippage',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'slippage'
    },
    {'1': 'net', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'net'},
  ],
};

/// Descriptor for `Waterfall`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List waterfallDescriptor = $convert.base64Decode(
    'CglXYXRlcmZhbGwSIwoFZ3Jvc3MYASABKAsyDS5sYWIudjEuTW9uZXlSBWdyb3NzEiEKBGZlZX'
    'MYAiABKAsyDS5sYWIudjEuTW9uZXlSBGZlZXMSKQoIc2xpcHBhZ2UYAyABKAsyDS5sYWIudjEu'
    'TW9uZXlSCHNsaXBwYWdlEh8KA25ldBgEIAEoCzINLmxhYi52MS5Nb25leVIDbmV0');

@$core.Deprecated('Use recalculateResponseDescriptor instead')
const RecalculateResponse$json = {
  '1': 'RecalculateResponse',
  '2': [
    {
      '1': 'capital',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'capital'
    },
    {
      '1': 'position_size',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'positionSize'
    },
    {'1': 'fee', '3': 3, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'fee'},
    {
      '1': 'slippage',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'slippage'
    },
    {
      '1': 'waterfall',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Waterfall',
      '10': 'waterfall'
    },
    {
      '1': 'metrics',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Metric',
      '10': 'metrics'
    },
    {
      '1': 'equity',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.EquityPoint',
      '10': 'equity'
    },
    {
      '1': 'trades',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.TradeRow',
      '10': 'trades'
    },
    {
      '1': 'break_even_fee',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'breakEvenFee'
    },
    {'1': 'verdict', '3': 10, '4': 1, '5': 9, '10': 'verdict'},
    {'1': 'tone', '3': 11, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'sentence', '3': 12, '4': 1, '5': 9, '10': 'sentence'},
    {
      '1': 'original_net',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'originalNet'
    },
    {
      '1': 'net_toman',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'netToman'
    },
    {
      '1': 'final_equity_toman',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'finalEquityToman'
    },
  ],
};

/// Descriptor for `RecalculateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recalculateResponseDescriptor = $convert.base64Decode(
    'ChNSZWNhbGN1bGF0ZVJlc3BvbnNlEicKB2NhcGl0YWwYASABKAsyDS5sYWIudjEuTW9uZXlSB2'
    'NhcGl0YWwSNAoNcG9zaXRpb25fc2l6ZRgCIAEoCzIPLmxhYi52MS5EZWNpbWFsUgxwb3NpdGlv'
    'blNpemUSIQoDZmVlGAMgASgLMg8ubGFiLnYxLkRlY2ltYWxSA2ZlZRIrCghzbGlwcGFnZRgEIA'
    'EoCzIPLmxhYi52MS5EZWNpbWFsUghzbGlwcGFnZRIvCgl3YXRlcmZhbGwYBSABKAsyES5sYWIu'
    'djEuV2F0ZXJmYWxsUgl3YXRlcmZhbGwSKAoHbWV0cmljcxgGIAMoCzIOLmxhYi52MS5NZXRyaW'
    'NSB21ldHJpY3MSKwoGZXF1aXR5GAcgAygLMhMubGFiLnYxLkVxdWl0eVBvaW50UgZlcXVpdHkS'
    'KAoGdHJhZGVzGAggAygLMhAubGFiLnYxLlRyYWRlUm93UgZ0cmFkZXMSNQoOYnJlYWtfZXZlbl'
    '9mZWUYCSABKAsyDy5sYWIudjEuRGVjaW1hbFIMYnJlYWtFdmVuRmVlEhgKB3ZlcmRpY3QYCiAB'
    'KAlSB3ZlcmRpY3QSEgoEdG9uZRgLIAEoCVIEdG9uZRIaCghzZW50ZW5jZRgMIAEoCVIIc2VudG'
    'VuY2USMAoMb3JpZ2luYWxfbmV0GA0gASgLMg0ubGFiLnYxLk1vbmV5UgtvcmlnaW5hbE5ldBIq'
    'CgluZXRfdG9tYW4YDiABKAsyDS5sYWIudjEuTW9uZXlSCG5ldFRvbWFuEjsKEmZpbmFsX2VxdW'
    'l0eV90b21hbhgPIAEoCzINLmxhYi52MS5Nb25leVIQZmluYWxFcXVpdHlUb21hbg==');

@$core.Deprecated('Use calculateTradeRequestDescriptor instead')
const CalculateTradeRequest$json = {
  '1': 'CalculateTradeRequest',
  '2': [
    {
      '1': 'entry',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'entry'
    },
    {'1': 'exit', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'exit'},
    {
      '1': 'amount',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'amount'
    },
    {'1': 'fee', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'fee'},
    {
      '1': 'slippage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'slippage'
    },
    {'1': 'fx_rate_id', '3': 6, '4': 1, '5': 3, '10': 'fxRateId'},
  ],
};

/// Descriptor for `CalculateTradeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calculateTradeRequestDescriptor = $convert.base64Decode(
    'ChVDYWxjdWxhdGVUcmFkZVJlcXVlc3QSIwoFZW50cnkYASABKAsyDS5sYWIudjEuTW9uZXlSBW'
    'VudHJ5EiEKBGV4aXQYAiABKAsyDS5sYWIudjEuTW9uZXlSBGV4aXQSJQoGYW1vdW50GAMgASgL'
    'Mg0ubGFiLnYxLk1vbmV5UgZhbW91bnQSIQoDZmVlGAQgASgLMg8ubGFiLnYxLkRlY2ltYWxSA2'
    'ZlZRIrCghzbGlwcGFnZRgFIAEoCzIPLmxhYi52MS5EZWNpbWFsUghzbGlwcGFnZRIcCgpmeF9y'
    'YXRlX2lkGAYgASgDUghmeFJhdGVJZA==');

@$core.Deprecated('Use tradeLegDescriptor instead')
const TradeLeg$json = {
  '1': 'TradeLeg',
  '2': [
    {
      '1': 'ref_price',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'refPrice'
    },
    {
      '1': 'price',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'price'
    },
    {
      '1': 'ref_value',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'refValue'
    },
    {
      '1': 'value',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'value'
    },
    {
      '1': 'slippage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'slippage'
    },
    {'1': 'fee', '3': 6, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'fee'},
  ],
};

/// Descriptor for `TradeLeg`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List tradeLegDescriptor = $convert.base64Decode(
    'CghUcmFkZUxlZxIqCglyZWZfcHJpY2UYASABKAsyDS5sYWIudjEuTW9uZXlSCHJlZlByaWNlEi'
    'MKBXByaWNlGAIgASgLMg0ubGFiLnYxLk1vbmV5UgVwcmljZRIqCglyZWZfdmFsdWUYAyABKAsy'
    'DS5sYWIudjEuTW9uZXlSCHJlZlZhbHVlEiMKBXZhbHVlGAQgASgLMg0ubGFiLnYxLk1vbmV5Ug'
    'V2YWx1ZRIpCghzbGlwcGFnZRgFIAEoCzINLmxhYi52MS5Nb25leVIIc2xpcHBhZ2USHwoDZmVl'
    'GAYgASgLMg0ubGFiLnYxLk1vbmV5UgNmZWU=');

@$core.Deprecated('Use calculateTradeResponseDescriptor instead')
const CalculateTradeResponse$json = {
  '1': 'CalculateTradeResponse',
  '2': [
    {'1': 'qty', '3': 1, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
    {'1': 'buy', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.TradeLeg', '10': 'buy'},
    {
      '1': 'sell',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.TradeLeg',
      '10': 'sell'
    },
    {
      '1': 'waterfall',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Waterfall',
      '10': 'waterfall'
    },
    {'1': 'cost', '3': 5, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'cost'},
    {
      '1': 'return',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'return'
    },
    {
      '1': 'break_even_exit',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'breakEvenExit'
    },
    {'1': 'verdict', '3': 8, '4': 1, '5': 9, '10': 'verdict'},
    {'1': 'tone', '3': 9, '4': 1, '5': 9, '10': 'tone'},
    {'1': 'sentence', '3': 10, '4': 1, '5': 9, '10': 'sentence'},
    {
      '1': 'net_toman',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'netToman'
    },
  ],
};

/// Descriptor for `CalculateTradeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calculateTradeResponseDescriptor = $convert.base64Decode(
    'ChZDYWxjdWxhdGVUcmFkZVJlc3BvbnNlEiEKA3F0eRgBIAEoCzIPLmxhYi52MS5EZWNpbWFsUg'
    'NxdHkSIgoDYnV5GAIgASgLMhAubGFiLnYxLlRyYWRlTGVnUgNidXkSJAoEc2VsbBgDIAEoCzIQ'
    'LmxhYi52MS5UcmFkZUxlZ1IEc2VsbBIvCgl3YXRlcmZhbGwYBCABKAsyES5sYWIudjEuV2F0ZX'
    'JmYWxsUgl3YXRlcmZhbGwSIQoEY29zdBgFIAEoCzINLmxhYi52MS5Nb25leVIEY29zdBInCgZy'
    'ZXR1cm4YBiABKAsyDy5sYWIudjEuRGVjaW1hbFIGcmV0dXJuEjUKD2JyZWFrX2V2ZW5fZXhpdB'
    'gHIAEoCzINLmxhYi52MS5Nb25leVINYnJlYWtFdmVuRXhpdBIYCgd2ZXJkaWN0GAggASgJUgd2'
    'ZXJkaWN0EhIKBHRvbmUYCSABKAlSBHRvbmUSGgoIc2VudGVuY2UYCiABKAlSCHNlbnRlbmNlEi'
    'oKCW5ldF90b21hbhgLIAEoCzINLmxhYi52MS5Nb25leVIIbmV0VG9tYW4=');

@$core.Deprecated('Use calculatePerpetualRequestDescriptor instead')
const CalculatePerpetualRequest$json = {
  '1': 'CalculatePerpetualRequest',
  '2': [
    {
      '1': 'side',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.PerpetualSide',
      '10': 'side'
    },
    {
      '1': 'entry',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'entry'
    },
    {'1': 'exit', '3': 3, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'exit'},
    {'1': 'qty', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
    {
      '1': 'account_equity',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'accountEquity'
    },
    {'1': 'leverage', '3': 6, '4': 1, '5': 5, '10': 'leverage'},
    {'1': 'fee', '3': 7, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'fee'},
    {
      '1': 'funding',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'funding'
    },
    {
      '1': 'mark_scenario',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualMarkScenario',
      '10': 'markScenario'
    },
  ],
};

/// Descriptor for `CalculatePerpetualRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calculatePerpetualRequestDescriptor = $convert.base64Decode(
    'ChlDYWxjdWxhdGVQZXJwZXR1YWxSZXF1ZXN0EikKBHNpZGUYASABKA4yFS5sYWIudjEuUGVycG'
    'V0dWFsU2lkZVIEc2lkZRIjCgVlbnRyeRgCIAEoCzINLmxhYi52MS5Nb25leVIFZW50cnkSIQoE'
    'ZXhpdBgDIAEoCzINLmxhYi52MS5Nb25leVIEZXhpdBIhCgNxdHkYBCABKAsyDy5sYWIudjEuRG'
    'VjaW1hbFIDcXR5EjQKDmFjY291bnRfZXF1aXR5GAUgASgLMg0ubGFiLnYxLk1vbmV5Ug1hY2Nv'
    'dW50RXF1aXR5EhoKCGxldmVyYWdlGAYgASgFUghsZXZlcmFnZRIhCgNmZWUYByABKAsyDy5sYW'
    'IudjEuRGVjaW1hbFIDZmVlEicKB2Z1bmRpbmcYCCABKAsyDS5sYWIudjEuTW9uZXlSB2Z1bmRp'
    'bmcSQgoNbWFya19zY2VuYXJpbxgJIAEoCzIdLmxhYi52MS5QZXJwZXR1YWxNYXJrU2NlbmFyaW'
    '9SDG1hcmtTY2VuYXJpbw==');

@$core.Deprecated('Use calculatePerpetualResponseDescriptor instead')
const CalculatePerpetualResponse$json = {
  '1': 'CalculatePerpetualResponse',
  '2': [
    {
      '1': 'entry_notional',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'entryNotional'
    },
    {
      '1': 'initial_margin',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'initialMargin'
    },
    {
      '1': 'gross',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'gross'
    },
    {'1': 'fees', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'fees'},
    {
      '1': 'funding',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'funding'
    },
    {'1': 'net', '3': 6, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'net'},
    {
      '1': 'margin_roi',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'marginRoi'
    },
    {
      '1': 'account_return',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'accountReturn'
    },
    {
      '1': 'mark_assessment',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualMarkAssessment',
      '10': 'markAssessment'
    },
  ],
};

/// Descriptor for `CalculatePerpetualResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List calculatePerpetualResponseDescriptor = $convert.base64Decode(
    'ChpDYWxjdWxhdGVQZXJwZXR1YWxSZXNwb25zZRI0Cg5lbnRyeV9ub3Rpb25hbBgBIAEoCzINLm'
    'xhYi52MS5Nb25leVINZW50cnlOb3Rpb25hbBI0Cg5pbml0aWFsX21hcmdpbhgCIAEoCzINLmxh'
    'Yi52MS5Nb25leVINaW5pdGlhbE1hcmdpbhIjCgVncm9zcxgDIAEoCzINLmxhYi52MS5Nb25leV'
    'IFZ3Jvc3MSIQoEZmVlcxgEIAEoCzINLmxhYi52MS5Nb25leVIEZmVlcxInCgdmdW5kaW5nGAUg'
    'ASgLMg0ubGFiLnYxLk1vbmV5UgdmdW5kaW5nEh8KA25ldBgGIAEoCzINLmxhYi52MS5Nb25leV'
    'IDbmV0Ei4KCm1hcmdpbl9yb2kYByABKAsyDy5sYWIudjEuRGVjaW1hbFIJbWFyZ2luUm9pEjYK'
    'DmFjY291bnRfcmV0dXJuGAggASgLMg8ubGFiLnYxLkRlY2ltYWxSDWFjY291bnRSZXR1cm4SSA'
    'oPbWFya19hc3Nlc3NtZW50GAkgASgLMh8ubGFiLnYxLlBlcnBldHVhbE1hcmtBc3Nlc3NtZW50'
    'Ug5tYXJrQXNzZXNzbWVudA==');

@$core.Deprecated('Use perpetualMarkScenarioDescriptor instead')
const PerpetualMarkScenario$json = {
  '1': 'PerpetualMarkScenario',
  '2': [
    {'1': 'opened_on_utc', '3': 1, '4': 1, '5': 9, '10': 'openedOnUtc'},
    {'1': 'mark', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'mark'},
    {
      '1': 'isolated_funding',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'isolatedFunding'
    },
  ],
};

/// Descriptor for `PerpetualMarkScenario`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualMarkScenarioDescriptor = $convert.base64Decode(
    'ChVQZXJwZXR1YWxNYXJrU2NlbmFyaW8SIgoNb3BlbmVkX29uX3V0YxgBIAEoCVILb3BlbmVkT2'
    '5VdGMSIQoEbWFyaxgCIAEoCzINLmxhYi52MS5Nb25leVIEbWFyaxI4ChBpc29sYXRlZF9mdW5k'
    'aW5nGAMgASgLMg0ubGFiLnYxLk1vbmV5Ug9pc29sYXRlZEZ1bmRpbmc=');

@$core.Deprecated('Use perpetualMarkAssessmentDescriptor instead')
const PerpetualMarkAssessment$json = {
  '1': 'PerpetualMarkAssessment',
  '2': [
    {
      '1': 'schedule_revision',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'scheduleRevision'
    },
    {'1': 'policy', '3': 2, '4': 1, '5': 9, '10': 'policy'},
    {
      '1': 'collateral',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'collateral'
    },
    {
      '1': 'equity_at_mark',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'equityAtMark'
    },
    {
      '1': 'maintenance_margin',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'maintenanceMargin'
    },
    {'1': 'triggered', '3': 6, '4': 1, '5': 8, '10': 'triggered'},
    {
      '1': 'trigger_mark',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'triggerMark'
    },
    {
      '1': 'free_after_open',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'freeAfterOpen'
    },
    {
      '1': 'unavailable_reason',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'unavailableReason'
    },
  ],
};

/// Descriptor for `PerpetualMarkAssessment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualMarkAssessmentDescriptor = $convert.base64Decode(
    'ChdQZXJwZXR1YWxNYXJrQXNzZXNzbWVudBIrChFzY2hlZHVsZV9yZXZpc2lvbhgBIAEoCVIQc2'
    'NoZWR1bGVSZXZpc2lvbhIWCgZwb2xpY3kYAiABKAlSBnBvbGljeRItCgpjb2xsYXRlcmFsGAMg'
    'ASgLMg0ubGFiLnYxLk1vbmV5Ugpjb2xsYXRlcmFsEjMKDmVxdWl0eV9hdF9tYXJrGAQgASgLMg'
    '0ubGFiLnYxLk1vbmV5UgxlcXVpdHlBdE1hcmsSPAoSbWFpbnRlbmFuY2VfbWFyZ2luGAUgASgL'
    'Mg0ubGFiLnYxLk1vbmV5UhFtYWludGVuYW5jZU1hcmdpbhIcCgl0cmlnZ2VyZWQYBiABKAhSCX'
    'RyaWdnZXJlZBIwCgx0cmlnZ2VyX21hcmsYByABKAsyDS5sYWIudjEuTW9uZXlSC3RyaWdnZXJN'
    'YXJrEjUKD2ZyZWVfYWZ0ZXJfb3BlbhgIIAEoCzINLmxhYi52MS5Nb25leVINZnJlZUFmdGVyT3'
    'BlbhItChJ1bmF2YWlsYWJsZV9yZWFzb24YCSABKAlSEXVuYXZhaWxhYmxlUmVhc29u');

@$core.Deprecated('Use replayPerpetualRequestDescriptor instead')
const ReplayPerpetualRequest$json = {
  '1': 'ReplayPerpetualRequest',
  '2': [
    {'1': 'archive_id', '3': 1, '4': 1, '5': 9, '10': 'archiveId'},
    {
      '1': 'funding_evidence_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'fundingEvidenceId'
    },
    {'1': 'from_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'fromUnixMs'},
    {'1': 'until_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'untilUnixMs'},
    {
      '1': 'side',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.PerpetualSide',
      '10': 'side'
    },
    {'1': 'qty', '3': 6, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
    {
      '1': 'account_equity',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'accountEquity'
    },
    {'1': 'leverage', '3': 8, '4': 1, '5': 5, '10': 'leverage'},
    {'1': 'fee', '3': 9, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'fee'},
    {'1': 'stop', '3': 10, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'stop'},
    {
      '1': 'stop_basis',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.PerpetualStopBasis',
      '10': 'stopBasis'
    },
    {
      '1': 'reduction',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualReduction',
      '10': 'reduction'
    },
    {
      '1': 'risk_limits',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualRiskLimits',
      '10': 'riskLimits'
    },
  ],
};

/// Descriptor for `ReplayPerpetualRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List replayPerpetualRequestDescriptor = $convert.base64Decode(
    'ChZSZXBsYXlQZXJwZXR1YWxSZXF1ZXN0Eh0KCmFyY2hpdmVfaWQYASABKAlSCWFyY2hpdmVJZB'
    'IuChNmdW5kaW5nX2V2aWRlbmNlX2lkGAIgASgJUhFmdW5kaW5nRXZpZGVuY2VJZBIgCgxmcm9t'
    'X3VuaXhfbXMYAyABKANSCmZyb21Vbml4TXMSIgoNdW50aWxfdW5peF9tcxgEIAEoA1ILdW50aW'
    'xVbml4TXMSKQoEc2lkZRgFIAEoDjIVLmxhYi52MS5QZXJwZXR1YWxTaWRlUgRzaWRlEiEKA3F0'
    'eRgGIAEoCzIPLmxhYi52MS5EZWNpbWFsUgNxdHkSNAoOYWNjb3VudF9lcXVpdHkYByABKAsyDS'
    '5sYWIudjEuTW9uZXlSDWFjY291bnRFcXVpdHkSGgoIbGV2ZXJhZ2UYCCABKAVSCGxldmVyYWdl'
    'EiEKA2ZlZRgJIAEoCzIPLmxhYi52MS5EZWNpbWFsUgNmZWUSIQoEc3RvcBgKIAEoCzINLmxhYi'
    '52MS5Nb25leVIEc3RvcBI5CgpzdG9wX2Jhc2lzGAsgASgOMhoubGFiLnYxLlBlcnBldHVhbFN0'
    'b3BCYXNpc1IJc3RvcEJhc2lzEjgKCXJlZHVjdGlvbhgMIAEoCzIaLmxhYi52MS5QZXJwZXR1YW'
    'xSZWR1Y3Rpb25SCXJlZHVjdGlvbhI8CgtyaXNrX2xpbWl0cxgNIAEoCzIbLmxhYi52MS5QZXJw'
    'ZXR1YWxSaXNrTGltaXRzUgpyaXNrTGltaXRz');

@$core.Deprecated('Use perpetualRiskLimitsDescriptor instead')
const PerpetualRiskLimits$json = {
  '1': 'PerpetualRiskLimits',
  '2': [
    {
      '1': 'loss_budget',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'lossBudget'
    },
    {
      '1': 'last_fill_at_stop',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'lastFillAtStop'
    },
    {
      '1': 'mark_buffer',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'markBuffer'
    },
  ],
};

/// Descriptor for `PerpetualRiskLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualRiskLimitsDescriptor = $convert.base64Decode(
    'ChNQZXJwZXR1YWxSaXNrTGltaXRzEi4KC2xvc3NfYnVkZ2V0GAEgASgLMg0ubGFiLnYxLk1vbm'
    'V5Ugpsb3NzQnVkZ2V0EjgKEWxhc3RfZmlsbF9hdF9zdG9wGAIgASgLMg0ubGFiLnYxLk1vbmV5'
    'Ug5sYXN0RmlsbEF0U3RvcBIwCgttYXJrX2J1ZmZlchgDIAEoCzIPLmxhYi52MS5EZWNpbWFsUg'
    'ptYXJrQnVmZmVy');

@$core.Deprecated('Use perpetualRiskSizeDescriptor instead')
const PerpetualRiskSize$json = {
  '1': 'PerpetualRiskSize',
  '2': [
    {'1': 'qty', '3': 1, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
    {
      '1': 'modeled_loss',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'modeledLoss'
    },
    {
      '1': 'buffer_mark',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'bufferMark'
    },
  ],
};

/// Descriptor for `PerpetualRiskSize`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualRiskSizeDescriptor = $convert.base64Decode(
    'ChFQZXJwZXR1YWxSaXNrU2l6ZRIhCgNxdHkYASABKAsyDy5sYWIudjEuRGVjaW1hbFIDcXR5Ej'
    'AKDG1vZGVsZWRfbG9zcxgCIAEoCzINLmxhYi52MS5Nb25leVILbW9kZWxlZExvc3MSLgoLYnVm'
    'ZmVyX21hcmsYAyABKAsyDS5sYWIudjEuTW9uZXlSCmJ1ZmZlck1hcms=');

@$core.Deprecated('Use perpetualReductionDescriptor instead')
const PerpetualReduction$json = {
  '1': 'PerpetualReduction',
  '2': [
    {'1': 'at_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'atUnixMs'},
    {'1': 'qty', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
  ],
};

/// Descriptor for `PerpetualReduction`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualReductionDescriptor = $convert.base64Decode(
    'ChJQZXJwZXR1YWxSZWR1Y3Rpb24SHAoKYXRfdW5peF9tcxgBIAEoA1IIYXRVbml4TXMSIQoDcX'
    'R5GAIgASgLMg8ubGFiLnYxLkRlY2ltYWxSA3F0eQ==');

@$core.Deprecated('Use replayPerpetualResponseDescriptor instead')
const ReplayPerpetualResponse$json = {
  '1': 'ReplayPerpetualResponse',
  '2': [
    {'1': 'archive_id', '3': 1, '4': 1, '5': 9, '10': 'archiveId'},
    {
      '1': 'funding_evidence_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'fundingEvidenceId'
    },
    {
      '1': 'schedule_revision',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'scheduleRevision'
    },
    {'1': 'policy', '3': 4, '4': 1, '5': 9, '10': 'policy'},
    {
      '1': 'entry_notional',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'entryNotional'
    },
    {
      '1': 'initial_margin',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'initialMargin'
    },
    {
      '1': 'final_balance',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'finalBalance'
    },
    {
      '1': 'gross',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'gross'
    },
    {'1': 'fees', '3': 9, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'fees'},
    {
      '1': 'funding',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'funding'
    },
    {
      '1': 'deficit',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'deficit'
    },
    {
      '1': 'events',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.PerpetualReplayEvent',
      '10': 'events'
    },
    {
      '1': 'risk_size',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualRiskSize',
      '10': 'riskSize'
    },
  ],
};

/// Descriptor for `ReplayPerpetualResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List replayPerpetualResponseDescriptor = $convert.base64Decode(
    'ChdSZXBsYXlQZXJwZXR1YWxSZXNwb25zZRIdCgphcmNoaXZlX2lkGAEgASgJUglhcmNoaXZlSW'
    'QSLgoTZnVuZGluZ19ldmlkZW5jZV9pZBgCIAEoCVIRZnVuZGluZ0V2aWRlbmNlSWQSKwoRc2No'
    'ZWR1bGVfcmV2aXNpb24YAyABKAlSEHNjaGVkdWxlUmV2aXNpb24SFgoGcG9saWN5GAQgASgJUg'
    'Zwb2xpY3kSNAoOZW50cnlfbm90aW9uYWwYBSABKAsyDS5sYWIudjEuTW9uZXlSDWVudHJ5Tm90'
    'aW9uYWwSNAoOaW5pdGlhbF9tYXJnaW4YBiABKAsyDS5sYWIudjEuTW9uZXlSDWluaXRpYWxNYX'
    'JnaW4SMgoNZmluYWxfYmFsYW5jZRgHIAEoCzINLmxhYi52MS5Nb25leVIMZmluYWxCYWxhbmNl'
    'EiMKBWdyb3NzGAggASgLMg0ubGFiLnYxLk1vbmV5UgVncm9zcxIhCgRmZWVzGAkgASgLMg0ubG'
    'FiLnYxLk1vbmV5UgRmZWVzEicKB2Z1bmRpbmcYCiABKAsyDS5sYWIudjEuTW9uZXlSB2Z1bmRp'
    'bmcSJwoHZGVmaWNpdBgLIAEoCzINLmxhYi52MS5Nb25leVIHZGVmaWNpdBI0CgZldmVudHMYDC'
    'ADKAsyHC5sYWIudjEuUGVycGV0dWFsUmVwbGF5RXZlbnRSBmV2ZW50cxI2CglyaXNrX3NpemUY'
    'DSABKAsyGS5sYWIudjEuUGVycGV0dWFsUmlza1NpemVSCHJpc2tTaXpl');

@$core.Deprecated('Use perpetualReplayEventDescriptor instead')
const PerpetualReplayEvent$json = {
  '1': 'PerpetualReplayEvent',
  '2': [
    {'1': 'at_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'atUnixMs'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'qty', '3': 3, '4': 1, '5': 11, '6': '.lab.v1.Decimal', '10': 'qty'},
    {
      '1': 'price',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'price'
    },
    {
      '1': 'gross',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'gross'
    },
    {'1': 'fee', '3': 6, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'fee'},
    {
      '1': 'funding',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'funding'
    },
    {
      '1': 'deficit',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'deficit'
    },
    {'1': 'stop_also_touched', '3': 9, '4': 1, '5': 8, '10': 'stopAlsoTouched'},
  ],
};

/// Descriptor for `PerpetualReplayEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualReplayEventDescriptor = $convert.base64Decode(
    'ChRQZXJwZXR1YWxSZXBsYXlFdmVudBIcCgphdF91bml4X21zGAEgASgDUghhdFVuaXhNcxISCg'
    'RraW5kGAIgASgJUgRraW5kEiEKA3F0eRgDIAEoCzIPLmxhYi52MS5EZWNpbWFsUgNxdHkSIwoF'
    'cHJpY2UYBCABKAsyDS5sYWIudjEuTW9uZXlSBXByaWNlEiMKBWdyb3NzGAUgASgLMg0ubGFiLn'
    'YxLk1vbmV5UgVncm9zcxIfCgNmZWUYBiABKAsyDS5sYWIudjEuTW9uZXlSA2ZlZRInCgdmdW5k'
    'aW5nGAcgASgLMg0ubGFiLnYxLk1vbmV5UgdmdW5kaW5nEicKB2RlZmljaXQYCCABKAsyDS5sYW'
    'IudjEuTW9uZXlSB2RlZmljaXQSKgoRc3RvcF9hbHNvX3RvdWNoZWQYCSABKAhSD3N0b3BBbHNv'
    'VG91Y2hlZA==');

const $core.Map<$core.String, $core.dynamic> PnlServiceBase$json = {
  '1': 'PnlService',
  '2': [
    {
      '1': 'Recalculate',
      '2': '.lab.v1.RecalculateRequest',
      '3': '.lab.v1.RecalculateResponse'
    },
    {
      '1': 'CalculateTrade',
      '2': '.lab.v1.CalculateTradeRequest',
      '3': '.lab.v1.CalculateTradeResponse'
    },
    {
      '1': 'CalculatePerpetual',
      '2': '.lab.v1.CalculatePerpetualRequest',
      '3': '.lab.v1.CalculatePerpetualResponse'
    },
    {
      '1': 'ReplayPerpetual',
      '2': '.lab.v1.ReplayPerpetualRequest',
      '3': '.lab.v1.ReplayPerpetualResponse'
    },
  ],
};

@$core.Deprecated('Use pnlServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    PnlServiceBase$messageJson = {
  '.lab.v1.RecalculateRequest': RecalculateRequest$json,
  '.lab.v1.Money': $0.Money$json,
  '.lab.v1.Decimal': $0.Decimal$json,
  '.lab.v1.RecalculateResponse': RecalculateResponse$json,
  '.lab.v1.Waterfall': Waterfall$json,
  '.lab.v1.Metric': $0.Metric$json,
  '.lab.v1.EquityPoint': $0.EquityPoint$json,
  '.lab.v1.TradeRow': $1.TradeRow$json,
  '.lab.v1.CalculateTradeRequest': CalculateTradeRequest$json,
  '.lab.v1.CalculateTradeResponse': CalculateTradeResponse$json,
  '.lab.v1.TradeLeg': TradeLeg$json,
  '.lab.v1.CalculatePerpetualRequest': CalculatePerpetualRequest$json,
  '.lab.v1.PerpetualMarkScenario': PerpetualMarkScenario$json,
  '.lab.v1.CalculatePerpetualResponse': CalculatePerpetualResponse$json,
  '.lab.v1.PerpetualMarkAssessment': PerpetualMarkAssessment$json,
  '.lab.v1.ReplayPerpetualRequest': ReplayPerpetualRequest$json,
  '.lab.v1.PerpetualReduction': PerpetualReduction$json,
  '.lab.v1.PerpetualRiskLimits': PerpetualRiskLimits$json,
  '.lab.v1.ReplayPerpetualResponse': ReplayPerpetualResponse$json,
  '.lab.v1.PerpetualReplayEvent': PerpetualReplayEvent$json,
  '.lab.v1.PerpetualRiskSize': PerpetualRiskSize$json,
};

/// Descriptor for `PnlService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List pnlServiceDescriptor = $convert.base64Decode(
    'CgpQbmxTZXJ2aWNlEkYKC1JlY2FsY3VsYXRlEhoubGFiLnYxLlJlY2FsY3VsYXRlUmVxdWVzdB'
    'obLmxhYi52MS5SZWNhbGN1bGF0ZVJlc3BvbnNlEk8KDkNhbGN1bGF0ZVRyYWRlEh0ubGFiLnYx'
    'LkNhbGN1bGF0ZVRyYWRlUmVxdWVzdBoeLmxhYi52MS5DYWxjdWxhdGVUcmFkZVJlc3BvbnNlEl'
    'sKEkNhbGN1bGF0ZVBlcnBldHVhbBIhLmxhYi52MS5DYWxjdWxhdGVQZXJwZXR1YWxSZXF1ZXN0'
    'GiIubGFiLnYxLkNhbGN1bGF0ZVBlcnBldHVhbFJlc3BvbnNlElIKD1JlcGxheVBlcnBldHVhbB'
    'IeLmxhYi52MS5SZXBsYXlQZXJwZXR1YWxSZXF1ZXN0Gh8ubGFiLnYxLlJlcGxheVBlcnBldHVh'
    'bFJlc3BvbnNl');
