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

import 'package:protobuf/protobuf.dart' as $pb;

import 'assistant.pb.dart' as $2;
import 'assistant.pbjson.dart';

export 'assistant.pb.dart';

abstract class AssistantServiceBase extends $pb.GeneratedService {
  $async.Future<$2.ExplainOpportunityResponse> explainOpportunity(
      $pb.ServerContext ctx, $2.ExplainOpportunityRequest request);
  $async.Future<$2.ReviewReportsResponse> reviewReports(
      $pb.ServerContext ctx, $2.ReviewReportsRequest request);
  $async.Future<$2.DraftStrategyResponse> draftStrategy(
      $pb.ServerContext ctx, $2.DraftStrategyRequest request);
  $async.Future<$2.GetAiAgentSettingsResponse> getAiAgentSettings(
      $pb.ServerContext ctx, $2.GetAiAgentSettingsRequest request);
  $async.Future<$2.SetAvalAiKeyResponse> setAvalAiKey(
      $pb.ServerContext ctx, $2.SetAvalAiKeyRequest request);
  $async.Future<$2.ListAvalAiModelsResponse> listAvalAiModels(
      $pb.ServerContext ctx, $2.ListAvalAiModelsRequest request);
  $async.Future<$2.UpdateAiAgentSettingsResponse> updateAiAgentSettings(
      $pb.ServerContext ctx, $2.UpdateAiAgentSettingsRequest request);
  $async.Future<$2.SaveAiConnectionResponse> saveAiConnection(
      $pb.ServerContext ctx, $2.SaveAiConnectionRequest request);
  $async.Future<$2.DeleteAiConnectionResponse> deleteAiConnection(
      $pb.ServerContext ctx, $2.DeleteAiConnectionRequest request);
  $async.Future<$2.ListAiConnectionModelsResponse> listAiConnectionModels(
      $pb.ServerContext ctx, $2.ListAiConnectionModelsRequest request);
  $async.Future<$2.SetAiAgentDefaultResponse> setAiAgentDefault(
      $pb.ServerContext ctx, $2.SetAiAgentDefaultRequest request);
  $async.Future<$2.AnalyzeReportsResponse> analyzeReports(
      $pb.ServerContext ctx, $2.AnalyzeReportsRequest request);
  $async.Future<$2.AnalyzeOpportunityResponse> analyzeOpportunity(
      $pb.ServerContext ctx, $2.AnalyzeOpportunityRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'ExplainOpportunity':
        return $2.ExplainOpportunityRequest();
      case 'ReviewReports':
        return $2.ReviewReportsRequest();
      case 'DraftStrategy':
        return $2.DraftStrategyRequest();
      case 'GetAiAgentSettings':
        return $2.GetAiAgentSettingsRequest();
      case 'SetAvalAiKey':
        return $2.SetAvalAiKeyRequest();
      case 'ListAvalAiModels':
        return $2.ListAvalAiModelsRequest();
      case 'UpdateAiAgentSettings':
        return $2.UpdateAiAgentSettingsRequest();
      case 'SaveAiConnection':
        return $2.SaveAiConnectionRequest();
      case 'DeleteAiConnection':
        return $2.DeleteAiConnectionRequest();
      case 'ListAiConnectionModels':
        return $2.ListAiConnectionModelsRequest();
      case 'SetAiAgentDefault':
        return $2.SetAiAgentDefaultRequest();
      case 'AnalyzeReports':
        return $2.AnalyzeReportsRequest();
      case 'AnalyzeOpportunity':
        return $2.AnalyzeOpportunityRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'ExplainOpportunity':
        return explainOpportunity(ctx, request as $2.ExplainOpportunityRequest);
      case 'ReviewReports':
        return reviewReports(ctx, request as $2.ReviewReportsRequest);
      case 'DraftStrategy':
        return draftStrategy(ctx, request as $2.DraftStrategyRequest);
      case 'GetAiAgentSettings':
        return getAiAgentSettings(ctx, request as $2.GetAiAgentSettingsRequest);
      case 'SetAvalAiKey':
        return setAvalAiKey(ctx, request as $2.SetAvalAiKeyRequest);
      case 'ListAvalAiModels':
        return listAvalAiModels(ctx, request as $2.ListAvalAiModelsRequest);
      case 'UpdateAiAgentSettings':
        return updateAiAgentSettings(
            ctx, request as $2.UpdateAiAgentSettingsRequest);
      case 'SaveAiConnection':
        return saveAiConnection(ctx, request as $2.SaveAiConnectionRequest);
      case 'DeleteAiConnection':
        return deleteAiConnection(ctx, request as $2.DeleteAiConnectionRequest);
      case 'ListAiConnectionModels':
        return listAiConnectionModels(
            ctx, request as $2.ListAiConnectionModelsRequest);
      case 'SetAiAgentDefault':
        return setAiAgentDefault(ctx, request as $2.SetAiAgentDefaultRequest);
      case 'AnalyzeReports':
        return analyzeReports(ctx, request as $2.AnalyzeReportsRequest);
      case 'AnalyzeOpportunity':
        return analyzeOpportunity(ctx, request as $2.AnalyzeOpportunityRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => AssistantServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => AssistantServiceBase$messageJson;
}
