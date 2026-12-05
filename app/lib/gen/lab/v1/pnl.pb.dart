// This is a generated file - do not edit.
//
// Generated from lab/v1/pnl.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'common.pb.dart' as $0;
import 'pnl.pbenum.dart';
import 'report.pb.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'pnl.pbenum.dart';

class RecalculateRequest extends $pb.GeneratedMessage {
  factory RecalculateRequest({
    $core.String? reportId,
    $0.Money? capital,
    $0.Decimal? positionSize,
    $0.Decimal? fee,
    $0.Decimal? slippage,
    $fixnum.Int64? fxRateId,
  }) {
    final result = RecalculateRequest._();
    if (reportId != null) result.reportId = reportId;
    if (capital != null) result.capital = capital;
    if (positionSize != null) result.positionSize = positionSize;
    if (fee != null) result.fee = fee;
    if (slippage != null) result.slippage = slippage;
    if (fxRateId != null) result.fxRateId = fxRateId;
    return result;
  }

  RecalculateRequest._();

  factory RecalculateRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecalculateRequest()..mergeFromBuffer(data, registry);
  factory RecalculateRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecalculateRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RecalculateRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: RecalculateRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'reportId')
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'capital',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(3, _omitFieldNames ? '' : 'positionSize',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(4, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(5, _omitFieldNames ? '' : 'slippage',
        subBuilder: $0.Decimal.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'fxRateId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecalculateRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecalculateRequest copyWith(void Function(RecalculateRequest) updates) =>
      super.copyWith((message) => updates(message as RecalculateRequest))
          as RecalculateRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RecalculateRequest() / RecalculateRequest.new instead')
  static RecalculateRequest create() => RecalculateRequest._();
  static $pb.GeneratedMessage $_createMessage() => RecalculateRequest._();
  @$core.override
  RecalculateRequest createEmptyInstance() => RecalculateRequest._();
  @$core.pragma('dart2js:noInline')
  static RecalculateRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RecalculateRequest>(
          RecalculateRequest.$_createMessage);
  static RecalculateRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get reportId => $_getSZ(0);
  @$pb.TagNumber(1)
  set reportId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportId() => $_clearField(1);

  /// Unset fields keep the setting of the report.
  @$pb.TagNumber(2)
  $0.Money get capital => $_getN(1);
  @$pb.TagNumber(2)
  set capital($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCapital() => $_has(1);
  @$pb.TagNumber(2)
  void clearCapital() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureCapital() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Decimal get positionSize => $_getN(2);
  @$pb.TagNumber(3)
  set positionSize($0.Decimal value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPositionSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPositionSize() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Decimal ensurePositionSize() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Decimal get fee => $_getN(3);
  @$pb.TagNumber(4)
  set fee($0.Decimal value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFee() => $_has(3);
  @$pb.TagNumber(4)
  void clearFee() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Decimal ensureFee() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Decimal get slippage => $_getN(4);
  @$pb.TagNumber(5)
  set slippage($0.Decimal value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSlippage() => $_has(4);
  @$pb.TagNumber(5)
  void clearSlippage() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Decimal ensureSlippage() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get fxRateId => $_getI64(5);
  @$pb.TagNumber(6)
  set fxRateId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFxRateId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFxRateId() => $_clearField(6);
}

class Waterfall extends $pb.GeneratedMessage {
  factory Waterfall({
    $0.Money? gross,
    $0.Money? fees,
    $0.Money? slippage,
    $0.Money? net,
  }) {
    final result = Waterfall._();
    if (gross != null) result.gross = gross;
    if (fees != null) result.fees = fees;
    if (slippage != null) result.slippage = slippage;
    if (net != null) result.net = net;
    return result;
  }

  Waterfall._();

  factory Waterfall.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Waterfall()..mergeFromBuffer(data, registry);
  factory Waterfall.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Waterfall()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Waterfall',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: Waterfall.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'gross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'fees',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'slippage',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'net',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Waterfall clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Waterfall copyWith(void Function(Waterfall) updates) =>
      super.copyWith((message) => updates(message as Waterfall)) as Waterfall;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Waterfall() / Waterfall.new instead')
  static Waterfall create() => Waterfall._();
  static $pb.GeneratedMessage $_createMessage() => Waterfall._();
  @$core.override
  Waterfall createEmptyInstance() => Waterfall._();
  @$core.pragma('dart2js:noInline')
  static Waterfall getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Waterfall>(Waterfall.$_createMessage);
  static Waterfall? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get gross => $_getN(0);
  @$pb.TagNumber(1)
  set gross($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGross() => $_has(0);
  @$pb.TagNumber(1)
  void clearGross() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureGross() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get fees => $_getN(1);
  @$pb.TagNumber(2)
  set fees($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFees() => $_has(1);
  @$pb.TagNumber(2)
  void clearFees() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureFees() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get slippage => $_getN(2);
  @$pb.TagNumber(3)
  set slippage($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSlippage() => $_has(2);
  @$pb.TagNumber(3)
  void clearSlippage() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureSlippage() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get net => $_getN(3);
  @$pb.TagNumber(4)
  set net($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasNet() => $_has(3);
  @$pb.TagNumber(4)
  void clearNet() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureNet() => $_ensure(3);
}

class RecalculateResponse extends $pb.GeneratedMessage {
  factory RecalculateResponse({
    $0.Money? capital,
    $0.Decimal? positionSize,
    $0.Decimal? fee,
    $0.Decimal? slippage,
    Waterfall? waterfall,
    $core.Iterable<$0.Metric>? metrics,
    $core.Iterable<$0.EquityPoint>? equity,
    $core.Iterable<$1.TradeRow>? trades,
    $0.Decimal? breakEvenFee,
    $core.String? verdict,
    $core.String? tone,
    $core.String? sentence,
    $0.Money? originalNet,
    $0.Money? netToman,
    $0.Money? finalEquityToman,
  }) {
    final result = RecalculateResponse._();
    if (capital != null) result.capital = capital;
    if (positionSize != null) result.positionSize = positionSize;
    if (fee != null) result.fee = fee;
    if (slippage != null) result.slippage = slippage;
    if (waterfall != null) result.waterfall = waterfall;
    if (metrics != null) result.metrics.addAll(metrics);
    if (equity != null) result.equity.addAll(equity);
    if (trades != null) result.trades.addAll(trades);
    if (breakEvenFee != null) result.breakEvenFee = breakEvenFee;
    if (verdict != null) result.verdict = verdict;
    if (tone != null) result.tone = tone;
    if (sentence != null) result.sentence = sentence;
    if (originalNet != null) result.originalNet = originalNet;
    if (netToman != null) result.netToman = netToman;
    if (finalEquityToman != null) result.finalEquityToman = finalEquityToman;
    return result;
  }

  RecalculateResponse._();

  factory RecalculateResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecalculateResponse()..mergeFromBuffer(data, registry);
  factory RecalculateResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecalculateResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RecalculateResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: RecalculateResponse.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'capital',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(2, _omitFieldNames ? '' : 'positionSize',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(3, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(4, _omitFieldNames ? '' : 'slippage',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<Waterfall>(5, _omitFieldNames ? '' : 'waterfall',
        subBuilder: Waterfall.$_createMessage)
    ..pPM<$0.Metric>(6, _omitFieldNames ? '' : 'metrics',
        subBuilder: $0.Metric.$_createMessage)
    ..pPM<$0.EquityPoint>(7, _omitFieldNames ? '' : 'equity',
        subBuilder: $0.EquityPoint.$_createMessage)
    ..pPM<$1.TradeRow>(8, _omitFieldNames ? '' : 'trades',
        subBuilder: $1.TradeRow.$_createMessage)
    ..aOM<$0.Decimal>(9, _omitFieldNames ? '' : 'breakEvenFee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOS(10, _omitFieldNames ? '' : 'verdict')
    ..aOS(11, _omitFieldNames ? '' : 'tone')
    ..aOS(12, _omitFieldNames ? '' : 'sentence')
    ..aOM<$0.Money>(13, _omitFieldNames ? '' : 'originalNet',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(14, _omitFieldNames ? '' : 'netToman',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(15, _omitFieldNames ? '' : 'finalEquityToman',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecalculateResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecalculateResponse copyWith(void Function(RecalculateResponse) updates) =>
      super.copyWith((message) => updates(message as RecalculateResponse))
          as RecalculateResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RecalculateResponse() / RecalculateResponse.new instead')
  static RecalculateResponse create() => RecalculateResponse._();
  static $pb.GeneratedMessage $_createMessage() => RecalculateResponse._();
  @$core.override
  RecalculateResponse createEmptyInstance() => RecalculateResponse._();
  @$core.pragma('dart2js:noInline')
  static RecalculateResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RecalculateResponse>(
          RecalculateResponse.$_createMessage);
  static RecalculateResponse? _defaultInstance;

  /// Settings actually used (defaults filled in), so the UI can reset to them.
  @$pb.TagNumber(1)
  $0.Money get capital => $_getN(0);
  @$pb.TagNumber(1)
  set capital($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCapital() => $_has(0);
  @$pb.TagNumber(1)
  void clearCapital() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureCapital() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Decimal get positionSize => $_getN(1);
  @$pb.TagNumber(2)
  set positionSize($0.Decimal value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPositionSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPositionSize() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Decimal ensurePositionSize() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Decimal get fee => $_getN(2);
  @$pb.TagNumber(3)
  set fee($0.Decimal value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFee() => $_has(2);
  @$pb.TagNumber(3)
  void clearFee() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Decimal ensureFee() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Decimal get slippage => $_getN(3);
  @$pb.TagNumber(4)
  set slippage($0.Decimal value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSlippage() => $_has(3);
  @$pb.TagNumber(4)
  void clearSlippage() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Decimal ensureSlippage() => $_ensure(3);

  @$pb.TagNumber(5)
  Waterfall get waterfall => $_getN(4);
  @$pb.TagNumber(5)
  set waterfall(Waterfall value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasWaterfall() => $_has(4);
  @$pb.TagNumber(5)
  void clearWaterfall() => $_clearField(5);
  @$pb.TagNumber(5)
  Waterfall ensureWaterfall() => $_ensure(4);

  @$pb.TagNumber(6)
  $pb.PbList<$0.Metric> get metrics => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<$0.EquityPoint> get equity => $_getList(6);

  @$pb.TagNumber(8)
  $pb.PbList<$1.TradeRow> get trades => $_getList(7);

  @$pb.TagNumber(9)
  $0.Decimal get breakEvenFee => $_getN(8);
  @$pb.TagNumber(9)
  set breakEvenFee($0.Decimal value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasBreakEvenFee() => $_has(8);
  @$pb.TagNumber(9)
  void clearBreakEvenFee() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Decimal ensureBreakEvenFee() => $_ensure(8);

  @$pb.TagNumber(10)
  $core.String get verdict => $_getSZ(9);
  @$pb.TagNumber(10)
  set verdict($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasVerdict() => $_has(9);
  @$pb.TagNumber(10)
  void clearVerdict() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get tone => $_getSZ(10);
  @$pb.TagNumber(11)
  set tone($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTone() => $_has(10);
  @$pb.TagNumber(11)
  void clearTone() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get sentence => $_getSZ(11);
  @$pb.TagNumber(12)
  set sentence($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSentence() => $_has(11);
  @$pb.TagNumber(12)
  void clearSentence() => $_clearField(12);

  @$pb.TagNumber(13)
  $0.Money get originalNet => $_getN(12);
  @$pb.TagNumber(13)
  set originalNet($0.Money value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasOriginalNet() => $_has(12);
  @$pb.TagNumber(13)
  void clearOriginalNet() => $_clearField(13);
  @$pb.TagNumber(13)
  $0.Money ensureOriginalNet() => $_ensure(12);

  @$pb.TagNumber(14)
  $0.Money get netToman => $_getN(13);
  @$pb.TagNumber(14)
  set netToman($0.Money value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasNetToman() => $_has(13);
  @$pb.TagNumber(14)
  void clearNetToman() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Money ensureNetToman() => $_ensure(13);

  @$pb.TagNumber(15)
  $0.Money get finalEquityToman => $_getN(14);
  @$pb.TagNumber(15)
  set finalEquityToman($0.Money value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasFinalEquityToman() => $_has(14);
  @$pb.TagNumber(15)
  void clearFinalEquityToman() => $_clearField(15);
  @$pb.TagNumber(15)
  $0.Money ensureFinalEquityToman() => $_ensure(14);
}

class CalculateTradeRequest extends $pb.GeneratedMessage {
  factory CalculateTradeRequest({
    $0.Money? entry,
    $0.Money? exit,
    $0.Money? amount,
    $0.Decimal? fee,
    $0.Decimal? slippage,
    $fixnum.Int64? fxRateId,
  }) {
    final result = CalculateTradeRequest._();
    if (entry != null) result.entry = entry;
    if (exit != null) result.exit = exit;
    if (amount != null) result.amount = amount;
    if (fee != null) result.fee = fee;
    if (slippage != null) result.slippage = slippage;
    if (fxRateId != null) result.fxRateId = fxRateId;
    return result;
  }

  CalculateTradeRequest._();

  factory CalculateTradeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculateTradeRequest()..mergeFromBuffer(data, registry);
  factory CalculateTradeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculateTradeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CalculateTradeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: CalculateTradeRequest.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'entry',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'exit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'amount',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(4, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(5, _omitFieldNames ? '' : 'slippage',
        subBuilder: $0.Decimal.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'fxRateId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculateTradeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculateTradeRequest copyWith(
          void Function(CalculateTradeRequest) updates) =>
      super.copyWith((message) => updates(message as CalculateTradeRequest))
          as CalculateTradeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CalculateTradeRequest() / CalculateTradeRequest.new instead')
  static CalculateTradeRequest create() => CalculateTradeRequest._();
  static $pb.GeneratedMessage $_createMessage() => CalculateTradeRequest._();
  @$core.override
  CalculateTradeRequest createEmptyInstance() => CalculateTradeRequest._();
  @$core.pragma('dart2js:noInline')
  static CalculateTradeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CalculateTradeRequest>(
          CalculateTradeRequest.$_createMessage);
  static CalculateTradeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get entry => $_getN(0);
  @$pb.TagNumber(1)
  set entry($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEntry() => $_has(0);
  @$pb.TagNumber(1)
  void clearEntry() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureEntry() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get exit => $_getN(1);
  @$pb.TagNumber(2)
  set exit($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasExit() => $_has(1);
  @$pb.TagNumber(2)
  void clearExit() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureExit() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get amount => $_getN(2);
  @$pb.TagNumber(3)
  set amount($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAmount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAmount() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureAmount() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Decimal get fee => $_getN(3);
  @$pb.TagNumber(4)
  set fee($0.Decimal value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFee() => $_has(3);
  @$pb.TagNumber(4)
  void clearFee() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Decimal ensureFee() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Decimal get slippage => $_getN(4);
  @$pb.TagNumber(5)
  set slippage($0.Decimal value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSlippage() => $_has(4);
  @$pb.TagNumber(5)
  void clearSlippage() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Decimal ensureSlippage() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get fxRateId => $_getI64(5);
  @$pb.TagNumber(6)
  set fxRateId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFxRateId() => $_has(5);
  @$pb.TagNumber(6)
  void clearFxRateId() => $_clearField(6);
}

class TradeLeg extends $pb.GeneratedMessage {
  factory TradeLeg({
    $0.Money? refPrice,
    $0.Money? price,
    $0.Money? refValue,
    $0.Money? value,
    $0.Money? slippage,
    $0.Money? fee,
  }) {
    final result = TradeLeg._();
    if (refPrice != null) result.refPrice = refPrice;
    if (price != null) result.price = price;
    if (refValue != null) result.refValue = refValue;
    if (value != null) result.value = value;
    if (slippage != null) result.slippage = slippage;
    if (fee != null) result.fee = fee;
    return result;
  }

  TradeLeg._();

  factory TradeLeg.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TradeLeg()..mergeFromBuffer(data, registry);
  factory TradeLeg.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TradeLeg()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TradeLeg',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: TradeLeg.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'refPrice',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'price',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'refValue',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'value',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'slippage',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TradeLeg clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TradeLeg copyWith(void Function(TradeLeg) updates) =>
      super.copyWith((message) => updates(message as TradeLeg)) as TradeLeg;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TradeLeg() / TradeLeg.new instead')
  static TradeLeg create() => TradeLeg._();
  static $pb.GeneratedMessage $_createMessage() => TradeLeg._();
  @$core.override
  TradeLeg createEmptyInstance() => TradeLeg._();
  @$core.pragma('dart2js:noInline')
  static TradeLeg getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TradeLeg>(TradeLeg.$_createMessage);
  static TradeLeg? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get refPrice => $_getN(0);
  @$pb.TagNumber(1)
  set refPrice($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRefPrice() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefPrice() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureRefPrice() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get price => $_getN(1);
  @$pb.TagNumber(2)
  set price($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPrice() => $_has(1);
  @$pb.TagNumber(2)
  void clearPrice() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensurePrice() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get refValue => $_getN(2);
  @$pb.TagNumber(3)
  set refValue($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRefValue() => $_has(2);
  @$pb.TagNumber(3)
  void clearRefValue() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureRefValue() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get value => $_getN(3);
  @$pb.TagNumber(4)
  set value($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasValue() => $_has(3);
  @$pb.TagNumber(4)
  void clearValue() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureValue() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get slippage => $_getN(4);
  @$pb.TagNumber(5)
  set slippage($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSlippage() => $_has(4);
  @$pb.TagNumber(5)
  void clearSlippage() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureSlippage() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get fee => $_getN(5);
  @$pb.TagNumber(6)
  set fee($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasFee() => $_has(5);
  @$pb.TagNumber(6)
  void clearFee() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureFee() => $_ensure(5);
}

class CalculateTradeResponse extends $pb.GeneratedMessage {
  factory CalculateTradeResponse({
    $0.Decimal? qty,
    TradeLeg? buy,
    TradeLeg? sell,
    Waterfall? waterfall,
    $0.Money? cost,
    $0.Decimal? return_6,
    $0.Money? breakEvenExit,
    $core.String? verdict,
    $core.String? tone,
    $core.String? sentence,
    $0.Money? netToman,
  }) {
    final result = CalculateTradeResponse._();
    if (qty != null) result.qty = qty;
    if (buy != null) result.buy = buy;
    if (sell != null) result.sell = sell;
    if (waterfall != null) result.waterfall = waterfall;
    if (cost != null) result.cost = cost;
    if (return_6 != null) result.return_6 = return_6;
    if (breakEvenExit != null) result.breakEvenExit = breakEvenExit;
    if (verdict != null) result.verdict = verdict;
    if (tone != null) result.tone = tone;
    if (sentence != null) result.sentence = sentence;
    if (netToman != null) result.netToman = netToman;
    return result;
  }

  CalculateTradeResponse._();

  factory CalculateTradeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculateTradeResponse()..mergeFromBuffer(data, registry);
  factory CalculateTradeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculateTradeResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CalculateTradeResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: CalculateTradeResponse.$_createMessage)
    ..aOM<$0.Decimal>(1, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<TradeLeg>(2, _omitFieldNames ? '' : 'buy',
        subBuilder: TradeLeg.$_createMessage)
    ..aOM<TradeLeg>(3, _omitFieldNames ? '' : 'sell',
        subBuilder: TradeLeg.$_createMessage)
    ..aOM<Waterfall>(4, _omitFieldNames ? '' : 'waterfall',
        subBuilder: Waterfall.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'cost',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(6, _omitFieldNames ? '' : 'return',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'breakEvenExit',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'verdict')
    ..aOS(9, _omitFieldNames ? '' : 'tone')
    ..aOS(10, _omitFieldNames ? '' : 'sentence')
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'netToman',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculateTradeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculateTradeResponse copyWith(
          void Function(CalculateTradeResponse) updates) =>
      super.copyWith((message) => updates(message as CalculateTradeResponse))
          as CalculateTradeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CalculateTradeResponse() / CalculateTradeResponse.new instead')
  static CalculateTradeResponse create() => CalculateTradeResponse._();
  static $pb.GeneratedMessage $_createMessage() => CalculateTradeResponse._();
  @$core.override
  CalculateTradeResponse createEmptyInstance() => CalculateTradeResponse._();
  @$core.pragma('dart2js:noInline')
  static CalculateTradeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CalculateTradeResponse>(
          CalculateTradeResponse.$_createMessage);
  static CalculateTradeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Decimal get qty => $_getN(0);
  @$pb.TagNumber(1)
  set qty($0.Decimal value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasQty() => $_has(0);
  @$pb.TagNumber(1)
  void clearQty() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Decimal ensureQty() => $_ensure(0);

  @$pb.TagNumber(2)
  TradeLeg get buy => $_getN(1);
  @$pb.TagNumber(2)
  set buy(TradeLeg value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBuy() => $_has(1);
  @$pb.TagNumber(2)
  void clearBuy() => $_clearField(2);
  @$pb.TagNumber(2)
  TradeLeg ensureBuy() => $_ensure(1);

  @$pb.TagNumber(3)
  TradeLeg get sell => $_getN(2);
  @$pb.TagNumber(3)
  set sell(TradeLeg value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSell() => $_has(2);
  @$pb.TagNumber(3)
  void clearSell() => $_clearField(3);
  @$pb.TagNumber(3)
  TradeLeg ensureSell() => $_ensure(2);

  @$pb.TagNumber(4)
  Waterfall get waterfall => $_getN(3);
  @$pb.TagNumber(4)
  set waterfall(Waterfall value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasWaterfall() => $_has(3);
  @$pb.TagNumber(4)
  void clearWaterfall() => $_clearField(4);
  @$pb.TagNumber(4)
  Waterfall ensureWaterfall() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get cost => $_getN(4);
  @$pb.TagNumber(5)
  set cost($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCost() => $_has(4);
  @$pb.TagNumber(5)
  void clearCost() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureCost() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Decimal get return_6 => $_getN(5);
  @$pb.TagNumber(6)
  set return_6($0.Decimal value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasReturn_6() => $_has(5);
  @$pb.TagNumber(6)
  void clearReturn_6() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Decimal ensureReturn_6() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get breakEvenExit => $_getN(6);
  @$pb.TagNumber(7)
  set breakEvenExit($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasBreakEvenExit() => $_has(6);
  @$pb.TagNumber(7)
  void clearBreakEvenExit() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureBreakEvenExit() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get verdict => $_getSZ(7);
  @$pb.TagNumber(8)
  set verdict($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasVerdict() => $_has(7);
  @$pb.TagNumber(8)
  void clearVerdict() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get tone => $_getSZ(8);
  @$pb.TagNumber(9)
  set tone($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasTone() => $_has(8);
  @$pb.TagNumber(9)
  void clearTone() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get sentence => $_getSZ(9);
  @$pb.TagNumber(10)
  set sentence($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSentence() => $_has(9);
  @$pb.TagNumber(10)
  void clearSentence() => $_clearField(10);

  @$pb.TagNumber(11)
  $0.Money get netToman => $_getN(10);
  @$pb.TagNumber(11)
  set netToman($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasNetToman() => $_has(10);
  @$pb.TagNumber(11)
  void clearNetToman() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureNetToman() => $_ensure(10);
}

class CalculatePerpetualRequest extends $pb.GeneratedMessage {
  factory CalculatePerpetualRequest({
    PerpetualSide? side,
    $0.Money? entry,
    $0.Money? exit,
    $0.Decimal? qty,
    $0.Money? accountEquity,
    $core.int? leverage,
    $0.Decimal? fee,
    $0.Money? funding,
    PerpetualMarkScenario? markScenario,
  }) {
    final result = CalculatePerpetualRequest._();
    if (side != null) result.side = side;
    if (entry != null) result.entry = entry;
    if (exit != null) result.exit = exit;
    if (qty != null) result.qty = qty;
    if (accountEquity != null) result.accountEquity = accountEquity;
    if (leverage != null) result.leverage = leverage;
    if (fee != null) result.fee = fee;
    if (funding != null) result.funding = funding;
    if (markScenario != null) result.markScenario = markScenario;
    return result;
  }

  CalculatePerpetualRequest._();

  factory CalculatePerpetualRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculatePerpetualRequest()..mergeFromBuffer(data, registry);
  factory CalculatePerpetualRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculatePerpetualRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CalculatePerpetualRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: CalculatePerpetualRequest.$_createMessage)
    ..aE<PerpetualSide>(1, _omitFieldNames ? '' : 'side',
        enumValues: PerpetualSide.values)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'entry',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'exit',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(4, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'accountEquity',
        subBuilder: $0.Money.$_createMessage)
    ..aI(6, _omitFieldNames ? '' : 'leverage')
    ..aOM<$0.Decimal>(7, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'funding',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<PerpetualMarkScenario>(9, _omitFieldNames ? '' : 'markScenario',
        subBuilder: PerpetualMarkScenario.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculatePerpetualRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculatePerpetualRequest copyWith(
          void Function(CalculatePerpetualRequest) updates) =>
      super.copyWith((message) => updates(message as CalculatePerpetualRequest))
          as CalculatePerpetualRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CalculatePerpetualRequest() / CalculatePerpetualRequest.new instead')
  static CalculatePerpetualRequest create() => CalculatePerpetualRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      CalculatePerpetualRequest._();
  @$core.override
  CalculatePerpetualRequest createEmptyInstance() =>
      CalculatePerpetualRequest._();
  @$core.pragma('dart2js:noInline')
  static CalculatePerpetualRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CalculatePerpetualRequest>(
          CalculatePerpetualRequest.$_createMessage);
  static CalculatePerpetualRequest? _defaultInstance;

  @$pb.TagNumber(1)
  PerpetualSide get side => $_getN(0);
  @$pb.TagNumber(1)
  set side(PerpetualSide value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSide() => $_has(0);
  @$pb.TagNumber(1)
  void clearSide() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Money get entry => $_getN(1);
  @$pb.TagNumber(2)
  set entry($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEntry() => $_has(1);
  @$pb.TagNumber(2)
  void clearEntry() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureEntry() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get exit => $_getN(2);
  @$pb.TagNumber(3)
  set exit($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasExit() => $_has(2);
  @$pb.TagNumber(3)
  void clearExit() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureExit() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Decimal get qty => $_getN(3);
  @$pb.TagNumber(4)
  set qty($0.Decimal value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasQty() => $_has(3);
  @$pb.TagNumber(4)
  void clearQty() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Decimal ensureQty() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get accountEquity => $_getN(4);
  @$pb.TagNumber(5)
  set accountEquity($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAccountEquity() => $_has(4);
  @$pb.TagNumber(5)
  void clearAccountEquity() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureAccountEquity() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.int get leverage => $_getIZ(5);
  @$pb.TagNumber(6)
  set leverage($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLeverage() => $_has(5);
  @$pb.TagNumber(6)
  void clearLeverage() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Decimal get fee => $_getN(6);
  @$pb.TagNumber(7)
  set fee($0.Decimal value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFee() => $_has(6);
  @$pb.TagNumber(7)
  void clearFee() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Decimal ensureFee() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get funding => $_getN(7);
  @$pb.TagNumber(8)
  set funding($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasFunding() => $_has(7);
  @$pb.TagNumber(8)
  void clearFunding() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureFunding() => $_ensure(7);

  @$pb.TagNumber(9)
  PerpetualMarkScenario get markScenario => $_getN(8);
  @$pb.TagNumber(9)
  set markScenario(PerpetualMarkScenario value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasMarkScenario() => $_has(8);
  @$pb.TagNumber(9)
  void clearMarkScenario() => $_clearField(9);
  @$pb.TagNumber(9)
  PerpetualMarkScenario ensureMarkScenario() => $_ensure(8);
}

class CalculatePerpetualResponse extends $pb.GeneratedMessage {
  factory CalculatePerpetualResponse({
    $0.Money? entryNotional,
    $0.Money? initialMargin,
    $0.Money? gross,
    $0.Money? fees,
    $0.Money? funding,
    $0.Money? net,
    $0.Decimal? marginRoi,
    $0.Decimal? accountReturn,
    PerpetualMarkAssessment? markAssessment,
  }) {
    final result = CalculatePerpetualResponse._();
    if (entryNotional != null) result.entryNotional = entryNotional;
    if (initialMargin != null) result.initialMargin = initialMargin;
    if (gross != null) result.gross = gross;
    if (fees != null) result.fees = fees;
    if (funding != null) result.funding = funding;
    if (net != null) result.net = net;
    if (marginRoi != null) result.marginRoi = marginRoi;
    if (accountReturn != null) result.accountReturn = accountReturn;
    if (markAssessment != null) result.markAssessment = markAssessment;
    return result;
  }

  CalculatePerpetualResponse._();

  factory CalculatePerpetualResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculatePerpetualResponse()..mergeFromBuffer(data, registry);
  factory CalculatePerpetualResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CalculatePerpetualResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CalculatePerpetualResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: CalculatePerpetualResponse.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'entryNotional',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'initialMargin',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'gross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'fees',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'funding',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'net',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(7, _omitFieldNames ? '' : 'marginRoi',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Decimal>(8, _omitFieldNames ? '' : 'accountReturn',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<PerpetualMarkAssessment>(9, _omitFieldNames ? '' : 'markAssessment',
        subBuilder: PerpetualMarkAssessment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculatePerpetualResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CalculatePerpetualResponse copyWith(
          void Function(CalculatePerpetualResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CalculatePerpetualResponse))
          as CalculatePerpetualResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CalculatePerpetualResponse() / CalculatePerpetualResponse.new instead')
  static CalculatePerpetualResponse create() => CalculatePerpetualResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      CalculatePerpetualResponse._();
  @$core.override
  CalculatePerpetualResponse createEmptyInstance() =>
      CalculatePerpetualResponse._();
  @$core.pragma('dart2js:noInline')
  static CalculatePerpetualResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CalculatePerpetualResponse>(
          CalculatePerpetualResponse.$_createMessage);
  static CalculatePerpetualResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get entryNotional => $_getN(0);
  @$pb.TagNumber(1)
  set entryNotional($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEntryNotional() => $_has(0);
  @$pb.TagNumber(1)
  void clearEntryNotional() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureEntryNotional() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get initialMargin => $_getN(1);
  @$pb.TagNumber(2)
  set initialMargin($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasInitialMargin() => $_has(1);
  @$pb.TagNumber(2)
  void clearInitialMargin() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureInitialMargin() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get gross => $_getN(2);
  @$pb.TagNumber(3)
  set gross($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasGross() => $_has(2);
  @$pb.TagNumber(3)
  void clearGross() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureGross() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get fees => $_getN(3);
  @$pb.TagNumber(4)
  set fees($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFees() => $_has(3);
  @$pb.TagNumber(4)
  void clearFees() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureFees() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get funding => $_getN(4);
  @$pb.TagNumber(5)
  set funding($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasFunding() => $_has(4);
  @$pb.TagNumber(5)
  void clearFunding() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureFunding() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get net => $_getN(5);
  @$pb.TagNumber(6)
  set net($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasNet() => $_has(5);
  @$pb.TagNumber(6)
  void clearNet() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureNet() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Decimal get marginRoi => $_getN(6);
  @$pb.TagNumber(7)
  set marginRoi($0.Decimal value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasMarginRoi() => $_has(6);
  @$pb.TagNumber(7)
  void clearMarginRoi() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Decimal ensureMarginRoi() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Decimal get accountReturn => $_getN(7);
  @$pb.TagNumber(8)
  set accountReturn($0.Decimal value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAccountReturn() => $_has(7);
  @$pb.TagNumber(8)
  void clearAccountReturn() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Decimal ensureAccountReturn() => $_ensure(7);

  @$pb.TagNumber(9)
  PerpetualMarkAssessment get markAssessment => $_getN(8);
  @$pb.TagNumber(9)
  set markAssessment(PerpetualMarkAssessment value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasMarkAssessment() => $_has(8);
  @$pb.TagNumber(9)
  void clearMarkAssessment() => $_clearField(9);
  @$pb.TagNumber(9)
  PerpetualMarkAssessment ensureMarkAssessment() => $_ensure(8);
}

class PerpetualMarkScenario extends $pb.GeneratedMessage {
  factory PerpetualMarkScenario({
    $core.String? openedOnUtc,
    $0.Money? mark,
    $0.Money? isolatedFunding,
  }) {
    final result = PerpetualMarkScenario._();
    if (openedOnUtc != null) result.openedOnUtc = openedOnUtc;
    if (mark != null) result.mark = mark;
    if (isolatedFunding != null) result.isolatedFunding = isolatedFunding;
    return result;
  }

  PerpetualMarkScenario._();

  factory PerpetualMarkScenario.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualMarkScenario()..mergeFromBuffer(data, registry);
  factory PerpetualMarkScenario.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualMarkScenario()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualMarkScenario',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualMarkScenario.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'openedOnUtc')
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'mark',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'isolatedFunding',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualMarkScenario clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualMarkScenario copyWith(
          void Function(PerpetualMarkScenario) updates) =>
      super.copyWith((message) => updates(message as PerpetualMarkScenario))
          as PerpetualMarkScenario;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PerpetualMarkScenario() / PerpetualMarkScenario.new instead')
  static PerpetualMarkScenario create() => PerpetualMarkScenario._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualMarkScenario._();
  @$core.override
  PerpetualMarkScenario createEmptyInstance() => PerpetualMarkScenario._();
  @$core.pragma('dart2js:noInline')
  static PerpetualMarkScenario getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PerpetualMarkScenario>(
          PerpetualMarkScenario.$_createMessage);
  static PerpetualMarkScenario? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get openedOnUtc => $_getSZ(0);
  @$pb.TagNumber(1)
  set openedOnUtc($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOpenedOnUtc() => $_has(0);
  @$pb.TagNumber(1)
  void clearOpenedOnUtc() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Money get mark => $_getN(1);
  @$pb.TagNumber(2)
  set mark($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMark() => $_has(1);
  @$pb.TagNumber(2)
  void clearMark() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureMark() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get isolatedFunding => $_getN(2);
  @$pb.TagNumber(3)
  set isolatedFunding($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasIsolatedFunding() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsolatedFunding() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureIsolatedFunding() => $_ensure(2);
}

class PerpetualMarkAssessment extends $pb.GeneratedMessage {
  factory PerpetualMarkAssessment({
    $core.String? scheduleRevision,
    $core.String? policy,
    $0.Money? collateral,
    $0.Money? equityAtMark,
    $0.Money? maintenanceMargin,
    $core.bool? triggered,
    $0.Money? triggerMark,
    $0.Money? freeAfterOpen,
    $core.String? unavailableReason,
  }) {
    final result = PerpetualMarkAssessment._();
    if (scheduleRevision != null) result.scheduleRevision = scheduleRevision;
    if (policy != null) result.policy = policy;
    if (collateral != null) result.collateral = collateral;
    if (equityAtMark != null) result.equityAtMark = equityAtMark;
    if (maintenanceMargin != null) result.maintenanceMargin = maintenanceMargin;
    if (triggered != null) result.triggered = triggered;
    if (triggerMark != null) result.triggerMark = triggerMark;
    if (freeAfterOpen != null) result.freeAfterOpen = freeAfterOpen;
    if (unavailableReason != null) result.unavailableReason = unavailableReason;
    return result;
  }

  PerpetualMarkAssessment._();

  factory PerpetualMarkAssessment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualMarkAssessment()..mergeFromBuffer(data, registry);
  factory PerpetualMarkAssessment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualMarkAssessment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualMarkAssessment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualMarkAssessment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'scheduleRevision')
    ..aOS(2, _omitFieldNames ? '' : 'policy')
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'collateral',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'equityAtMark',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'maintenanceMargin',
        subBuilder: $0.Money.$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'triggered')
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'triggerMark',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'freeAfterOpen',
        subBuilder: $0.Money.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'unavailableReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualMarkAssessment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualMarkAssessment copyWith(
          void Function(PerpetualMarkAssessment) updates) =>
      super.copyWith((message) => updates(message as PerpetualMarkAssessment))
          as PerpetualMarkAssessment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PerpetualMarkAssessment() / PerpetualMarkAssessment.new instead')
  static PerpetualMarkAssessment create() => PerpetualMarkAssessment._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualMarkAssessment._();
  @$core.override
  PerpetualMarkAssessment createEmptyInstance() => PerpetualMarkAssessment._();
  @$core.pragma('dart2js:noInline')
  static PerpetualMarkAssessment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PerpetualMarkAssessment>(
          PerpetualMarkAssessment.$_createMessage);
  static PerpetualMarkAssessment? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get scheduleRevision => $_getSZ(0);
  @$pb.TagNumber(1)
  set scheduleRevision($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasScheduleRevision() => $_has(0);
  @$pb.TagNumber(1)
  void clearScheduleRevision() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get policy => $_getSZ(1);
  @$pb.TagNumber(2)
  set policy($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPolicy() => $_has(1);
  @$pb.TagNumber(2)
  void clearPolicy() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Money get collateral => $_getN(2);
  @$pb.TagNumber(3)
  set collateral($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCollateral() => $_has(2);
  @$pb.TagNumber(3)
  void clearCollateral() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureCollateral() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get equityAtMark => $_getN(3);
  @$pb.TagNumber(4)
  set equityAtMark($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEquityAtMark() => $_has(3);
  @$pb.TagNumber(4)
  void clearEquityAtMark() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensureEquityAtMark() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get maintenanceMargin => $_getN(4);
  @$pb.TagNumber(5)
  set maintenanceMargin($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMaintenanceMargin() => $_has(4);
  @$pb.TagNumber(5)
  void clearMaintenanceMargin() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureMaintenanceMargin() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.bool get triggered => $_getBF(5);
  @$pb.TagNumber(6)
  set triggered($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTriggered() => $_has(5);
  @$pb.TagNumber(6)
  void clearTriggered() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Money get triggerMark => $_getN(6);
  @$pb.TagNumber(7)
  set triggerMark($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTriggerMark() => $_has(6);
  @$pb.TagNumber(7)
  void clearTriggerMark() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureTriggerMark() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get freeAfterOpen => $_getN(7);
  @$pb.TagNumber(8)
  set freeAfterOpen($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasFreeAfterOpen() => $_has(7);
  @$pb.TagNumber(8)
  void clearFreeAfterOpen() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureFreeAfterOpen() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get unavailableReason => $_getSZ(8);
  @$pb.TagNumber(9)
  set unavailableReason($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUnavailableReason() => $_has(8);
  @$pb.TagNumber(9)
  void clearUnavailableReason() => $_clearField(9);
}

class ReplayPerpetualRequest extends $pb.GeneratedMessage {
  factory ReplayPerpetualRequest({
    $core.String? archiveId,
    $core.String? fundingEvidenceId,
    $fixnum.Int64? fromUnixMs,
    $fixnum.Int64? untilUnixMs,
    PerpetualSide? side,
    $0.Decimal? qty,
    $0.Money? accountEquity,
    $core.int? leverage,
    $0.Decimal? fee,
    $0.Money? stop,
    PerpetualStopBasis? stopBasis,
    PerpetualReduction? reduction,
    PerpetualRiskLimits? riskLimits,
  }) {
    final result = ReplayPerpetualRequest._();
    if (archiveId != null) result.archiveId = archiveId;
    if (fundingEvidenceId != null) result.fundingEvidenceId = fundingEvidenceId;
    if (fromUnixMs != null) result.fromUnixMs = fromUnixMs;
    if (untilUnixMs != null) result.untilUnixMs = untilUnixMs;
    if (side != null) result.side = side;
    if (qty != null) result.qty = qty;
    if (accountEquity != null) result.accountEquity = accountEquity;
    if (leverage != null) result.leverage = leverage;
    if (fee != null) result.fee = fee;
    if (stop != null) result.stop = stop;
    if (stopBasis != null) result.stopBasis = stopBasis;
    if (reduction != null) result.reduction = reduction;
    if (riskLimits != null) result.riskLimits = riskLimits;
    return result;
  }

  ReplayPerpetualRequest._();

  factory ReplayPerpetualRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplayPerpetualRequest()..mergeFromBuffer(data, registry);
  factory ReplayPerpetualRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplayPerpetualRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReplayPerpetualRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ReplayPerpetualRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'archiveId')
    ..aOS(2, _omitFieldNames ? '' : 'fundingEvidenceId')
    ..aInt64(3, _omitFieldNames ? '' : 'fromUnixMs')
    ..aInt64(4, _omitFieldNames ? '' : 'untilUnixMs')
    ..aE<PerpetualSide>(5, _omitFieldNames ? '' : 'side',
        enumValues: PerpetualSide.values)
    ..aOM<$0.Decimal>(6, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'accountEquity',
        subBuilder: $0.Money.$_createMessage)
    ..aI(8, _omitFieldNames ? '' : 'leverage')
    ..aOM<$0.Decimal>(9, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'stop',
        subBuilder: $0.Money.$_createMessage)
    ..aE<PerpetualStopBasis>(11, _omitFieldNames ? '' : 'stopBasis',
        enumValues: PerpetualStopBasis.values)
    ..aOM<PerpetualReduction>(12, _omitFieldNames ? '' : 'reduction',
        subBuilder: PerpetualReduction.$_createMessage)
    ..aOM<PerpetualRiskLimits>(13, _omitFieldNames ? '' : 'riskLimits',
        subBuilder: PerpetualRiskLimits.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplayPerpetualRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplayPerpetualRequest copyWith(
          void Function(ReplayPerpetualRequest) updates) =>
      super.copyWith((message) => updates(message as ReplayPerpetualRequest))
          as ReplayPerpetualRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReplayPerpetualRequest() / ReplayPerpetualRequest.new instead')
  static ReplayPerpetualRequest create() => ReplayPerpetualRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReplayPerpetualRequest._();
  @$core.override
  ReplayPerpetualRequest createEmptyInstance() => ReplayPerpetualRequest._();
  @$core.pragma('dart2js:noInline')
  static ReplayPerpetualRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReplayPerpetualRequest>(
          ReplayPerpetualRequest.$_createMessage);
  static ReplayPerpetualRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get archiveId => $_getSZ(0);
  @$pb.TagNumber(1)
  set archiveId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArchiveId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArchiveId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fundingEvidenceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set fundingEvidenceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFundingEvidenceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFundingEvidenceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fromUnixMs => $_getI64(2);
  @$pb.TagNumber(3)
  set fromUnixMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromUnixMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromUnixMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get untilUnixMs => $_getI64(3);
  @$pb.TagNumber(4)
  set untilUnixMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUntilUnixMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearUntilUnixMs() => $_clearField(4);

  @$pb.TagNumber(5)
  PerpetualSide get side => $_getN(4);
  @$pb.TagNumber(5)
  set side(PerpetualSide value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSide() => $_has(4);
  @$pb.TagNumber(5)
  void clearSide() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Decimal get qty => $_getN(5);
  @$pb.TagNumber(6)
  set qty($0.Decimal value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasQty() => $_has(5);
  @$pb.TagNumber(6)
  void clearQty() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Decimal ensureQty() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get accountEquity => $_getN(6);
  @$pb.TagNumber(7)
  set accountEquity($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasAccountEquity() => $_has(6);
  @$pb.TagNumber(7)
  void clearAccountEquity() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureAccountEquity() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.int get leverage => $_getIZ(7);
  @$pb.TagNumber(8)
  set leverage($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLeverage() => $_has(7);
  @$pb.TagNumber(8)
  void clearLeverage() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Decimal get fee => $_getN(8);
  @$pb.TagNumber(9)
  set fee($0.Decimal value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasFee() => $_has(8);
  @$pb.TagNumber(9)
  void clearFee() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Decimal ensureFee() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get stop => $_getN(9);
  @$pb.TagNumber(10)
  set stop($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasStop() => $_has(9);
  @$pb.TagNumber(10)
  void clearStop() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureStop() => $_ensure(9);

  @$pb.TagNumber(11)
  PerpetualStopBasis get stopBasis => $_getN(10);
  @$pb.TagNumber(11)
  set stopBasis(PerpetualStopBasis value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasStopBasis() => $_has(10);
  @$pb.TagNumber(11)
  void clearStopBasis() => $_clearField(11);

  @$pb.TagNumber(12)
  PerpetualReduction get reduction => $_getN(11);
  @$pb.TagNumber(12)
  set reduction(PerpetualReduction value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasReduction() => $_has(11);
  @$pb.TagNumber(12)
  void clearReduction() => $_clearField(12);
  @$pb.TagNumber(12)
  PerpetualReduction ensureReduction() => $_ensure(11);

  @$pb.TagNumber(13)
  PerpetualRiskLimits get riskLimits => $_getN(12);
  @$pb.TagNumber(13)
  set riskLimits(PerpetualRiskLimits value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasRiskLimits() => $_has(12);
  @$pb.TagNumber(13)
  void clearRiskLimits() => $_clearField(13);
  @$pb.TagNumber(13)
  PerpetualRiskLimits ensureRiskLimits() => $_ensure(12);
}

class PerpetualRiskLimits extends $pb.GeneratedMessage {
  factory PerpetualRiskLimits({
    $0.Money? lossBudget,
    $0.Money? lastFillAtStop,
    $0.Decimal? markBuffer,
  }) {
    final result = PerpetualRiskLimits._();
    if (lossBudget != null) result.lossBudget = lossBudget;
    if (lastFillAtStop != null) result.lastFillAtStop = lastFillAtStop;
    if (markBuffer != null) result.markBuffer = markBuffer;
    return result;
  }

  PerpetualRiskLimits._();

  factory PerpetualRiskLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualRiskLimits()..mergeFromBuffer(data, registry);
  factory PerpetualRiskLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualRiskLimits()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualRiskLimits',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualRiskLimits.$_createMessage)
    ..aOM<$0.Money>(1, _omitFieldNames ? '' : 'lossBudget',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'lastFillAtStop',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Decimal>(3, _omitFieldNames ? '' : 'markBuffer',
        subBuilder: $0.Decimal.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualRiskLimits clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualRiskLimits copyWith(void Function(PerpetualRiskLimits) updates) =>
      super.copyWith((message) => updates(message as PerpetualRiskLimits))
          as PerpetualRiskLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PerpetualRiskLimits() / PerpetualRiskLimits.new instead')
  static PerpetualRiskLimits create() => PerpetualRiskLimits._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualRiskLimits._();
  @$core.override
  PerpetualRiskLimits createEmptyInstance() => PerpetualRiskLimits._();
  @$core.pragma('dart2js:noInline')
  static PerpetualRiskLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PerpetualRiskLimits>(
          PerpetualRiskLimits.$_createMessage);
  static PerpetualRiskLimits? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Money get lossBudget => $_getN(0);
  @$pb.TagNumber(1)
  set lossBudget($0.Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLossBudget() => $_has(0);
  @$pb.TagNumber(1)
  void clearLossBudget() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Money ensureLossBudget() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get lastFillAtStop => $_getN(1);
  @$pb.TagNumber(2)
  set lastFillAtStop($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLastFillAtStop() => $_has(1);
  @$pb.TagNumber(2)
  void clearLastFillAtStop() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureLastFillAtStop() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Decimal get markBuffer => $_getN(2);
  @$pb.TagNumber(3)
  set markBuffer($0.Decimal value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMarkBuffer() => $_has(2);
  @$pb.TagNumber(3)
  void clearMarkBuffer() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Decimal ensureMarkBuffer() => $_ensure(2);
}

class PerpetualRiskSize extends $pb.GeneratedMessage {
  factory PerpetualRiskSize({
    $0.Decimal? qty,
    $0.Money? modeledLoss,
    $0.Money? bufferMark,
  }) {
    final result = PerpetualRiskSize._();
    if (qty != null) result.qty = qty;
    if (modeledLoss != null) result.modeledLoss = modeledLoss;
    if (bufferMark != null) result.bufferMark = bufferMark;
    return result;
  }

  PerpetualRiskSize._();

  factory PerpetualRiskSize.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualRiskSize()..mergeFromBuffer(data, registry);
  factory PerpetualRiskSize.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualRiskSize()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualRiskSize',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualRiskSize.$_createMessage)
    ..aOM<$0.Decimal>(1, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(2, _omitFieldNames ? '' : 'modeledLoss',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(3, _omitFieldNames ? '' : 'bufferMark',
        subBuilder: $0.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualRiskSize clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualRiskSize copyWith(void Function(PerpetualRiskSize) updates) =>
      super.copyWith((message) => updates(message as PerpetualRiskSize))
          as PerpetualRiskSize;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PerpetualRiskSize() / PerpetualRiskSize.new instead')
  static PerpetualRiskSize create() => PerpetualRiskSize._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualRiskSize._();
  @$core.override
  PerpetualRiskSize createEmptyInstance() => PerpetualRiskSize._();
  @$core.pragma('dart2js:noInline')
  static PerpetualRiskSize getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PerpetualRiskSize>(
          PerpetualRiskSize.$_createMessage);
  static PerpetualRiskSize? _defaultInstance;

  @$pb.TagNumber(1)
  $0.Decimal get qty => $_getN(0);
  @$pb.TagNumber(1)
  set qty($0.Decimal value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasQty() => $_has(0);
  @$pb.TagNumber(1)
  void clearQty() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Decimal ensureQty() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Money get modeledLoss => $_getN(1);
  @$pb.TagNumber(2)
  set modeledLoss($0.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasModeledLoss() => $_has(1);
  @$pb.TagNumber(2)
  void clearModeledLoss() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Money ensureModeledLoss() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Money get bufferMark => $_getN(2);
  @$pb.TagNumber(3)
  set bufferMark($0.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBufferMark() => $_has(2);
  @$pb.TagNumber(3)
  void clearBufferMark() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Money ensureBufferMark() => $_ensure(2);
}

class PerpetualReduction extends $pb.GeneratedMessage {
  factory PerpetualReduction({
    $fixnum.Int64? atUnixMs,
    $0.Decimal? qty,
  }) {
    final result = PerpetualReduction._();
    if (atUnixMs != null) result.atUnixMs = atUnixMs;
    if (qty != null) result.qty = qty;
    return result;
  }

  PerpetualReduction._();

  factory PerpetualReduction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualReduction()..mergeFromBuffer(data, registry);
  factory PerpetualReduction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualReduction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualReduction',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualReduction.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'atUnixMs')
    ..aOM<$0.Decimal>(2, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualReduction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualReduction copyWith(void Function(PerpetualReduction) updates) =>
      super.copyWith((message) => updates(message as PerpetualReduction))
          as PerpetualReduction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PerpetualReduction() / PerpetualReduction.new instead')
  static PerpetualReduction create() => PerpetualReduction._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualReduction._();
  @$core.override
  PerpetualReduction createEmptyInstance() => PerpetualReduction._();
  @$core.pragma('dart2js:noInline')
  static PerpetualReduction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PerpetualReduction>(
          PerpetualReduction.$_createMessage);
  static PerpetualReduction? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get atUnixMs => $_getI64(0);
  @$pb.TagNumber(1)
  set atUnixMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAtUnixMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearAtUnixMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Decimal get qty => $_getN(1);
  @$pb.TagNumber(2)
  set qty($0.Decimal value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasQty() => $_has(1);
  @$pb.TagNumber(2)
  void clearQty() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Decimal ensureQty() => $_ensure(1);
}

class ReplayPerpetualResponse extends $pb.GeneratedMessage {
  factory ReplayPerpetualResponse({
    $core.String? archiveId,
    $core.String? fundingEvidenceId,
    $core.String? scheduleRevision,
    $core.String? policy,
    $0.Money? entryNotional,
    $0.Money? initialMargin,
    $0.Money? finalBalance,
    $0.Money? gross,
    $0.Money? fees,
    $0.Money? funding,
    $0.Money? deficit,
    $core.Iterable<PerpetualReplayEvent>? events,
    PerpetualRiskSize? riskSize,
  }) {
    final result = ReplayPerpetualResponse._();
    if (archiveId != null) result.archiveId = archiveId;
    if (fundingEvidenceId != null) result.fundingEvidenceId = fundingEvidenceId;
    if (scheduleRevision != null) result.scheduleRevision = scheduleRevision;
    if (policy != null) result.policy = policy;
    if (entryNotional != null) result.entryNotional = entryNotional;
    if (initialMargin != null) result.initialMargin = initialMargin;
    if (finalBalance != null) result.finalBalance = finalBalance;
    if (gross != null) result.gross = gross;
    if (fees != null) result.fees = fees;
    if (funding != null) result.funding = funding;
    if (deficit != null) result.deficit = deficit;
    if (events != null) result.events.addAll(events);
    if (riskSize != null) result.riskSize = riskSize;
    return result;
  }

  ReplayPerpetualResponse._();

  factory ReplayPerpetualResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplayPerpetualResponse()..mergeFromBuffer(data, registry);
  factory ReplayPerpetualResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReplayPerpetualResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReplayPerpetualResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ReplayPerpetualResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'archiveId')
    ..aOS(2, _omitFieldNames ? '' : 'fundingEvidenceId')
    ..aOS(3, _omitFieldNames ? '' : 'scheduleRevision')
    ..aOS(4, _omitFieldNames ? '' : 'policy')
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'entryNotional',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'initialMargin',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'finalBalance',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'gross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(9, _omitFieldNames ? '' : 'fees',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(10, _omitFieldNames ? '' : 'funding',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(11, _omitFieldNames ? '' : 'deficit',
        subBuilder: $0.Money.$_createMessage)
    ..pPM<PerpetualReplayEvent>(12, _omitFieldNames ? '' : 'events',
        subBuilder: PerpetualReplayEvent.$_createMessage)
    ..aOM<PerpetualRiskSize>(13, _omitFieldNames ? '' : 'riskSize',
        subBuilder: PerpetualRiskSize.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplayPerpetualResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReplayPerpetualResponse copyWith(
          void Function(ReplayPerpetualResponse) updates) =>
      super.copyWith((message) => updates(message as ReplayPerpetualResponse))
          as ReplayPerpetualResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReplayPerpetualResponse() / ReplayPerpetualResponse.new instead')
  static ReplayPerpetualResponse create() => ReplayPerpetualResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReplayPerpetualResponse._();
  @$core.override
  ReplayPerpetualResponse createEmptyInstance() => ReplayPerpetualResponse._();
  @$core.pragma('dart2js:noInline')
  static ReplayPerpetualResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReplayPerpetualResponse>(
          ReplayPerpetualResponse.$_createMessage);
  static ReplayPerpetualResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get archiveId => $_getSZ(0);
  @$pb.TagNumber(1)
  set archiveId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArchiveId() => $_has(0);
  @$pb.TagNumber(1)
  void clearArchiveId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fundingEvidenceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set fundingEvidenceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFundingEvidenceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFundingEvidenceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get scheduleRevision => $_getSZ(2);
  @$pb.TagNumber(3)
  set scheduleRevision($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasScheduleRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearScheduleRevision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get policy => $_getSZ(3);
  @$pb.TagNumber(4)
  set policy($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPolicy() => $_has(3);
  @$pb.TagNumber(4)
  void clearPolicy() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Money get entryNotional => $_getN(4);
  @$pb.TagNumber(5)
  set entryNotional($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEntryNotional() => $_has(4);
  @$pb.TagNumber(5)
  void clearEntryNotional() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureEntryNotional() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get initialMargin => $_getN(5);
  @$pb.TagNumber(6)
  set initialMargin($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasInitialMargin() => $_has(5);
  @$pb.TagNumber(6)
  void clearInitialMargin() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureInitialMargin() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get finalBalance => $_getN(6);
  @$pb.TagNumber(7)
  set finalBalance($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFinalBalance() => $_has(6);
  @$pb.TagNumber(7)
  void clearFinalBalance() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureFinalBalance() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get gross => $_getN(7);
  @$pb.TagNumber(8)
  set gross($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasGross() => $_has(7);
  @$pb.TagNumber(8)
  void clearGross() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureGross() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Money get fees => $_getN(8);
  @$pb.TagNumber(9)
  set fees($0.Money value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasFees() => $_has(8);
  @$pb.TagNumber(9)
  void clearFees() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Money ensureFees() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Money get funding => $_getN(9);
  @$pb.TagNumber(10)
  set funding($0.Money value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasFunding() => $_has(9);
  @$pb.TagNumber(10)
  void clearFunding() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Money ensureFunding() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Money get deficit => $_getN(10);
  @$pb.TagNumber(11)
  set deficit($0.Money value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasDeficit() => $_has(10);
  @$pb.TagNumber(11)
  void clearDeficit() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Money ensureDeficit() => $_ensure(10);

  @$pb.TagNumber(12)
  $pb.PbList<PerpetualReplayEvent> get events => $_getList(11);

  @$pb.TagNumber(13)
  PerpetualRiskSize get riskSize => $_getN(12);
  @$pb.TagNumber(13)
  set riskSize(PerpetualRiskSize value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasRiskSize() => $_has(12);
  @$pb.TagNumber(13)
  void clearRiskSize() => $_clearField(13);
  @$pb.TagNumber(13)
  PerpetualRiskSize ensureRiskSize() => $_ensure(12);
}

class PerpetualReplayEvent extends $pb.GeneratedMessage {
  factory PerpetualReplayEvent({
    $fixnum.Int64? atUnixMs,
    $core.String? kind,
    $0.Decimal? qty,
    $0.Money? price,
    $0.Money? gross,
    $0.Money? fee,
    $0.Money? funding,
    $0.Money? deficit,
    $core.bool? stopAlsoTouched,
  }) {
    final result = PerpetualReplayEvent._();
    if (atUnixMs != null) result.atUnixMs = atUnixMs;
    if (kind != null) result.kind = kind;
    if (qty != null) result.qty = qty;
    if (price != null) result.price = price;
    if (gross != null) result.gross = gross;
    if (fee != null) result.fee = fee;
    if (funding != null) result.funding = funding;
    if (deficit != null) result.deficit = deficit;
    if (stopAlsoTouched != null) result.stopAlsoTouched = stopAlsoTouched;
    return result;
  }

  PerpetualReplayEvent._();

  factory PerpetualReplayEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualReplayEvent()..mergeFromBuffer(data, registry);
  factory PerpetualReplayEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PerpetualReplayEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PerpetualReplayEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: PerpetualReplayEvent.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'atUnixMs')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOM<$0.Decimal>(3, _omitFieldNames ? '' : 'qty',
        subBuilder: $0.Decimal.$_createMessage)
    ..aOM<$0.Money>(4, _omitFieldNames ? '' : 'price',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(5, _omitFieldNames ? '' : 'gross',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(6, _omitFieldNames ? '' : 'fee',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(7, _omitFieldNames ? '' : 'funding',
        subBuilder: $0.Money.$_createMessage)
    ..aOM<$0.Money>(8, _omitFieldNames ? '' : 'deficit',
        subBuilder: $0.Money.$_createMessage)
    ..aOB(9, _omitFieldNames ? '' : 'stopAlsoTouched')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualReplayEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PerpetualReplayEvent copyWith(void Function(PerpetualReplayEvent) updates) =>
      super.copyWith((message) => updates(message as PerpetualReplayEvent))
          as PerpetualReplayEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PerpetualReplayEvent() / PerpetualReplayEvent.new instead')
  static PerpetualReplayEvent create() => PerpetualReplayEvent._();
  static $pb.GeneratedMessage $_createMessage() => PerpetualReplayEvent._();
  @$core.override
  PerpetualReplayEvent createEmptyInstance() => PerpetualReplayEvent._();
  @$core.pragma('dart2js:noInline')
  static PerpetualReplayEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PerpetualReplayEvent>(
          PerpetualReplayEvent.$_createMessage);
  static PerpetualReplayEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get atUnixMs => $_getI64(0);
  @$pb.TagNumber(1)
  set atUnixMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAtUnixMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearAtUnixMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Decimal get qty => $_getN(2);
  @$pb.TagNumber(3)
  set qty($0.Decimal value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasQty() => $_has(2);
  @$pb.TagNumber(3)
  void clearQty() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Decimal ensureQty() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Money get price => $_getN(3);
  @$pb.TagNumber(4)
  set price($0.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPrice() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrice() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Money ensurePrice() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Money get gross => $_getN(4);
  @$pb.TagNumber(5)
  set gross($0.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasGross() => $_has(4);
  @$pb.TagNumber(5)
  void clearGross() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Money ensureGross() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Money get fee => $_getN(5);
  @$pb.TagNumber(6)
  set fee($0.Money value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasFee() => $_has(5);
  @$pb.TagNumber(6)
  void clearFee() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Money ensureFee() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Money get funding => $_getN(6);
  @$pb.TagNumber(7)
  set funding($0.Money value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFunding() => $_has(6);
  @$pb.TagNumber(7)
  void clearFunding() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Money ensureFunding() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Money get deficit => $_getN(7);
  @$pb.TagNumber(8)
  set deficit($0.Money value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasDeficit() => $_has(7);
  @$pb.TagNumber(8)
  void clearDeficit() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Money ensureDeficit() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.bool get stopAlsoTouched => $_getBF(8);
  @$pb.TagNumber(9)
  set stopAlsoTouched($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStopAlsoTouched() => $_has(8);
  @$pb.TagNumber(9)
  void clearStopAlsoTouched() => $_clearField(9);
}

/// PnlService: what-if on a recorded run, and a single-trade calculator. Both use
/// the simulator math; the UI never computes P&L.
class PnlServiceApi {
  final $pb.RpcClient _client;

  PnlServiceApi(this._client);

  $async.Future<RecalculateResponse> recalculate(
          $pb.ClientContext? ctx, RecalculateRequest request) =>
      _client.invoke<RecalculateResponse>(
          ctx, 'PnlService', 'Recalculate', request, RecalculateResponse());
  $async.Future<CalculateTradeResponse> calculateTrade(
          $pb.ClientContext? ctx, CalculateTradeRequest request) =>
      _client.invoke<CalculateTradeResponse>(ctx, 'PnlService',
          'CalculateTrade', request, CalculateTradeResponse());
  $async.Future<CalculatePerpetualResponse> calculatePerpetual(
          $pb.ClientContext? ctx, CalculatePerpetualRequest request) =>
      _client.invoke<CalculatePerpetualResponse>(ctx, 'PnlService',
          'CalculatePerpetual', request, CalculatePerpetualResponse());
  $async.Future<ReplayPerpetualResponse> replayPerpetual(
          $pb.ClientContext? ctx, ReplayPerpetualRequest request) =>
      _client.invoke<ReplayPerpetualResponse>(ctx, 'PnlService',
          'ReplayPerpetual', request, ReplayPerpetualResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
