//
//  Generated code. Do not modify.
//  source: lab/v1/assistant.proto
//

import "package:connectrpc/connect.dart" as connect;
import "assistant.pb.dart" as labv1assistant;

abstract final class AssistantService {
  /// Fully-qualified name of the AssistantService service.
  static const name = 'lab.v1.AssistantService';

  /// Explain a saved engine observation. This can spend assistant budget.
  static const explainOpportunity = connect.Spec(
    '/$name/ExplainOpportunity',
    connect.StreamType.unary,
    labv1assistant.ExplainOpportunityRequest.new,
    labv1assistant.ExplainOpportunityResponse.new,
  );

  /// Review the out-of-sample evidence of one report or compare up to six reports.
  static const reviewReports = connect.Spec(
    '/$name/ReviewReports',
    connect.StreamType.unary,
    labv1assistant.ReviewReportsRequest.new,
    labv1assistant.ReviewReportsResponse.new,
  );

  /// Convert user text to an editable, validated draft or clarification questions.
  static const draftStrategy = connect.Spec(
    '/$name/DraftStrategy',
    connect.StreamType.unary,
    labv1assistant.DraftStrategyRequest.new,
    labv1assistant.DraftStrategyResponse.new,
  );

  static const getAiAgentSettings = connect.Spec(
    '/$name/GetAiAgentSettings',
    connect.StreamType.unary,
    labv1assistant.GetAiAgentSettingsRequest.new,
    labv1assistant.GetAiAgentSettingsResponse.new,
  );

  static const setAvalAiKey = connect.Spec(
    '/$name/SetAvalAiKey',
    connect.StreamType.unary,
    labv1assistant.SetAvalAiKeyRequest.new,
    labv1assistant.SetAvalAiKeyResponse.new,
  );

  static const listAvalAiModels = connect.Spec(
    '/$name/ListAvalAiModels',
    connect.StreamType.unary,
    labv1assistant.ListAvalAiModelsRequest.new,
    labv1assistant.ListAvalAiModelsResponse.new,
  );

  static const updateAiAgentSettings = connect.Spec(
    '/$name/UpdateAiAgentSettings',
    connect.StreamType.unary,
    labv1assistant.UpdateAiAgentSettingsRequest.new,
    labv1assistant.UpdateAiAgentSettingsResponse.new,
  );

  static const saveAiConnection = connect.Spec(
    '/$name/SaveAiConnection',
    connect.StreamType.unary,
    labv1assistant.SaveAiConnectionRequest.new,
    labv1assistant.SaveAiConnectionResponse.new,
  );

  static const deleteAiConnection = connect.Spec(
    '/$name/DeleteAiConnection',
    connect.StreamType.unary,
    labv1assistant.DeleteAiConnectionRequest.new,
    labv1assistant.DeleteAiConnectionResponse.new,
  );

  static const listAiConnectionModels = connect.Spec(
    '/$name/ListAiConnectionModels',
    connect.StreamType.unary,
    labv1assistant.ListAiConnectionModelsRequest.new,
    labv1assistant.ListAiConnectionModelsResponse.new,
  );

  static const setAiAgentDefault = connect.Spec(
    '/$name/SetAiAgentDefault',
    connect.StreamType.unary,
    labv1assistant.SetAiAgentDefaultRequest.new,
    labv1assistant.SetAiAgentDefaultResponse.new,
  );

  /// Both methods use one engine-owned evidence snapshot for all selected models.
  static const analyzeReports = connect.Spec(
    '/$name/AnalyzeReports',
    connect.StreamType.unary,
    labv1assistant.AnalyzeReportsRequest.new,
    labv1assistant.AnalyzeReportsResponse.new,
  );

  static const analyzeOpportunity = connect.Spec(
    '/$name/AnalyzeOpportunity',
    connect.StreamType.unary,
    labv1assistant.AnalyzeOpportunityRequest.new,
    labv1assistant.AnalyzeOpportunityResponse.new,
  );
}
