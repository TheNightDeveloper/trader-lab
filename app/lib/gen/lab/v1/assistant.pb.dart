// This is a generated file - do not edit.
//
// Generated from lab/v1/assistant.proto.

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

import 'assistant.pbenum.dart';
import 'common.pb.dart' as $1;
import 'report.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'assistant.pbenum.dart';

class DraftStrategyRequest extends $pb.GeneratedMessage {
  factory DraftStrategyRequest({
    $core.String? description,
    $core.String? modelId,
    AiModelRef? selectedModel,
  }) {
    final result = DraftStrategyRequest._();
    if (description != null) result.description = description;
    if (modelId != null) result.modelId = modelId;
    if (selectedModel != null) result.selectedModel = selectedModel;
    return result;
  }

  DraftStrategyRequest._();

  factory DraftStrategyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DraftStrategyRequest()..mergeFromBuffer(data, registry);
  factory DraftStrategyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DraftStrategyRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DraftStrategyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: DraftStrategyRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'description')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..aOM<AiModelRef>(3, _omitFieldNames ? '' : 'selectedModel',
        subBuilder: AiModelRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DraftStrategyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DraftStrategyRequest copyWith(void Function(DraftStrategyRequest) updates) =>
      super.copyWith((message) => updates(message as DraftStrategyRequest))
          as DraftStrategyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DraftStrategyRequest() / DraftStrategyRequest.new instead')
  static DraftStrategyRequest create() => DraftStrategyRequest._();
  static $pb.GeneratedMessage $_createMessage() => DraftStrategyRequest._();
  @$core.override
  DraftStrategyRequest createEmptyInstance() => DraftStrategyRequest._();
  @$core.pragma('dart2js:noInline')
  static DraftStrategyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DraftStrategyRequest>(
          DraftStrategyRequest.$_createMessage);
  static DraftStrategyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get description => $_getSZ(0);
  @$pb.TagNumber(1)
  set description($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDescription() => $_has(0);
  @$pb.TagNumber(1)
  void clearDescription() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  AiModelRef get selectedModel => $_getN(2);
  @$pb.TagNumber(3)
  set selectedModel(AiModelRef value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSelectedModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearSelectedModel() => $_clearField(3);
  @$pb.TagNumber(3)
  AiModelRef ensureSelectedModel() => $_ensure(2);
}

class DraftStrategyResponse extends $pb.GeneratedMessage {
  factory DraftStrategyResponse({
    $core.String? definitionJson,
    $core.int? lookbackBars,
    $core.Iterable<DraftQuestion>? questions,
    $core.String? model,
    $core.int? inputTokens,
    $core.int? outputTokens,
    $core.bool? usageUnknown,
  }) {
    final result = DraftStrategyResponse._();
    if (definitionJson != null) result.definitionJson = definitionJson;
    if (lookbackBars != null) result.lookbackBars = lookbackBars;
    if (questions != null) result.questions.addAll(questions);
    if (model != null) result.model = model;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (usageUnknown != null) result.usageUnknown = usageUnknown;
    return result;
  }

  DraftStrategyResponse._();

  factory DraftStrategyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DraftStrategyResponse()..mergeFromBuffer(data, registry);
  factory DraftStrategyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DraftStrategyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DraftStrategyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: DraftStrategyResponse.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'definitionJson')
    ..aI(2, _omitFieldNames ? '' : 'lookbackBars')
    ..pc<DraftQuestion>(
        3, _omitFieldNames ? '' : 'questions', $pb.PbFieldType.KE,
        valueOf: DraftQuestion.valueOf,
        enumValues: DraftQuestion.values,
        defaultEnumValue: DraftQuestion.DRAFT_QUESTION_UNSPECIFIED)
    ..aOS(4, _omitFieldNames ? '' : 'model')
    ..aI(5, _omitFieldNames ? '' : 'inputTokens')
    ..aI(6, _omitFieldNames ? '' : 'outputTokens')
    ..aOB(7, _omitFieldNames ? '' : 'usageUnknown')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DraftStrategyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DraftStrategyResponse copyWith(
          void Function(DraftStrategyResponse) updates) =>
      super.copyWith((message) => updates(message as DraftStrategyResponse))
          as DraftStrategyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DraftStrategyResponse() / DraftStrategyResponse.new instead')
  static DraftStrategyResponse create() => DraftStrategyResponse._();
  static $pb.GeneratedMessage $_createMessage() => DraftStrategyResponse._();
  @$core.override
  DraftStrategyResponse createEmptyInstance() => DraftStrategyResponse._();
  @$core.pragma('dart2js:noInline')
  static DraftStrategyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DraftStrategyResponse>(
          DraftStrategyResponse.$_createMessage);
  static DraftStrategyResponse? _defaultInstance;

  /// Canonical rules/v1 JSON is present only when the draft validates.
  @$pb.TagNumber(1)
  $core.String get definitionJson => $_getSZ(0);
  @$pb.TagNumber(1)
  set definitionJson($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDefinitionJson() => $_has(0);
  @$pb.TagNumber(1)
  void clearDefinitionJson() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get lookbackBars => $_getIZ(1);
  @$pb.TagNumber(2)
  set lookbackBars($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLookbackBars() => $_has(1);
  @$pb.TagNumber(2)
  void clearLookbackBars() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<DraftQuestion> get questions => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get inputTokens => $_getIZ(4);
  @$pb.TagNumber(5)
  set inputTokens($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInputTokens() => $_has(4);
  @$pb.TagNumber(5)
  void clearInputTokens() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get outputTokens => $_getIZ(5);
  @$pb.TagNumber(6)
  set outputTokens($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOutputTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearOutputTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get usageUnknown => $_getBF(6);
  @$pb.TagNumber(7)
  set usageUnknown($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUsageUnknown() => $_has(6);
  @$pb.TagNumber(7)
  void clearUsageUnknown() => $_clearField(7);
}

class ReviewReportsRequest extends $pb.GeneratedMessage {
  factory ReviewReportsRequest({
    $core.Iterable<$core.String>? reportIds,
    $core.String? modelId,
    AiModelRef? selectedModel,
  }) {
    final result = ReviewReportsRequest._();
    if (reportIds != null) result.reportIds.addAll(reportIds);
    if (modelId != null) result.modelId = modelId;
    if (selectedModel != null) result.selectedModel = selectedModel;
    return result;
  }

  ReviewReportsRequest._();

  factory ReviewReportsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReviewReportsRequest()..mergeFromBuffer(data, registry);
  factory ReviewReportsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReviewReportsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReviewReportsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ReviewReportsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'reportIds')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..aOM<AiModelRef>(3, _omitFieldNames ? '' : 'selectedModel',
        subBuilder: AiModelRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewReportsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewReportsRequest copyWith(void Function(ReviewReportsRequest) updates) =>
      super.copyWith((message) => updates(message as ReviewReportsRequest))
          as ReviewReportsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReviewReportsRequest() / ReviewReportsRequest.new instead')
  static ReviewReportsRequest create() => ReviewReportsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ReviewReportsRequest._();
  @$core.override
  ReviewReportsRequest createEmptyInstance() => ReviewReportsRequest._();
  @$core.pragma('dart2js:noInline')
  static ReviewReportsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReviewReportsRequest>(
          ReviewReportsRequest.$_createMessage);
  static ReviewReportsRequest? _defaultInstance;

  /// The first report is the baseline for the engine's comparability checks.
  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get reportIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  AiModelRef get selectedModel => $_getN(2);
  @$pb.TagNumber(3)
  set selectedModel(AiModelRef value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSelectedModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearSelectedModel() => $_clearField(3);
  @$pb.TagNumber(3)
  AiModelRef ensureSelectedModel() => $_ensure(2);
}

class ResearchReference extends $pb.GeneratedMessage {
  factory ResearchReference({
    $core.String? reportId,
    $core.String? title,
    $0.Window? oosWindow,
    $1.Metric? metric,
  }) {
    final result = ResearchReference._();
    if (reportId != null) result.reportId = reportId;
    if (title != null) result.title = title;
    if (oosWindow != null) result.oosWindow = oosWindow;
    if (metric != null) result.metric = metric;
    return result;
  }

  ResearchReference._();

  factory ResearchReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResearchReference()..mergeFromBuffer(data, registry);
  factory ResearchReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResearchReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResearchReference',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ResearchReference.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'reportId')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOM<$0.Window>(3, _omitFieldNames ? '' : 'oosWindow',
        subBuilder: $0.Window.$_createMessage)
    ..aOM<$1.Metric>(4, _omitFieldNames ? '' : 'metric',
        subBuilder: $1.Metric.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResearchReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResearchReference copyWith(void Function(ResearchReference) updates) =>
      super.copyWith((message) => updates(message as ResearchReference))
          as ResearchReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResearchReference() / ResearchReference.new instead')
  static ResearchReference create() => ResearchReference._();
  static $pb.GeneratedMessage $_createMessage() => ResearchReference._();
  @$core.override
  ResearchReference createEmptyInstance() => ResearchReference._();
  @$core.pragma('dart2js:noInline')
  static ResearchReference getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ResearchReference>(
          ResearchReference.$_createMessage);
  static ResearchReference? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get reportId => $_getSZ(0);
  @$pb.TagNumber(1)
  set reportId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReportId() => $_has(0);
  @$pb.TagNumber(1)
  void clearReportId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Window get oosWindow => $_getN(2);
  @$pb.TagNumber(3)
  set oosWindow($0.Window value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasOosWindow() => $_has(2);
  @$pb.TagNumber(3)
  void clearOosWindow() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Window ensureOosWindow() => $_ensure(2);

  /// Only present for a metric focus and if that metric was recorded.
  @$pb.TagNumber(4)
  $1.Metric get metric => $_getN(3);
  @$pb.TagNumber(4)
  set metric($1.Metric value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMetric() => $_has(3);
  @$pb.TagNumber(4)
  void clearMetric() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Metric ensureMetric() => $_ensure(3);
}

class ReviewReportsResponse extends $pb.GeneratedMessage {
  factory ReviewReportsResponse({
    ResearchFocus? focus,
    $core.Iterable<ResearchReference>? references,
    $core.Iterable<$0.Assumption>? blockingAssumptions,
    $core.int? minimumClosedTrades,
    $core.String? model,
    $core.int? inputTokens,
    $core.int? outputTokens,
    $core.bool? cached,
  }) {
    final result = ReviewReportsResponse._();
    if (focus != null) result.focus = focus;
    if (references != null) result.references.addAll(references);
    if (blockingAssumptions != null)
      result.blockingAssumptions.addAll(blockingAssumptions);
    if (minimumClosedTrades != null)
      result.minimumClosedTrades = minimumClosedTrades;
    if (model != null) result.model = model;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (cached != null) result.cached = cached;
    return result;
  }

  ReviewReportsResponse._();

  factory ReviewReportsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReviewReportsResponse()..mergeFromBuffer(data, registry);
  factory ReviewReportsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReviewReportsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReviewReportsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ReviewReportsResponse.$_createMessage)
    ..aE<ResearchFocus>(1, _omitFieldNames ? '' : 'focus',
        enumValues: ResearchFocus.values)
    ..pPM<ResearchReference>(2, _omitFieldNames ? '' : 'references',
        subBuilder: ResearchReference.$_createMessage)
    ..pPM<$0.Assumption>(3, _omitFieldNames ? '' : 'blockingAssumptions',
        subBuilder: $0.Assumption.$_createMessage)
    ..aI(4, _omitFieldNames ? '' : 'minimumClosedTrades')
    ..aOS(5, _omitFieldNames ? '' : 'model')
    ..aI(6, _omitFieldNames ? '' : 'inputTokens')
    ..aI(7, _omitFieldNames ? '' : 'outputTokens')
    ..aOB(8, _omitFieldNames ? '' : 'cached')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewReportsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewReportsResponse copyWith(
          void Function(ReviewReportsResponse) updates) =>
      super.copyWith((message) => updates(message as ReviewReportsResponse))
          as ReviewReportsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReviewReportsResponse() / ReviewReportsResponse.new instead')
  static ReviewReportsResponse create() => ReviewReportsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ReviewReportsResponse._();
  @$core.override
  ReviewReportsResponse createEmptyInstance() => ReviewReportsResponse._();
  @$core.pragma('dart2js:noInline')
  static ReviewReportsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReviewReportsResponse>(
          ReviewReportsResponse.$_createMessage);
  static ReviewReportsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResearchFocus get focus => $_getN(0);
  @$pb.TagNumber(1)
  set focus(ResearchFocus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFocus() => $_has(0);
  @$pb.TagNumber(1)
  void clearFocus() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<ResearchReference> get references => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$0.Assumption> get blockingAssumptions => $_getList(2);

  /// Presence means at least one report falls short of the sample requirement.
  @$pb.TagNumber(4)
  $core.int get minimumClosedTrades => $_getIZ(3);
  @$pb.TagNumber(4)
  set minimumClosedTrades($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMinimumClosedTrades() => $_has(3);
  @$pb.TagNumber(4)
  void clearMinimumClosedTrades() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get model => $_getSZ(4);
  @$pb.TagNumber(5)
  set model($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModel() => $_has(4);
  @$pb.TagNumber(5)
  void clearModel() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get inputTokens => $_getIZ(5);
  @$pb.TagNumber(6)
  set inputTokens($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasInputTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearInputTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get outputTokens => $_getIZ(6);
  @$pb.TagNumber(7)
  set outputTokens($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOutputTokens() => $_has(6);
  @$pb.TagNumber(7)
  void clearOutputTokens() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get cached => $_getBF(7);
  @$pb.TagNumber(8)
  set cached($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCached() => $_has(7);
  @$pb.TagNumber(8)
  void clearCached() => $_clearField(8);
}

class ExplainOpportunityRequest extends $pb.GeneratedMessage {
  factory ExplainOpportunityRequest({
    $fixnum.Int64? opportunityId,
    $core.String? modelId,
    AiModelRef? selectedModel,
  }) {
    final result = ExplainOpportunityRequest._();
    if (opportunityId != null) result.opportunityId = opportunityId;
    if (modelId != null) result.modelId = modelId;
    if (selectedModel != null) result.selectedModel = selectedModel;
    return result;
  }

  ExplainOpportunityRequest._();

  factory ExplainOpportunityRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExplainOpportunityRequest()..mergeFromBuffer(data, registry);
  factory ExplainOpportunityRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExplainOpportunityRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExplainOpportunityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ExplainOpportunityRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'opportunityId')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..aOM<AiModelRef>(3, _omitFieldNames ? '' : 'selectedModel',
        subBuilder: AiModelRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExplainOpportunityRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExplainOpportunityRequest copyWith(
          void Function(ExplainOpportunityRequest) updates) =>
      super.copyWith((message) => updates(message as ExplainOpportunityRequest))
          as ExplainOpportunityRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExplainOpportunityRequest() / ExplainOpportunityRequest.new instead')
  static ExplainOpportunityRequest create() => ExplainOpportunityRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExplainOpportunityRequest._();
  @$core.override
  ExplainOpportunityRequest createEmptyInstance() =>
      ExplainOpportunityRequest._();
  @$core.pragma('dart2js:noInline')
  static ExplainOpportunityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExplainOpportunityRequest>(
          ExplainOpportunityRequest.$_createMessage);
  static ExplainOpportunityRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get opportunityId => $_getI64(0);
  @$pb.TagNumber(1)
  set opportunityId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOpportunityId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOpportunityId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);

  @$pb.TagNumber(3)
  AiModelRef get selectedModel => $_getN(2);
  @$pb.TagNumber(3)
  set selectedModel(AiModelRef value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSelectedModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearSelectedModel() => $_clearField(3);
  @$pb.TagNumber(3)
  AiModelRef ensureSelectedModel() => $_ensure(2);
}

class ExplainOpportunityResponse extends $pb.GeneratedMessage {
  factory ExplainOpportunityResponse({
    ExplanationFocus? focus,
    $fixnum.Int64? ruleVersionId,
    $core.String? reportId,
    $core.String? reason,
    $1.Money? referenceClose,
    $fixnum.Int64? candleClosedAtUnixMs,
    $fixnum.Int64? expiresAtUnixMs,
    $core.String? model,
    $core.int? inputTokens,
    $core.int? outputTokens,
    $core.bool? cached,
    $1.Money? paperStop,
    $1.Money? paperTakeProfit,
  }) {
    final result = ExplainOpportunityResponse._();
    if (focus != null) result.focus = focus;
    if (ruleVersionId != null) result.ruleVersionId = ruleVersionId;
    if (reportId != null) result.reportId = reportId;
    if (reason != null) result.reason = reason;
    if (referenceClose != null) result.referenceClose = referenceClose;
    if (candleClosedAtUnixMs != null)
      result.candleClosedAtUnixMs = candleClosedAtUnixMs;
    if (expiresAtUnixMs != null) result.expiresAtUnixMs = expiresAtUnixMs;
    if (model != null) result.model = model;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (cached != null) result.cached = cached;
    if (paperStop != null) result.paperStop = paperStop;
    if (paperTakeProfit != null) result.paperTakeProfit = paperTakeProfit;
    return result;
  }

  ExplainOpportunityResponse._();

  factory ExplainOpportunityResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExplainOpportunityResponse()..mergeFromBuffer(data, registry);
  factory ExplainOpportunityResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExplainOpportunityResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExplainOpportunityResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ExplainOpportunityResponse.$_createMessage)
    ..aE<ExplanationFocus>(1, _omitFieldNames ? '' : 'focus',
        enumValues: ExplanationFocus.values)
    ..aInt64(2, _omitFieldNames ? '' : 'ruleVersionId')
    ..aOS(3, _omitFieldNames ? '' : 'reportId')
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..aOM<$1.Money>(5, _omitFieldNames ? '' : 'referenceClose',
        subBuilder: $1.Money.$_createMessage)
    ..aInt64(6, _omitFieldNames ? '' : 'candleClosedAtUnixMs')
    ..aInt64(7, _omitFieldNames ? '' : 'expiresAtUnixMs')
    ..aOS(8, _omitFieldNames ? '' : 'model')
    ..aI(9, _omitFieldNames ? '' : 'inputTokens')
    ..aI(10, _omitFieldNames ? '' : 'outputTokens')
    ..aOB(11, _omitFieldNames ? '' : 'cached')
    ..aOM<$1.Money>(12, _omitFieldNames ? '' : 'paperStop',
        subBuilder: $1.Money.$_createMessage)
    ..aOM<$1.Money>(13, _omitFieldNames ? '' : 'paperTakeProfit',
        subBuilder: $1.Money.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExplainOpportunityResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExplainOpportunityResponse copyWith(
          void Function(ExplainOpportunityResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ExplainOpportunityResponse))
          as ExplainOpportunityResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExplainOpportunityResponse() / ExplainOpportunityResponse.new instead')
  static ExplainOpportunityResponse create() => ExplainOpportunityResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ExplainOpportunityResponse._();
  @$core.override
  ExplainOpportunityResponse createEmptyInstance() =>
      ExplainOpportunityResponse._();
  @$core.pragma('dart2js:noInline')
  static ExplainOpportunityResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExplainOpportunityResponse>(
          ExplainOpportunityResponse.$_createMessage);
  static ExplainOpportunityResponse? _defaultInstance;

  /// The model selects a focus. The following references come from the engine.
  @$pb.TagNumber(1)
  ExplanationFocus get focus => $_getN(0);
  @$pb.TagNumber(1)
  set focus(ExplanationFocus value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFocus() => $_has(0);
  @$pb.TagNumber(1)
  void clearFocus() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get ruleVersionId => $_getI64(1);
  @$pb.TagNumber(2)
  set ruleVersionId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRuleVersionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRuleVersionId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get reportId => $_getSZ(2);
  @$pb.TagNumber(3)
  set reportId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReportId() => $_has(2);
  @$pb.TagNumber(3)
  void clearReportId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);

  @$pb.TagNumber(5)
  $1.Money get referenceClose => $_getN(4);
  @$pb.TagNumber(5)
  set referenceClose($1.Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasReferenceClose() => $_has(4);
  @$pb.TagNumber(5)
  void clearReferenceClose() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Money ensureReferenceClose() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get candleClosedAtUnixMs => $_getI64(5);
  @$pb.TagNumber(6)
  set candleClosedAtUnixMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCandleClosedAtUnixMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearCandleClosedAtUnixMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expiresAtUnixMs => $_getI64(6);
  @$pb.TagNumber(7)
  set expiresAtUnixMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresAtUnixMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresAtUnixMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get model => $_getSZ(7);
  @$pb.TagNumber(8)
  set model($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasModel() => $_has(7);
  @$pb.TagNumber(8)
  void clearModel() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get inputTokens => $_getIZ(8);
  @$pb.TagNumber(9)
  set inputTokens($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInputTokens() => $_has(8);
  @$pb.TagNumber(9)
  void clearInputTokens() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get outputTokens => $_getIZ(9);
  @$pb.TagNumber(10)
  set outputTokens($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasOutputTokens() => $_has(9);
  @$pb.TagNumber(10)
  void clearOutputTokens() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get cached => $_getBF(10);
  @$pb.TagNumber(11)
  set cached($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCached() => $_has(10);
  @$pb.TagNumber(11)
  void clearCached() => $_clearField(11);

  /// Candidate Paper levels come from the verified signal candle.
  @$pb.TagNumber(12)
  $1.Money get paperStop => $_getN(11);
  @$pb.TagNumber(12)
  set paperStop($1.Money value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasPaperStop() => $_has(11);
  @$pb.TagNumber(12)
  void clearPaperStop() => $_clearField(12);
  @$pb.TagNumber(12)
  $1.Money ensurePaperStop() => $_ensure(11);

  @$pb.TagNumber(13)
  $1.Money get paperTakeProfit => $_getN(12);
  @$pb.TagNumber(13)
  set paperTakeProfit($1.Money value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasPaperTakeProfit() => $_has(12);
  @$pb.TagNumber(13)
  void clearPaperTakeProfit() => $_clearField(13);
  @$pb.TagNumber(13)
  $1.Money ensurePaperTakeProfit() => $_ensure(12);
}

class GetAiAgentSettingsRequest extends $pb.GeneratedMessage {
  factory GetAiAgentSettingsRequest() => GetAiAgentSettingsRequest._();

  GetAiAgentSettingsRequest._();

  factory GetAiAgentSettingsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAiAgentSettingsRequest()..mergeFromBuffer(data, registry);
  factory GetAiAgentSettingsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAiAgentSettingsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAiAgentSettingsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: GetAiAgentSettingsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAiAgentSettingsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAiAgentSettingsRequest copyWith(
          void Function(GetAiAgentSettingsRequest) updates) =>
      super.copyWith((message) => updates(message as GetAiAgentSettingsRequest))
          as GetAiAgentSettingsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAiAgentSettingsRequest() / GetAiAgentSettingsRequest.new instead')
  static GetAiAgentSettingsRequest create() => GetAiAgentSettingsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetAiAgentSettingsRequest._();
  @$core.override
  GetAiAgentSettingsRequest createEmptyInstance() =>
      GetAiAgentSettingsRequest._();
  @$core.pragma('dart2js:noInline')
  static GetAiAgentSettingsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAiAgentSettingsRequest>(
          GetAiAgentSettingsRequest.$_createMessage);
  static GetAiAgentSettingsRequest? _defaultInstance;
}

class GetAiAgentSettingsResponse extends $pb.GeneratedMessage {
  factory GetAiAgentSettingsResponse({
    AiAgentSettings? settings,
  }) {
    final result = GetAiAgentSettingsResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  GetAiAgentSettingsResponse._();

  factory GetAiAgentSettingsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAiAgentSettingsResponse()..mergeFromBuffer(data, registry);
  factory GetAiAgentSettingsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetAiAgentSettingsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAiAgentSettingsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: GetAiAgentSettingsResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAiAgentSettingsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAiAgentSettingsResponse copyWith(
          void Function(GetAiAgentSettingsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetAiAgentSettingsResponse))
          as GetAiAgentSettingsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GetAiAgentSettingsResponse() / GetAiAgentSettingsResponse.new instead')
  static GetAiAgentSettingsResponse create() => GetAiAgentSettingsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      GetAiAgentSettingsResponse._();
  @$core.override
  GetAiAgentSettingsResponse createEmptyInstance() =>
      GetAiAgentSettingsResponse._();
  @$core.pragma('dart2js:noInline')
  static GetAiAgentSettingsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAiAgentSettingsResponse>(
          GetAiAgentSettingsResponse.$_createMessage);
  static GetAiAgentSettingsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

class AiAgentSettings extends $pb.GeneratedMessage {
  factory AiAgentSettings({
    $core.bool? keyConfigured,
    $core.bool? encryptionReady,
    $core.bool? enabled,
    $core.String? defaultModel,
    $core.Iterable<$core.String>? allowedModels,
    $core.int? dailyRequests,
    $core.Iterable<AiConnection>? connections,
    AiModelRef? defaultSelection,
    $core.bool? legacyAvailable,
  }) {
    final result = AiAgentSettings._();
    if (keyConfigured != null) result.keyConfigured = keyConfigured;
    if (encryptionReady != null) result.encryptionReady = encryptionReady;
    if (enabled != null) result.enabled = enabled;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (allowedModels != null) result.allowedModels.addAll(allowedModels);
    if (dailyRequests != null) result.dailyRequests = dailyRequests;
    if (connections != null) result.connections.addAll(connections);
    if (defaultSelection != null) result.defaultSelection = defaultSelection;
    if (legacyAvailable != null) result.legacyAvailable = legacyAvailable;
    return result;
  }

  AiAgentSettings._();

  factory AiAgentSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiAgentSettings()..mergeFromBuffer(data, registry);
  factory AiAgentSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiAgentSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AiAgentSettings',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AiAgentSettings.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'keyConfigured')
    ..aOB(2, _omitFieldNames ? '' : 'encryptionReady')
    ..aOB(3, _omitFieldNames ? '' : 'enabled')
    ..aOS(4, _omitFieldNames ? '' : 'defaultModel')
    ..pPS(5, _omitFieldNames ? '' : 'allowedModels')
    ..aI(6, _omitFieldNames ? '' : 'dailyRequests')
    ..pPM<AiConnection>(7, _omitFieldNames ? '' : 'connections',
        subBuilder: AiConnection.$_createMessage)
    ..aOM<AiModelRef>(8, _omitFieldNames ? '' : 'defaultSelection',
        subBuilder: AiModelRef.$_createMessage)
    ..aOB(9, _omitFieldNames ? '' : 'legacyAvailable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiAgentSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiAgentSettings copyWith(void Function(AiAgentSettings) updates) =>
      super.copyWith((message) => updates(message as AiAgentSettings))
          as AiAgentSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AiAgentSettings() / AiAgentSettings.new instead')
  static AiAgentSettings create() => AiAgentSettings._();
  static $pb.GeneratedMessage $_createMessage() => AiAgentSettings._();
  @$core.override
  AiAgentSettings createEmptyInstance() => AiAgentSettings._();
  @$core.pragma('dart2js:noInline')
  static AiAgentSettings getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AiAgentSettings>(
          AiAgentSettings.$_createMessage);
  static AiAgentSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get keyConfigured => $_getBF(0);
  @$pb.TagNumber(1)
  set keyConfigured($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKeyConfigured() => $_has(0);
  @$pb.TagNumber(1)
  void clearKeyConfigured() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get encryptionReady => $_getBF(1);
  @$pb.TagNumber(2)
  set encryptionReady($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEncryptionReady() => $_has(1);
  @$pb.TagNumber(2)
  void clearEncryptionReady() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get enabled => $_getBF(2);
  @$pb.TagNumber(3)
  set enabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get defaultModel => $_getSZ(3);
  @$pb.TagNumber(4)
  set defaultModel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDefaultModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearDefaultModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get allowedModels => $_getList(4);

  @$pb.TagNumber(6)
  $core.int get dailyRequests => $_getIZ(5);
  @$pb.TagNumber(6)
  set dailyRequests($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDailyRequests() => $_has(5);
  @$pb.TagNumber(6)
  void clearDailyRequests() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<AiConnection> get connections => $_getList(6);

  @$pb.TagNumber(8)
  AiModelRef get defaultSelection => $_getN(7);
  @$pb.TagNumber(8)
  set defaultSelection(AiModelRef value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasDefaultSelection() => $_has(7);
  @$pb.TagNumber(8)
  void clearDefaultSelection() => $_clearField(8);
  @$pb.TagNumber(8)
  AiModelRef ensureDefaultSelection() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.bool get legacyAvailable => $_getBF(8);
  @$pb.TagNumber(9)
  set legacyAvailable($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLegacyAvailable() => $_has(8);
  @$pb.TagNumber(9)
  void clearLegacyAvailable() => $_clearField(9);
}

class AiModelRef extends $pb.GeneratedMessage {
  factory AiModelRef({
    $core.String? connectionId,
    $core.String? modelId,
  }) {
    final result = AiModelRef._();
    if (connectionId != null) result.connectionId = connectionId;
    if (modelId != null) result.modelId = modelId;
    return result;
  }

  AiModelRef._();

  factory AiModelRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiModelRef()..mergeFromBuffer(data, registry);
  factory AiModelRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiModelRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AiModelRef',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AiModelRef.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'connectionId')
    ..aOS(2, _omitFieldNames ? '' : 'modelId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiModelRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiModelRef copyWith(void Function(AiModelRef) updates) =>
      super.copyWith((message) => updates(message as AiModelRef)) as AiModelRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AiModelRef() / AiModelRef.new instead')
  static AiModelRef create() => AiModelRef._();
  static $pb.GeneratedMessage $_createMessage() => AiModelRef._();
  @$core.override
  AiModelRef createEmptyInstance() => AiModelRef._();
  @$core.pragma('dart2js:noInline')
  static AiModelRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AiModelRef>(AiModelRef.$_createMessage);
  static AiModelRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get connectionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set connectionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectionId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelId() => $_clearField(2);
}

class AiConnectionModel extends $pb.GeneratedMessage {
  factory AiConnectionModel({
    $core.String? id,
    $core.bool? jsonMode,
    $core.bool? legacyTokenLimit,
  }) {
    final result = AiConnectionModel._();
    if (id != null) result.id = id;
    if (jsonMode != null) result.jsonMode = jsonMode;
    if (legacyTokenLimit != null) result.legacyTokenLimit = legacyTokenLimit;
    return result;
  }

  AiConnectionModel._();

  factory AiConnectionModel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiConnectionModel()..mergeFromBuffer(data, registry);
  factory AiConnectionModel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiConnectionModel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AiConnectionModel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AiConnectionModel.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'jsonMode')
    ..aOB(3, _omitFieldNames ? '' : 'legacyTokenLimit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiConnectionModel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiConnectionModel copyWith(void Function(AiConnectionModel) updates) =>
      super.copyWith((message) => updates(message as AiConnectionModel))
          as AiConnectionModel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AiConnectionModel() / AiConnectionModel.new instead')
  static AiConnectionModel create() => AiConnectionModel._();
  static $pb.GeneratedMessage $_createMessage() => AiConnectionModel._();
  @$core.override
  AiConnectionModel createEmptyInstance() => AiConnectionModel._();
  @$core.pragma('dart2js:noInline')
  static AiConnectionModel getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AiConnectionModel>(
          AiConnectionModel.$_createMessage);
  static AiConnectionModel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get jsonMode => $_getBF(1);
  @$pb.TagNumber(2)
  set jsonMode($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJsonMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearJsonMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get legacyTokenLimit => $_getBF(2);
  @$pb.TagNumber(3)
  set legacyTokenLimit($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLegacyTokenLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLegacyTokenLimit() => $_clearField(3);
}

class AiConnection extends $pb.GeneratedMessage {
  factory AiConnection({
    $core.String? id,
    $core.String? name,
    AiProtocol? protocol,
    $core.String? baseUrl,
    $core.bool? enabled,
    $core.int? dailyRequests,
    $core.Iterable<AiConnectionModel>? models,
    $core.bool? keyConfigured,
    $core.bool? catalogAvailable,
  }) {
    final result = AiConnection._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (protocol != null) result.protocol = protocol;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (enabled != null) result.enabled = enabled;
    if (dailyRequests != null) result.dailyRequests = dailyRequests;
    if (models != null) result.models.addAll(models);
    if (keyConfigured != null) result.keyConfigured = keyConfigured;
    if (catalogAvailable != null) result.catalogAvailable = catalogAvailable;
    return result;
  }

  AiConnection._();

  factory AiConnection.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiConnection()..mergeFromBuffer(data, registry);
  factory AiConnection.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiConnection()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AiConnection',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AiConnection.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aE<AiProtocol>(3, _omitFieldNames ? '' : 'protocol',
        enumValues: AiProtocol.values)
    ..aOS(4, _omitFieldNames ? '' : 'baseUrl')
    ..aOB(5, _omitFieldNames ? '' : 'enabled')
    ..aI(6, _omitFieldNames ? '' : 'dailyRequests')
    ..pPM<AiConnectionModel>(7, _omitFieldNames ? '' : 'models',
        subBuilder: AiConnectionModel.$_createMessage)
    ..aOB(8, _omitFieldNames ? '' : 'keyConfigured')
    ..aOB(9, _omitFieldNames ? '' : 'catalogAvailable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiConnection clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiConnection copyWith(void Function(AiConnection) updates) =>
      super.copyWith((message) => updates(message as AiConnection))
          as AiConnection;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AiConnection() / AiConnection.new instead')
  static AiConnection create() => AiConnection._();
  static $pb.GeneratedMessage $_createMessage() => AiConnection._();
  @$core.override
  AiConnection createEmptyInstance() => AiConnection._();
  @$core.pragma('dart2js:noInline')
  static AiConnection getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AiConnection>(
          AiConnection.$_createMessage);
  static AiConnection? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  AiProtocol get protocol => $_getN(2);
  @$pb.TagNumber(3)
  set protocol(AiProtocol value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasProtocol() => $_has(2);
  @$pb.TagNumber(3)
  void clearProtocol() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get baseUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set baseUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBaseUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearBaseUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get enabled => $_getBF(4);
  @$pb.TagNumber(5)
  set enabled($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEnabled() => $_has(4);
  @$pb.TagNumber(5)
  void clearEnabled() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get dailyRequests => $_getIZ(5);
  @$pb.TagNumber(6)
  set dailyRequests($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDailyRequests() => $_has(5);
  @$pb.TagNumber(6)
  void clearDailyRequests() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<AiConnectionModel> get models => $_getList(6);

  @$pb.TagNumber(8)
  $core.bool get keyConfigured => $_getBF(7);
  @$pb.TagNumber(8)
  set keyConfigured($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasKeyConfigured() => $_has(7);
  @$pb.TagNumber(8)
  void clearKeyConfigured() => $_clearField(8);

  /// A catalog response alone does not confirm access to every listed model.
  @$pb.TagNumber(9)
  $core.bool get catalogAvailable => $_getBF(8);
  @$pb.TagNumber(9)
  set catalogAvailable($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCatalogAvailable() => $_has(8);
  @$pb.TagNumber(9)
  void clearCatalogAvailable() => $_clearField(9);
}

class SaveAiConnectionRequest extends $pb.GeneratedMessage {
  factory SaveAiConnectionRequest({
    AiConnection? connection,
    $core.String? apiKey,
  }) {
    final result = SaveAiConnectionRequest._();
    if (connection != null) result.connection = connection;
    if (apiKey != null) result.apiKey = apiKey;
    return result;
  }

  SaveAiConnectionRequest._();

  factory SaveAiConnectionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveAiConnectionRequest()..mergeFromBuffer(data, registry);
  factory SaveAiConnectionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveAiConnectionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveAiConnectionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SaveAiConnectionRequest.$_createMessage)
    ..aOM<AiConnection>(1, _omitFieldNames ? '' : 'connection',
        subBuilder: AiConnection.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'apiKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveAiConnectionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveAiConnectionRequest copyWith(
          void Function(SaveAiConnectionRequest) updates) =>
      super.copyWith((message) => updates(message as SaveAiConnectionRequest))
          as SaveAiConnectionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveAiConnectionRequest() / SaveAiConnectionRequest.new instead')
  static SaveAiConnectionRequest create() => SaveAiConnectionRequest._();
  static $pb.GeneratedMessage $_createMessage() => SaveAiConnectionRequest._();
  @$core.override
  SaveAiConnectionRequest createEmptyInstance() => SaveAiConnectionRequest._();
  @$core.pragma('dart2js:noInline')
  static SaveAiConnectionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaveAiConnectionRequest>(
          SaveAiConnectionRequest.$_createMessage);
  static SaveAiConnectionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AiConnection get connection => $_getN(0);
  @$pb.TagNumber(1)
  set connection(AiConnection value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConnection() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnection() => $_clearField(1);
  @$pb.TagNumber(1)
  AiConnection ensureConnection() => $_ensure(0);

  /// Empty leaves the stored key in place when editing an existing connection.
  @$pb.TagNumber(2)
  $core.String get apiKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set apiKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApiKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearApiKey() => $_clearField(2);
}

class SaveAiConnectionResponse extends $pb.GeneratedMessage {
  factory SaveAiConnectionResponse({
    AiAgentSettings? settings,
  }) {
    final result = SaveAiConnectionResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  SaveAiConnectionResponse._();

  factory SaveAiConnectionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveAiConnectionResponse()..mergeFromBuffer(data, registry);
  factory SaveAiConnectionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SaveAiConnectionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SaveAiConnectionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SaveAiConnectionResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveAiConnectionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SaveAiConnectionResponse copyWith(
          void Function(SaveAiConnectionResponse) updates) =>
      super.copyWith((message) => updates(message as SaveAiConnectionResponse))
          as SaveAiConnectionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SaveAiConnectionResponse() / SaveAiConnectionResponse.new instead')
  static SaveAiConnectionResponse create() => SaveAiConnectionResponse._();
  static $pb.GeneratedMessage $_createMessage() => SaveAiConnectionResponse._();
  @$core.override
  SaveAiConnectionResponse createEmptyInstance() =>
      SaveAiConnectionResponse._();
  @$core.pragma('dart2js:noInline')
  static SaveAiConnectionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SaveAiConnectionResponse>(
          SaveAiConnectionResponse.$_createMessage);
  static SaveAiConnectionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

class DeleteAiConnectionRequest extends $pb.GeneratedMessage {
  factory DeleteAiConnectionRequest({
    $core.String? connectionId,
  }) {
    final result = DeleteAiConnectionRequest._();
    if (connectionId != null) result.connectionId = connectionId;
    return result;
  }

  DeleteAiConnectionRequest._();

  factory DeleteAiConnectionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAiConnectionRequest()..mergeFromBuffer(data, registry);
  factory DeleteAiConnectionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAiConnectionRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAiConnectionRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: DeleteAiConnectionRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'connectionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAiConnectionRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAiConnectionRequest copyWith(
          void Function(DeleteAiConnectionRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteAiConnectionRequest))
          as DeleteAiConnectionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteAiConnectionRequest() / DeleteAiConnectionRequest.new instead')
  static DeleteAiConnectionRequest create() => DeleteAiConnectionRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteAiConnectionRequest._();
  @$core.override
  DeleteAiConnectionRequest createEmptyInstance() =>
      DeleteAiConnectionRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteAiConnectionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAiConnectionRequest>(
          DeleteAiConnectionRequest.$_createMessage);
  static DeleteAiConnectionRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get connectionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set connectionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectionId() => $_clearField(1);
}

class DeleteAiConnectionResponse extends $pb.GeneratedMessage {
  factory DeleteAiConnectionResponse({
    AiAgentSettings? settings,
  }) {
    final result = DeleteAiConnectionResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  DeleteAiConnectionResponse._();

  factory DeleteAiConnectionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAiConnectionResponse()..mergeFromBuffer(data, registry);
  factory DeleteAiConnectionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteAiConnectionResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAiConnectionResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: DeleteAiConnectionResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAiConnectionResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAiConnectionResponse copyWith(
          void Function(DeleteAiConnectionResponse) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteAiConnectionResponse))
          as DeleteAiConnectionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteAiConnectionResponse() / DeleteAiConnectionResponse.new instead')
  static DeleteAiConnectionResponse create() => DeleteAiConnectionResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteAiConnectionResponse._();
  @$core.override
  DeleteAiConnectionResponse createEmptyInstance() =>
      DeleteAiConnectionResponse._();
  @$core.pragma('dart2js:noInline')
  static DeleteAiConnectionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAiConnectionResponse>(
          DeleteAiConnectionResponse.$_createMessage);
  static DeleteAiConnectionResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

class ListAiConnectionModelsRequest extends $pb.GeneratedMessage {
  factory ListAiConnectionModelsRequest({
    $core.String? connectionId,
  }) {
    final result = ListAiConnectionModelsRequest._();
    if (connectionId != null) result.connectionId = connectionId;
    return result;
  }

  ListAiConnectionModelsRequest._();

  factory ListAiConnectionModelsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAiConnectionModelsRequest()..mergeFromBuffer(data, registry);
  factory ListAiConnectionModelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAiConnectionModelsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAiConnectionModelsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ListAiConnectionModelsRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'connectionId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAiConnectionModelsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAiConnectionModelsRequest copyWith(
          void Function(ListAiConnectionModelsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListAiConnectionModelsRequest))
          as ListAiConnectionModelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAiConnectionModelsRequest() / ListAiConnectionModelsRequest.new instead')
  static ListAiConnectionModelsRequest create() =>
      ListAiConnectionModelsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListAiConnectionModelsRequest._();
  @$core.override
  ListAiConnectionModelsRequest createEmptyInstance() =>
      ListAiConnectionModelsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListAiConnectionModelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAiConnectionModelsRequest>(
          ListAiConnectionModelsRequest.$_createMessage);
  static ListAiConnectionModelsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get connectionId => $_getSZ(0);
  @$pb.TagNumber(1)
  set connectionId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectionId() => $_clearField(1);
}

class ListAiConnectionModelsResponse extends $pb.GeneratedMessage {
  factory ListAiConnectionModelsResponse({
    $core.Iterable<$core.String>? modelIds,
    $core.bool? catalogAvailable,
  }) {
    final result = ListAiConnectionModelsResponse._();
    if (modelIds != null) result.modelIds.addAll(modelIds);
    if (catalogAvailable != null) result.catalogAvailable = catalogAvailable;
    return result;
  }

  ListAiConnectionModelsResponse._();

  factory ListAiConnectionModelsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAiConnectionModelsResponse()..mergeFromBuffer(data, registry);
  factory ListAiConnectionModelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAiConnectionModelsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAiConnectionModelsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ListAiConnectionModelsResponse.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'modelIds')
    ..aOB(2, _omitFieldNames ? '' : 'catalogAvailable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAiConnectionModelsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAiConnectionModelsResponse copyWith(
          void Function(ListAiConnectionModelsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListAiConnectionModelsResponse))
          as ListAiConnectionModelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAiConnectionModelsResponse() / ListAiConnectionModelsResponse.new instead')
  static ListAiConnectionModelsResponse create() =>
      ListAiConnectionModelsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListAiConnectionModelsResponse._();
  @$core.override
  ListAiConnectionModelsResponse createEmptyInstance() =>
      ListAiConnectionModelsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListAiConnectionModelsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAiConnectionModelsResponse>(
          ListAiConnectionModelsResponse.$_createMessage);
  static ListAiConnectionModelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get modelIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get catalogAvailable => $_getBF(1);
  @$pb.TagNumber(2)
  set catalogAvailable($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCatalogAvailable() => $_has(1);
  @$pb.TagNumber(2)
  void clearCatalogAvailable() => $_clearField(2);
}

class SetAiAgentDefaultRequest extends $pb.GeneratedMessage {
  factory SetAiAgentDefaultRequest({
    $core.bool? enabled,
    AiModelRef? model,
  }) {
    final result = SetAiAgentDefaultRequest._();
    if (enabled != null) result.enabled = enabled;
    if (model != null) result.model = model;
    return result;
  }

  SetAiAgentDefaultRequest._();

  factory SetAiAgentDefaultRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAiAgentDefaultRequest()..mergeFromBuffer(data, registry);
  factory SetAiAgentDefaultRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAiAgentDefaultRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetAiAgentDefaultRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SetAiAgentDefaultRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOM<AiModelRef>(2, _omitFieldNames ? '' : 'model',
        subBuilder: AiModelRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAiAgentDefaultRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAiAgentDefaultRequest copyWith(
          void Function(SetAiAgentDefaultRequest) updates) =>
      super.copyWith((message) => updates(message as SetAiAgentDefaultRequest))
          as SetAiAgentDefaultRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetAiAgentDefaultRequest() / SetAiAgentDefaultRequest.new instead')
  static SetAiAgentDefaultRequest create() => SetAiAgentDefaultRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetAiAgentDefaultRequest._();
  @$core.override
  SetAiAgentDefaultRequest createEmptyInstance() =>
      SetAiAgentDefaultRequest._();
  @$core.pragma('dart2js:noInline')
  static SetAiAgentDefaultRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetAiAgentDefaultRequest>(
          SetAiAgentDefaultRequest.$_createMessage);
  static SetAiAgentDefaultRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  AiModelRef get model => $_getN(1);
  @$pb.TagNumber(2)
  set model(AiModelRef value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearModel() => $_clearField(2);
  @$pb.TagNumber(2)
  AiModelRef ensureModel() => $_ensure(1);
}

class SetAiAgentDefaultResponse extends $pb.GeneratedMessage {
  factory SetAiAgentDefaultResponse({
    AiAgentSettings? settings,
  }) {
    final result = SetAiAgentDefaultResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  SetAiAgentDefaultResponse._();

  factory SetAiAgentDefaultResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAiAgentDefaultResponse()..mergeFromBuffer(data, registry);
  factory SetAiAgentDefaultResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAiAgentDefaultResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetAiAgentDefaultResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SetAiAgentDefaultResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAiAgentDefaultResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAiAgentDefaultResponse copyWith(
          void Function(SetAiAgentDefaultResponse) updates) =>
      super.copyWith((message) => updates(message as SetAiAgentDefaultResponse))
          as SetAiAgentDefaultResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetAiAgentDefaultResponse() / SetAiAgentDefaultResponse.new instead')
  static SetAiAgentDefaultResponse create() => SetAiAgentDefaultResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      SetAiAgentDefaultResponse._();
  @$core.override
  SetAiAgentDefaultResponse createEmptyInstance() =>
      SetAiAgentDefaultResponse._();
  @$core.pragma('dart2js:noInline')
  static SetAiAgentDefaultResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetAiAgentDefaultResponse>(
          SetAiAgentDefaultResponse.$_createMessage);
  static SetAiAgentDefaultResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

enum SetAvalAiKeyRequest_Change { apiKey, remove, notSet }

class SetAvalAiKeyRequest extends $pb.GeneratedMessage {
  factory SetAvalAiKeyRequest({
    $core.String? apiKey,
    $core.bool? remove,
  }) {
    final result = SetAvalAiKeyRequest._();
    if (apiKey != null) result.apiKey = apiKey;
    if (remove != null) result.remove = remove;
    return result;
  }

  SetAvalAiKeyRequest._();

  factory SetAvalAiKeyRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAvalAiKeyRequest()..mergeFromBuffer(data, registry);
  factory SetAvalAiKeyRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAvalAiKeyRequest()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SetAvalAiKeyRequest_Change>
      _SetAvalAiKeyRequest_ChangeByTag = {
    1: SetAvalAiKeyRequest_Change.apiKey,
    2: SetAvalAiKeyRequest_Change.remove,
    0: SetAvalAiKeyRequest_Change.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetAvalAiKeyRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SetAvalAiKeyRequest.$_createMessage)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'apiKey')
    ..aOB(2, _omitFieldNames ? '' : 'remove')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAvalAiKeyRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAvalAiKeyRequest copyWith(void Function(SetAvalAiKeyRequest) updates) =>
      super.copyWith((message) => updates(message as SetAvalAiKeyRequest))
          as SetAvalAiKeyRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SetAvalAiKeyRequest() / SetAvalAiKeyRequest.new instead')
  static SetAvalAiKeyRequest create() => SetAvalAiKeyRequest._();
  static $pb.GeneratedMessage $_createMessage() => SetAvalAiKeyRequest._();
  @$core.override
  SetAvalAiKeyRequest createEmptyInstance() => SetAvalAiKeyRequest._();
  @$core.pragma('dart2js:noInline')
  static SetAvalAiKeyRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetAvalAiKeyRequest>(
          SetAvalAiKeyRequest.$_createMessage);
  static SetAvalAiKeyRequest? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  SetAvalAiKeyRequest_Change whichChange() =>
      _SetAvalAiKeyRequest_ChangeByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearChange() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get apiKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set apiKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApiKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearApiKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get remove => $_getBF(1);
  @$pb.TagNumber(2)
  set remove($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemove() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemove() => $_clearField(2);
}

class SetAvalAiKeyResponse extends $pb.GeneratedMessage {
  factory SetAvalAiKeyResponse({
    AiAgentSettings? settings,
  }) {
    final result = SetAvalAiKeyResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  SetAvalAiKeyResponse._();

  factory SetAvalAiKeyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAvalAiKeyResponse()..mergeFromBuffer(data, registry);
  factory SetAvalAiKeyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetAvalAiKeyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetAvalAiKeyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: SetAvalAiKeyResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAvalAiKeyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAvalAiKeyResponse copyWith(void Function(SetAvalAiKeyResponse) updates) =>
      super.copyWith((message) => updates(message as SetAvalAiKeyResponse))
          as SetAvalAiKeyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SetAvalAiKeyResponse() / SetAvalAiKeyResponse.new instead')
  static SetAvalAiKeyResponse create() => SetAvalAiKeyResponse._();
  static $pb.GeneratedMessage $_createMessage() => SetAvalAiKeyResponse._();
  @$core.override
  SetAvalAiKeyResponse createEmptyInstance() => SetAvalAiKeyResponse._();
  @$core.pragma('dart2js:noInline')
  static SetAvalAiKeyResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetAvalAiKeyResponse>(
          SetAvalAiKeyResponse.$_createMessage);
  static SetAvalAiKeyResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

class ListAvalAiModelsRequest extends $pb.GeneratedMessage {
  factory ListAvalAiModelsRequest() => ListAvalAiModelsRequest._();

  ListAvalAiModelsRequest._();

  factory ListAvalAiModelsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAvalAiModelsRequest()..mergeFromBuffer(data, registry);
  factory ListAvalAiModelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAvalAiModelsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAvalAiModelsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ListAvalAiModelsRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAvalAiModelsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAvalAiModelsRequest copyWith(
          void Function(ListAvalAiModelsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAvalAiModelsRequest))
          as ListAvalAiModelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAvalAiModelsRequest() / ListAvalAiModelsRequest.new instead')
  static ListAvalAiModelsRequest create() => ListAvalAiModelsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListAvalAiModelsRequest._();
  @$core.override
  ListAvalAiModelsRequest createEmptyInstance() => ListAvalAiModelsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListAvalAiModelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAvalAiModelsRequest>(
          ListAvalAiModelsRequest.$_createMessage);
  static ListAvalAiModelsRequest? _defaultInstance;
}

class ListAvalAiModelsResponse extends $pb.GeneratedMessage {
  factory ListAvalAiModelsResponse({
    $core.Iterable<$core.String>? modelIds,
  }) {
    final result = ListAvalAiModelsResponse._();
    if (modelIds != null) result.modelIds.addAll(modelIds);
    return result;
  }

  ListAvalAiModelsResponse._();

  factory ListAvalAiModelsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAvalAiModelsResponse()..mergeFromBuffer(data, registry);
  factory ListAvalAiModelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListAvalAiModelsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAvalAiModelsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ListAvalAiModelsResponse.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'modelIds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAvalAiModelsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAvalAiModelsResponse copyWith(
          void Function(ListAvalAiModelsResponse) updates) =>
      super.copyWith((message) => updates(message as ListAvalAiModelsResponse))
          as ListAvalAiModelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListAvalAiModelsResponse() / ListAvalAiModelsResponse.new instead')
  static ListAvalAiModelsResponse create() => ListAvalAiModelsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListAvalAiModelsResponse._();
  @$core.override
  ListAvalAiModelsResponse createEmptyInstance() =>
      ListAvalAiModelsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListAvalAiModelsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAvalAiModelsResponse>(
          ListAvalAiModelsResponse.$_createMessage);
  static ListAvalAiModelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get modelIds => $_getList(0);
}

class UpdateAiAgentSettingsRequest extends $pb.GeneratedMessage {
  factory UpdateAiAgentSettingsRequest({
    $core.bool? enabled,
    $core.String? defaultModel,
    $core.Iterable<$core.String>? allowedModels,
    $core.int? dailyRequests,
  }) {
    final result = UpdateAiAgentSettingsRequest._();
    if (enabled != null) result.enabled = enabled;
    if (defaultModel != null) result.defaultModel = defaultModel;
    if (allowedModels != null) result.allowedModels.addAll(allowedModels);
    if (dailyRequests != null) result.dailyRequests = dailyRequests;
    return result;
  }

  UpdateAiAgentSettingsRequest._();

  factory UpdateAiAgentSettingsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAiAgentSettingsRequest()..mergeFromBuffer(data, registry);
  factory UpdateAiAgentSettingsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAiAgentSettingsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAiAgentSettingsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: UpdateAiAgentSettingsRequest.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aOS(2, _omitFieldNames ? '' : 'defaultModel')
    ..pPS(3, _omitFieldNames ? '' : 'allowedModels')
    ..aI(4, _omitFieldNames ? '' : 'dailyRequests')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAiAgentSettingsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAiAgentSettingsRequest copyWith(
          void Function(UpdateAiAgentSettingsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateAiAgentSettingsRequest))
          as UpdateAiAgentSettingsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateAiAgentSettingsRequest() / UpdateAiAgentSettingsRequest.new instead')
  static UpdateAiAgentSettingsRequest create() =>
      UpdateAiAgentSettingsRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateAiAgentSettingsRequest._();
  @$core.override
  UpdateAiAgentSettingsRequest createEmptyInstance() =>
      UpdateAiAgentSettingsRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateAiAgentSettingsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAiAgentSettingsRequest>(
          UpdateAiAgentSettingsRequest.$_createMessage);
  static UpdateAiAgentSettingsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get defaultModel => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultModel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultModel() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get allowedModels => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get dailyRequests => $_getIZ(3);
  @$pb.TagNumber(4)
  set dailyRequests($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDailyRequests() => $_has(3);
  @$pb.TagNumber(4)
  void clearDailyRequests() => $_clearField(4);
}

class UpdateAiAgentSettingsResponse extends $pb.GeneratedMessage {
  factory UpdateAiAgentSettingsResponse({
    AiAgentSettings? settings,
  }) {
    final result = UpdateAiAgentSettingsResponse._();
    if (settings != null) result.settings = settings;
    return result;
  }

  UpdateAiAgentSettingsResponse._();

  factory UpdateAiAgentSettingsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAiAgentSettingsResponse()..mergeFromBuffer(data, registry);
  factory UpdateAiAgentSettingsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAiAgentSettingsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAiAgentSettingsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: UpdateAiAgentSettingsResponse.$_createMessage)
    ..aOM<AiAgentSettings>(1, _omitFieldNames ? '' : 'settings',
        subBuilder: AiAgentSettings.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAiAgentSettingsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAiAgentSettingsResponse copyWith(
          void Function(UpdateAiAgentSettingsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as UpdateAiAgentSettingsResponse))
          as UpdateAiAgentSettingsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpdateAiAgentSettingsResponse() / UpdateAiAgentSettingsResponse.new instead')
  static UpdateAiAgentSettingsResponse create() =>
      UpdateAiAgentSettingsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpdateAiAgentSettingsResponse._();
  @$core.override
  UpdateAiAgentSettingsResponse createEmptyInstance() =>
      UpdateAiAgentSettingsResponse._();
  @$core.pragma('dart2js:noInline')
  static UpdateAiAgentSettingsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAiAgentSettingsResponse>(
          UpdateAiAgentSettingsResponse.$_createMessage);
  static UpdateAiAgentSettingsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  AiAgentSettings get settings => $_getN(0);
  @$pb.TagNumber(1)
  set settings(AiAgentSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSettings() => $_has(0);
  @$pb.TagNumber(1)
  void clearSettings() => $_clearField(1);
  @$pb.TagNumber(1)
  AiAgentSettings ensureSettings() => $_ensure(0);
}

class AnalysisModels extends $pb.GeneratedMessage {
  factory AnalysisModels({
    $core.Iterable<$core.String>? modelIds,
    $core.bool? extendedOutput,
    $core.Iterable<AiModelRef>? selectedModels,
  }) {
    final result = AnalysisModels._();
    if (modelIds != null) result.modelIds.addAll(modelIds);
    if (extendedOutput != null) result.extendedOutput = extendedOutput;
    if (selectedModels != null) result.selectedModels.addAll(selectedModels);
    return result;
  }

  AnalysisModels._();

  factory AnalysisModels.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisModels()..mergeFromBuffer(data, registry);
  factory AnalysisModels.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisModels()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisModels',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalysisModels.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'modelIds')
    ..aOB(2, _omitFieldNames ? '' : 'extendedOutput')
    ..pPM<AiModelRef>(3, _omitFieldNames ? '' : 'selectedModels',
        subBuilder: AiModelRef.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisModels clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisModels copyWith(void Function(AnalysisModels) updates) =>
      super.copyWith((message) => updates(message as AnalysisModels))
          as AnalysisModels;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AnalysisModels() / AnalysisModels.new instead')
  static AnalysisModels create() => AnalysisModels._();
  static $pb.GeneratedMessage $_createMessage() => AnalysisModels._();
  @$core.override
  AnalysisModels createEmptyInstance() => AnalysisModels._();
  @$core.pragma('dart2js:noInline')
  static AnalysisModels getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalysisModels>(
          AnalysisModels.$_createMessage);
  static AnalysisModels? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get modelIds => $_getList(0);

  /// Explicit retry for one model whose earlier output reached its token limit.
  @$pb.TagNumber(2)
  $core.bool get extendedOutput => $_getBF(1);
  @$pb.TagNumber(2)
  set extendedOutput($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExtendedOutput() => $_has(1);
  @$pb.TagNumber(2)
  void clearExtendedOutput() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<AiModelRef> get selectedModels => $_getList(2);
}

class AnalyzeReportsRequest extends $pb.GeneratedMessage {
  factory AnalyzeReportsRequest({
    $core.Iterable<$core.String>? reportIds,
    AnalysisModels? models,
  }) {
    final result = AnalyzeReportsRequest._();
    if (reportIds != null) result.reportIds.addAll(reportIds);
    if (models != null) result.models = models;
    return result;
  }

  AnalyzeReportsRequest._();

  factory AnalyzeReportsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeReportsRequest()..mergeFromBuffer(data, registry);
  factory AnalyzeReportsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeReportsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalyzeReportsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalyzeReportsRequest.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'reportIds')
    ..aOM<AnalysisModels>(2, _omitFieldNames ? '' : 'models',
        subBuilder: AnalysisModels.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeReportsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeReportsRequest copyWith(
          void Function(AnalyzeReportsRequest) updates) =>
      super.copyWith((message) => updates(message as AnalyzeReportsRequest))
          as AnalyzeReportsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AnalyzeReportsRequest() / AnalyzeReportsRequest.new instead')
  static AnalyzeReportsRequest create() => AnalyzeReportsRequest._();
  static $pb.GeneratedMessage $_createMessage() => AnalyzeReportsRequest._();
  @$core.override
  AnalyzeReportsRequest createEmptyInstance() => AnalyzeReportsRequest._();
  @$core.pragma('dart2js:noInline')
  static AnalyzeReportsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalyzeReportsRequest>(
          AnalyzeReportsRequest.$_createMessage);
  static AnalyzeReportsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get reportIds => $_getList(0);

  @$pb.TagNumber(2)
  AnalysisModels get models => $_getN(1);
  @$pb.TagNumber(2)
  set models(AnalysisModels value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasModels() => $_has(1);
  @$pb.TagNumber(2)
  void clearModels() => $_clearField(2);
  @$pb.TagNumber(2)
  AnalysisModels ensureModels() => $_ensure(1);
}

class AnalyzeOpportunityRequest extends $pb.GeneratedMessage {
  factory AnalyzeOpportunityRequest({
    $fixnum.Int64? opportunityId,
    AnalysisModels? models,
  }) {
    final result = AnalyzeOpportunityRequest._();
    if (opportunityId != null) result.opportunityId = opportunityId;
    if (models != null) result.models = models;
    return result;
  }

  AnalyzeOpportunityRequest._();

  factory AnalyzeOpportunityRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeOpportunityRequest()..mergeFromBuffer(data, registry);
  factory AnalyzeOpportunityRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeOpportunityRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalyzeOpportunityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalyzeOpportunityRequest.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'opportunityId')
    ..aOM<AnalysisModels>(2, _omitFieldNames ? '' : 'models',
        subBuilder: AnalysisModels.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeOpportunityRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeOpportunityRequest copyWith(
          void Function(AnalyzeOpportunityRequest) updates) =>
      super.copyWith((message) => updates(message as AnalyzeOpportunityRequest))
          as AnalyzeOpportunityRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AnalyzeOpportunityRequest() / AnalyzeOpportunityRequest.new instead')
  static AnalyzeOpportunityRequest create() => AnalyzeOpportunityRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      AnalyzeOpportunityRequest._();
  @$core.override
  AnalyzeOpportunityRequest createEmptyInstance() =>
      AnalyzeOpportunityRequest._();
  @$core.pragma('dart2js:noInline')
  static AnalyzeOpportunityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalyzeOpportunityRequest>(
          AnalyzeOpportunityRequest.$_createMessage);
  static AnalyzeOpportunityRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get opportunityId => $_getI64(0);
  @$pb.TagNumber(1)
  set opportunityId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOpportunityId() => $_has(0);
  @$pb.TagNumber(1)
  void clearOpportunityId() => $_clearField(1);

  @$pb.TagNumber(2)
  AnalysisModels get models => $_getN(1);
  @$pb.TagNumber(2)
  set models(AnalysisModels value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasModels() => $_has(1);
  @$pb.TagNumber(2)
  void clearModels() => $_clearField(2);
  @$pb.TagNumber(2)
  AnalysisModels ensureModels() => $_ensure(1);
}

class ReportAnalysisEvidence extends $pb.GeneratedMessage {
  factory ReportAnalysisEvidence({
    ResearchReference? report,
    $core.Iterable<$1.Metric>? metrics,
    $core.bool? insufficientSample,
  }) {
    final result = ReportAnalysisEvidence._();
    if (report != null) result.report = report;
    if (metrics != null) result.metrics.addAll(metrics);
    if (insufficientSample != null)
      result.insufficientSample = insufficientSample;
    return result;
  }

  ReportAnalysisEvidence._();

  factory ReportAnalysisEvidence.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportAnalysisEvidence()..mergeFromBuffer(data, registry);
  factory ReportAnalysisEvidence.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReportAnalysisEvidence()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReportAnalysisEvidence',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ReportAnalysisEvidence.$_createMessage)
    ..aOM<ResearchReference>(1, _omitFieldNames ? '' : 'report',
        subBuilder: ResearchReference.$_createMessage)
    ..pPM<$1.Metric>(2, _omitFieldNames ? '' : 'metrics',
        subBuilder: $1.Metric.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'insufficientSample')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportAnalysisEvidence clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReportAnalysisEvidence copyWith(
          void Function(ReportAnalysisEvidence) updates) =>
      super.copyWith((message) => updates(message as ReportAnalysisEvidence))
          as ReportAnalysisEvidence;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ReportAnalysisEvidence() / ReportAnalysisEvidence.new instead')
  static ReportAnalysisEvidence create() => ReportAnalysisEvidence._();
  static $pb.GeneratedMessage $_createMessage() => ReportAnalysisEvidence._();
  @$core.override
  ReportAnalysisEvidence createEmptyInstance() => ReportAnalysisEvidence._();
  @$core.pragma('dart2js:noInline')
  static ReportAnalysisEvidence getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReportAnalysisEvidence>(
          ReportAnalysisEvidence.$_createMessage);
  static ReportAnalysisEvidence? _defaultInstance;

  @$pb.TagNumber(1)
  ResearchReference get report => $_getN(0);
  @$pb.TagNumber(1)
  set report(ResearchReference value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReport() => $_has(0);
  @$pb.TagNumber(1)
  void clearReport() => $_clearField(1);
  @$pb.TagNumber(1)
  ResearchReference ensureReport() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$1.Metric> get metrics => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get insufficientSample => $_getBF(2);
  @$pb.TagNumber(3)
  set insufficientSample($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasInsufficientSample() => $_has(2);
  @$pb.TagNumber(3)
  void clearInsufficientSample() => $_clearField(3);
}

class AnalyzeReportsResponse extends $pb.GeneratedMessage {
  factory AnalyzeReportsResponse({
    $core.Iterable<ReportAnalysisEvidence>? evidence,
    $core.Iterable<$0.Assumption>? blockingAssumptions,
    $core.int? minimumClosedTrades,
    $core.Iterable<ModelAnalysis>? analyses,
  }) {
    final result = AnalyzeReportsResponse._();
    if (evidence != null) result.evidence.addAll(evidence);
    if (blockingAssumptions != null)
      result.blockingAssumptions.addAll(blockingAssumptions);
    if (minimumClosedTrades != null)
      result.minimumClosedTrades = minimumClosedTrades;
    if (analyses != null) result.analyses.addAll(analyses);
    return result;
  }

  AnalyzeReportsResponse._();

  factory AnalyzeReportsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeReportsResponse()..mergeFromBuffer(data, registry);
  factory AnalyzeReportsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeReportsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalyzeReportsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalyzeReportsResponse.$_createMessage)
    ..pPM<ReportAnalysisEvidence>(1, _omitFieldNames ? '' : 'evidence',
        subBuilder: ReportAnalysisEvidence.$_createMessage)
    ..pPM<$0.Assumption>(2, _omitFieldNames ? '' : 'blockingAssumptions',
        subBuilder: $0.Assumption.$_createMessage)
    ..aI(3, _omitFieldNames ? '' : 'minimumClosedTrades')
    ..pPM<ModelAnalysis>(4, _omitFieldNames ? '' : 'analyses',
        subBuilder: ModelAnalysis.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeReportsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeReportsResponse copyWith(
          void Function(AnalyzeReportsResponse) updates) =>
      super.copyWith((message) => updates(message as AnalyzeReportsResponse))
          as AnalyzeReportsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AnalyzeReportsResponse() / AnalyzeReportsResponse.new instead')
  static AnalyzeReportsResponse create() => AnalyzeReportsResponse._();
  static $pb.GeneratedMessage $_createMessage() => AnalyzeReportsResponse._();
  @$core.override
  AnalyzeReportsResponse createEmptyInstance() => AnalyzeReportsResponse._();
  @$core.pragma('dart2js:noInline')
  static AnalyzeReportsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalyzeReportsResponse>(
          AnalyzeReportsResponse.$_createMessage);
  static AnalyzeReportsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ReportAnalysisEvidence> get evidence => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$0.Assumption> get blockingAssumptions => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get minimumClosedTrades => $_getIZ(2);
  @$pb.TagNumber(3)
  set minimumClosedTrades($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMinimumClosedTrades() => $_has(2);
  @$pb.TagNumber(3)
  void clearMinimumClosedTrades() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ModelAnalysis> get analyses => $_getList(3);
}

class AnalyzeOpportunityResponse extends $pb.GeneratedMessage {
  factory AnalyzeOpportunityResponse({
    ExplainOpportunityResponse? evidence,
    $1.Money? open,
    $1.Money? high,
    $1.Money? low,
    $core.String? symbol,
    $core.Iterable<ModelAnalysis>? analyses,
  }) {
    final result = AnalyzeOpportunityResponse._();
    if (evidence != null) result.evidence = evidence;
    if (open != null) result.open = open;
    if (high != null) result.high = high;
    if (low != null) result.low = low;
    if (symbol != null) result.symbol = symbol;
    if (analyses != null) result.analyses.addAll(analyses);
    return result;
  }

  AnalyzeOpportunityResponse._();

  factory AnalyzeOpportunityResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeOpportunityResponse()..mergeFromBuffer(data, registry);
  factory AnalyzeOpportunityResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalyzeOpportunityResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalyzeOpportunityResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalyzeOpportunityResponse.$_createMessage)
    ..aOM<ExplainOpportunityResponse>(1, _omitFieldNames ? '' : 'evidence',
        subBuilder: ExplainOpportunityResponse.$_createMessage)
    ..aOM<$1.Money>(2, _omitFieldNames ? '' : 'open',
        subBuilder: $1.Money.$_createMessage)
    ..aOM<$1.Money>(3, _omitFieldNames ? '' : 'high',
        subBuilder: $1.Money.$_createMessage)
    ..aOM<$1.Money>(4, _omitFieldNames ? '' : 'low',
        subBuilder: $1.Money.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'symbol')
    ..pPM<ModelAnalysis>(6, _omitFieldNames ? '' : 'analyses',
        subBuilder: ModelAnalysis.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeOpportunityResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalyzeOpportunityResponse copyWith(
          void Function(AnalyzeOpportunityResponse) updates) =>
      super.copyWith(
              (message) => updates(message as AnalyzeOpportunityResponse))
          as AnalyzeOpportunityResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AnalyzeOpportunityResponse() / AnalyzeOpportunityResponse.new instead')
  static AnalyzeOpportunityResponse create() => AnalyzeOpportunityResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AnalyzeOpportunityResponse._();
  @$core.override
  AnalyzeOpportunityResponse createEmptyInstance() =>
      AnalyzeOpportunityResponse._();
  @$core.pragma('dart2js:noInline')
  static AnalyzeOpportunityResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnalyzeOpportunityResponse>(
          AnalyzeOpportunityResponse.$_createMessage);
  static AnalyzeOpportunityResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ExplainOpportunityResponse get evidence => $_getN(0);
  @$pb.TagNumber(1)
  set evidence(ExplainOpportunityResponse value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvidence() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvidence() => $_clearField(1);
  @$pb.TagNumber(1)
  ExplainOpportunityResponse ensureEvidence() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.Money get open => $_getN(1);
  @$pb.TagNumber(2)
  set open($1.Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOpen() => $_has(1);
  @$pb.TagNumber(2)
  void clearOpen() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Money ensureOpen() => $_ensure(1);

  @$pb.TagNumber(3)
  $1.Money get high => $_getN(2);
  @$pb.TagNumber(3)
  set high($1.Money value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHigh() => $_has(2);
  @$pb.TagNumber(3)
  void clearHigh() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Money ensureHigh() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Money get low => $_getN(3);
  @$pb.TagNumber(4)
  set low($1.Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLow() => $_has(3);
  @$pb.TagNumber(4)
  void clearLow() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Money ensureLow() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.String get symbol => $_getSZ(4);
  @$pb.TagNumber(5)
  set symbol($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSymbol() => $_has(4);
  @$pb.TagNumber(5)
  void clearSymbol() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<ModelAnalysis> get analyses => $_getList(5);
}

/// A point can cite only evidence references issued by the engine for this request.
class AnalysisPoint extends $pb.GeneratedMessage {
  factory AnalysisPoint({
    $core.String? text,
    $core.Iterable<$core.String>? evidenceRefs,
  }) {
    final result = AnalysisPoint._();
    if (text != null) result.text = text;
    if (evidenceRefs != null) result.evidenceRefs.addAll(evidenceRefs);
    return result;
  }

  AnalysisPoint._();

  factory AnalysisPoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisPoint()..mergeFromBuffer(data, registry);
  factory AnalysisPoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AnalysisPoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnalysisPoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: AnalysisPoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..pPS(2, _omitFieldNames ? '' : 'evidenceRefs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisPoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnalysisPoint copyWith(void Function(AnalysisPoint) updates) =>
      super.copyWith((message) => updates(message as AnalysisPoint))
          as AnalysisPoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AnalysisPoint() / AnalysisPoint.new instead')
  static AnalysisPoint create() => AnalysisPoint._();
  static $pb.GeneratedMessage $_createMessage() => AnalysisPoint._();
  @$core.override
  AnalysisPoint createEmptyInstance() => AnalysisPoint._();
  @$core.pragma('dart2js:noInline')
  static AnalysisPoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalysisPoint>(
          AnalysisPoint.$_createMessage);
  static AnalysisPoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get evidenceRefs => $_getList(1);
}

class ModelAnalysis extends $pb.GeneratedMessage {
  factory ModelAnalysis({
    $core.String? modelId,
    AnalysisStatus? status,
    $core.Iterable<AnalysisPoint>? findings,
    AnalysisPoint? followUp,
    $core.int? inputTokens,
    $core.int? outputTokens,
    $core.bool? cached,
    AiModelRef? selection,
    $core.String? connectionName,
    $core.bool? usageUnknown,
  }) {
    final result = ModelAnalysis._();
    if (modelId != null) result.modelId = modelId;
    if (status != null) result.status = status;
    if (findings != null) result.findings.addAll(findings);
    if (followUp != null) result.followUp = followUp;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (cached != null) result.cached = cached;
    if (selection != null) result.selection = selection;
    if (connectionName != null) result.connectionName = connectionName;
    if (usageUnknown != null) result.usageUnknown = usageUnknown;
    return result;
  }

  ModelAnalysis._();

  factory ModelAnalysis.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelAnalysis()..mergeFromBuffer(data, registry);
  factory ModelAnalysis.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModelAnalysis()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelAnalysis',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'lab.v1'),
      createEmptyInstance: ModelAnalysis.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'modelId')
    ..aE<AnalysisStatus>(2, _omitFieldNames ? '' : 'status',
        enumValues: AnalysisStatus.values)
    ..pPM<AnalysisPoint>(3, _omitFieldNames ? '' : 'findings',
        subBuilder: AnalysisPoint.$_createMessage)
    ..aOM<AnalysisPoint>(4, _omitFieldNames ? '' : 'followUp',
        subBuilder: AnalysisPoint.$_createMessage)
    ..aI(5, _omitFieldNames ? '' : 'inputTokens')
    ..aI(6, _omitFieldNames ? '' : 'outputTokens')
    ..aOB(7, _omitFieldNames ? '' : 'cached')
    ..aOM<AiModelRef>(8, _omitFieldNames ? '' : 'selection',
        subBuilder: AiModelRef.$_createMessage)
    ..aOS(9, _omitFieldNames ? '' : 'connectionName')
    ..aOB(10, _omitFieldNames ? '' : 'usageUnknown')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelAnalysis clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelAnalysis copyWith(void Function(ModelAnalysis) updates) =>
      super.copyWith((message) => updates(message as ModelAnalysis))
          as ModelAnalysis;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModelAnalysis() / ModelAnalysis.new instead')
  static ModelAnalysis create() => ModelAnalysis._();
  static $pb.GeneratedMessage $_createMessage() => ModelAnalysis._();
  @$core.override
  ModelAnalysis createEmptyInstance() => ModelAnalysis._();
  @$core.pragma('dart2js:noInline')
  static ModelAnalysis getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModelAnalysis>(
          ModelAnalysis.$_createMessage);
  static ModelAnalysis? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get modelId => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasModelId() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelId() => $_clearField(1);

  @$pb.TagNumber(2)
  AnalysisStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(AnalysisStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<AnalysisPoint> get findings => $_getList(2);

  @$pb.TagNumber(4)
  AnalysisPoint get followUp => $_getN(3);
  @$pb.TagNumber(4)
  set followUp(AnalysisPoint value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFollowUp() => $_has(3);
  @$pb.TagNumber(4)
  void clearFollowUp() => $_clearField(4);
  @$pb.TagNumber(4)
  AnalysisPoint ensureFollowUp() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get inputTokens => $_getIZ(4);
  @$pb.TagNumber(5)
  set inputTokens($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInputTokens() => $_has(4);
  @$pb.TagNumber(5)
  void clearInputTokens() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get outputTokens => $_getIZ(5);
  @$pb.TagNumber(6)
  set outputTokens($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOutputTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearOutputTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get cached => $_getBF(6);
  @$pb.TagNumber(7)
  set cached($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCached() => $_has(6);
  @$pb.TagNumber(7)
  void clearCached() => $_clearField(7);

  @$pb.TagNumber(8)
  AiModelRef get selection => $_getN(7);
  @$pb.TagNumber(8)
  set selection(AiModelRef value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasSelection() => $_has(7);
  @$pb.TagNumber(8)
  void clearSelection() => $_clearField(8);
  @$pb.TagNumber(8)
  AiModelRef ensureSelection() => $_ensure(7);

  @$pb.TagNumber(9)
  $core.String get connectionName => $_getSZ(8);
  @$pb.TagNumber(9)
  set connectionName($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasConnectionName() => $_has(8);
  @$pb.TagNumber(9)
  void clearConnectionName() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get usageUnknown => $_getBF(9);
  @$pb.TagNumber(10)
  set usageUnknown($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasUsageUnknown() => $_has(9);
  @$pb.TagNumber(10)
  void clearUsageUnknown() => $_clearField(10);
}

class AssistantServiceApi {
  final $pb.RpcClient _client;

  AssistantServiceApi(this._client);

  /// Explain a saved engine observation. This can spend assistant budget.
  $async.Future<ExplainOpportunityResponse> explainOpportunity(
          $pb.ClientContext? ctx, ExplainOpportunityRequest request) =>
      _client.invoke<ExplainOpportunityResponse>(ctx, 'AssistantService',
          'ExplainOpportunity', request, ExplainOpportunityResponse());

  /// Review the out-of-sample evidence of one report or compare up to six reports.
  $async.Future<ReviewReportsResponse> reviewReports(
          $pb.ClientContext? ctx, ReviewReportsRequest request) =>
      _client.invoke<ReviewReportsResponse>(ctx, 'AssistantService',
          'ReviewReports', request, ReviewReportsResponse());

  /// Convert user text to an editable, validated draft or clarification questions.
  $async.Future<DraftStrategyResponse> draftStrategy(
          $pb.ClientContext? ctx, DraftStrategyRequest request) =>
      _client.invoke<DraftStrategyResponse>(ctx, 'AssistantService',
          'DraftStrategy', request, DraftStrategyResponse());
  $async.Future<GetAiAgentSettingsResponse> getAiAgentSettings(
          $pb.ClientContext? ctx, GetAiAgentSettingsRequest request) =>
      _client.invoke<GetAiAgentSettingsResponse>(ctx, 'AssistantService',
          'GetAiAgentSettings', request, GetAiAgentSettingsResponse());
  $async.Future<SetAvalAiKeyResponse> setAvalAiKey(
          $pb.ClientContext? ctx, SetAvalAiKeyRequest request) =>
      _client.invoke<SetAvalAiKeyResponse>(ctx, 'AssistantService',
          'SetAvalAiKey', request, SetAvalAiKeyResponse());
  $async.Future<ListAvalAiModelsResponse> listAvalAiModels(
          $pb.ClientContext? ctx, ListAvalAiModelsRequest request) =>
      _client.invoke<ListAvalAiModelsResponse>(ctx, 'AssistantService',
          'ListAvalAiModels', request, ListAvalAiModelsResponse());
  $async.Future<UpdateAiAgentSettingsResponse> updateAiAgentSettings(
          $pb.ClientContext? ctx, UpdateAiAgentSettingsRequest request) =>
      _client.invoke<UpdateAiAgentSettingsResponse>(ctx, 'AssistantService',
          'UpdateAiAgentSettings', request, UpdateAiAgentSettingsResponse());
  $async.Future<SaveAiConnectionResponse> saveAiConnection(
          $pb.ClientContext? ctx, SaveAiConnectionRequest request) =>
      _client.invoke<SaveAiConnectionResponse>(ctx, 'AssistantService',
          'SaveAiConnection', request, SaveAiConnectionResponse());
  $async.Future<DeleteAiConnectionResponse> deleteAiConnection(
          $pb.ClientContext? ctx, DeleteAiConnectionRequest request) =>
      _client.invoke<DeleteAiConnectionResponse>(ctx, 'AssistantService',
          'DeleteAiConnection', request, DeleteAiConnectionResponse());
  $async.Future<ListAiConnectionModelsResponse> listAiConnectionModels(
          $pb.ClientContext? ctx, ListAiConnectionModelsRequest request) =>
      _client.invoke<ListAiConnectionModelsResponse>(ctx, 'AssistantService',
          'ListAiConnectionModels', request, ListAiConnectionModelsResponse());
  $async.Future<SetAiAgentDefaultResponse> setAiAgentDefault(
          $pb.ClientContext? ctx, SetAiAgentDefaultRequest request) =>
      _client.invoke<SetAiAgentDefaultResponse>(ctx, 'AssistantService',
          'SetAiAgentDefault', request, SetAiAgentDefaultResponse());

  /// Both methods use one engine-owned evidence snapshot for all selected models.
  $async.Future<AnalyzeReportsResponse> analyzeReports(
          $pb.ClientContext? ctx, AnalyzeReportsRequest request) =>
      _client.invoke<AnalyzeReportsResponse>(ctx, 'AssistantService',
          'AnalyzeReports', request, AnalyzeReportsResponse());
  $async.Future<AnalyzeOpportunityResponse> analyzeOpportunity(
          $pb.ClientContext? ctx, AnalyzeOpportunityRequest request) =>
      _client.invoke<AnalyzeOpportunityResponse>(ctx, 'AssistantService',
          'AnalyzeOpportunity', request, AnalyzeOpportunityResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
