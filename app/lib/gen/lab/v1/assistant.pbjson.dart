// This is a generated file - do not edit.
//
// Generated from lab/v1/assistant.proto.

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

import 'common.pbjson.dart' as $1;
import 'report.pbjson.dart' as $0;

@$core.Deprecated('Use draftQuestionDescriptor instead')
const DraftQuestion$json = {
  '1': 'DraftQuestion',
  '2': [
    {'1': 'DRAFT_QUESTION_UNSPECIFIED', '2': 0},
    {'1': 'DRAFT_QUESTION_ENTRY', '2': 1},
    {'1': 'DRAFT_QUESTION_EXIT', '2': 2},
    {'1': 'DRAFT_QUESTION_EXPOSURE', '2': 3},
    {'1': 'DRAFT_QUESTION_TIMEFRAME', '2': 4},
    {'1': 'DRAFT_QUESTION_UNSUPPORTED', '2': 5},
    {'1': 'DRAFT_QUESTION_PARAMETERS', '2': 6},
  ],
};

/// Descriptor for `DraftQuestion`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List draftQuestionDescriptor = $convert.base64Decode(
    'Cg1EcmFmdFF1ZXN0aW9uEh4KGkRSQUZUX1FVRVNUSU9OX1VOU1BFQ0lGSUVEEAASGAoURFJBRl'
    'RfUVVFU1RJT05fRU5UUlkQARIXChNEUkFGVF9RVUVTVElPTl9FWElUEAISGwoXRFJBRlRfUVVF'
    'U1RJT05fRVhQT1NVUkUQAxIcChhEUkFGVF9RVUVTVElPTl9USU1FRlJBTUUQBBIeChpEUkFGVF'
    '9RVUVTVElPTl9VTlNVUFBPUlRFRBAFEh0KGURSQUZUX1FVRVNUSU9OX1BBUkFNRVRFUlMQBg==');

@$core.Deprecated('Use researchFocusDescriptor instead')
const ResearchFocus$json = {
  '1': 'ResearchFocus',
  '2': [
    {'1': 'RESEARCH_FOCUS_UNSPECIFIED', '2': 0},
    {'1': 'RESEARCH_FOCUS_ASSUMPTIONS', '2': 1},
    {'1': 'RESEARCH_FOCUS_RETURN', '2': 2},
    {'1': 'RESEARCH_FOCUS_DRAWDOWN', '2': 3},
    {'1': 'RESEARCH_FOCUS_SAMPLE', '2': 4},
  ],
};

/// Descriptor for `ResearchFocus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List researchFocusDescriptor = $convert.base64Decode(
    'Cg1SZXNlYXJjaEZvY3VzEh4KGlJFU0VBUkNIX0ZPQ1VTX1VOU1BFQ0lGSUVEEAASHgoaUkVTRU'
    'FSQ0hfRk9DVVNfQVNTVU1QVElPTlMQARIZChVSRVNFQVJDSF9GT0NVU19SRVRVUk4QAhIbChdS'
    'RVNFQVJDSF9GT0NVU19EUkFXRE9XThADEhkKFVJFU0VBUkNIX0ZPQ1VTX1NBTVBMRRAE');

@$core.Deprecated('Use explanationFocusDescriptor instead')
const ExplanationFocus$json = {
  '1': 'ExplanationFocus',
  '2': [
    {'1': 'EXPLANATION_FOCUS_UNSPECIFIED', '2': 0},
    {'1': 'EXPLANATION_FOCUS_RULE', '2': 1},
    {'1': 'EXPLANATION_FOCUS_SNAPSHOT', '2': 2},
    {'1': 'EXPLANATION_FOCUS_REPORT', '2': 3},
  ],
};

/// Descriptor for `ExplanationFocus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List explanationFocusDescriptor = $convert.base64Decode(
    'ChBFeHBsYW5hdGlvbkZvY3VzEiEKHUVYUExBTkFUSU9OX0ZPQ1VTX1VOU1BFQ0lGSUVEEAASGg'
    'oWRVhQTEFOQVRJT05fRk9DVVNfUlVMRRABEh4KGkVYUExBTkFUSU9OX0ZPQ1VTX1NOQVBTSE9U'
    'EAISHAoYRVhQTEFOQVRJT05fRk9DVVNfUkVQT1JUEAM=');

@$core.Deprecated('Use aiProtocolDescriptor instead')
const AiProtocol$json = {
  '1': 'AiProtocol',
  '2': [
    {'1': 'AI_PROTOCOL_UNSPECIFIED', '2': 0},
    {'1': 'AI_PROTOCOL_CHAT_COMPLETIONS', '2': 1},
    {'1': 'AI_PROTOCOL_CLAUDE', '2': 2},
    {'1': 'AI_PROTOCOL_GEMINI', '2': 3},
  ],
};

/// Descriptor for `AiProtocol`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List aiProtocolDescriptor = $convert.base64Decode(
    'CgpBaVByb3RvY29sEhsKF0FJX1BST1RPQ09MX1VOU1BFQ0lGSUVEEAASIAocQUlfUFJPVE9DT0'
    'xfQ0hBVF9DT01QTEVUSU9OUxABEhYKEkFJX1BST1RPQ09MX0NMQVVERRACEhYKEkFJX1BST1RP'
    'Q09MX0dFTUlOSRAD');

@$core.Deprecated('Use analysisStatusDescriptor instead')
const AnalysisStatus$json = {
  '1': 'AnalysisStatus',
  '2': [
    {'1': 'ANALYSIS_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'ANALYSIS_STATUS_SUCCEEDED', '2': 1},
    {'1': 'ANALYSIS_STATUS_OUTPUT_LIMIT', '2': 2},
    {'1': 'ANALYSIS_STATUS_QUOTA', '2': 3},
    {'1': 'ANALYSIS_STATUS_IN_PROGRESS', '2': 4},
    {'1': 'ANALYSIS_STATUS_UNAVAILABLE', '2': 5},
  ],
};

/// Descriptor for `AnalysisStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List analysisStatusDescriptor = $convert.base64Decode(
    'Cg5BbmFseXNpc1N0YXR1cxIfChtBTkFMWVNJU19TVEFUVVNfVU5TUEVDSUZJRUQQABIdChlBTk'
    'FMWVNJU19TVEFUVVNfU1VDQ0VFREVEEAESIAocQU5BTFlTSVNfU1RBVFVTX09VVFBVVF9MSU1J'
    'VBACEhkKFUFOQUxZU0lTX1NUQVRVU19RVU9UQRADEh8KG0FOQUxZU0lTX1NUQVRVU19JTl9QUk'
    '9HUkVTUxAEEh8KG0FOQUxZU0lTX1NUQVRVU19VTkFWQUlMQUJMRRAF');

@$core.Deprecated('Use draftStrategyRequestDescriptor instead')
const DraftStrategyRequest$json = {
  '1': 'DraftStrategyRequest',
  '2': [
    {'1': 'description', '3': 1, '4': 1, '5': 9, '10': 'description'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'selected_model',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'selectedModel'
    },
  ],
};

/// Descriptor for `DraftStrategyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List draftStrategyRequestDescriptor = $convert.base64Decode(
    'ChREcmFmdFN0cmF0ZWd5UmVxdWVzdBIgCgtkZXNjcmlwdGlvbhgBIAEoCVILZGVzY3JpcHRpb2'
    '4SGQoIbW9kZWxfaWQYAiABKAlSB21vZGVsSWQSOQoOc2VsZWN0ZWRfbW9kZWwYAyABKAsyEi5s'
    'YWIudjEuQWlNb2RlbFJlZlINc2VsZWN0ZWRNb2RlbA==');

@$core.Deprecated('Use draftStrategyResponseDescriptor instead')
const DraftStrategyResponse$json = {
  '1': 'DraftStrategyResponse',
  '2': [
    {'1': 'definition_json', '3': 1, '4': 1, '5': 9, '10': 'definitionJson'},
    {'1': 'lookback_bars', '3': 2, '4': 1, '5': 5, '10': 'lookbackBars'},
    {
      '1': 'questions',
      '3': 3,
      '4': 3,
      '5': 14,
      '6': '.lab.v1.DraftQuestion',
      '10': 'questions'
    },
    {'1': 'model', '3': 4, '4': 1, '5': 9, '10': 'model'},
    {'1': 'input_tokens', '3': 5, '4': 1, '5': 5, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 6, '4': 1, '5': 5, '10': 'outputTokens'},
    {'1': 'usage_unknown', '3': 7, '4': 1, '5': 8, '10': 'usageUnknown'},
  ],
};

/// Descriptor for `DraftStrategyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List draftStrategyResponseDescriptor = $convert.base64Decode(
    'ChVEcmFmdFN0cmF0ZWd5UmVzcG9uc2USJwoPZGVmaW5pdGlvbl9qc29uGAEgASgJUg5kZWZpbm'
    'l0aW9uSnNvbhIjCg1sb29rYmFja19iYXJzGAIgASgFUgxsb29rYmFja0JhcnMSMwoJcXVlc3Rp'
    'b25zGAMgAygOMhUubGFiLnYxLkRyYWZ0UXVlc3Rpb25SCXF1ZXN0aW9ucxIUCgVtb2RlbBgEIA'
    'EoCVIFbW9kZWwSIQoMaW5wdXRfdG9rZW5zGAUgASgFUgtpbnB1dFRva2VucxIjCg1vdXRwdXRf'
    'dG9rZW5zGAYgASgFUgxvdXRwdXRUb2tlbnMSIwoNdXNhZ2VfdW5rbm93bhgHIAEoCFIMdXNhZ2'
    'VVbmtub3du');

@$core.Deprecated('Use reviewReportsRequestDescriptor instead')
const ReviewReportsRequest$json = {
  '1': 'ReviewReportsRequest',
  '2': [
    {'1': 'report_ids', '3': 1, '4': 3, '5': 9, '10': 'reportIds'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'selected_model',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'selectedModel'
    },
  ],
};

/// Descriptor for `ReviewReportsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reviewReportsRequestDescriptor = $convert.base64Decode(
    'ChRSZXZpZXdSZXBvcnRzUmVxdWVzdBIdCgpyZXBvcnRfaWRzGAEgAygJUglyZXBvcnRJZHMSGQ'
    'oIbW9kZWxfaWQYAiABKAlSB21vZGVsSWQSOQoOc2VsZWN0ZWRfbW9kZWwYAyABKAsyEi5sYWIu'
    'djEuQWlNb2RlbFJlZlINc2VsZWN0ZWRNb2RlbA==');

@$core.Deprecated('Use researchReferenceDescriptor instead')
const ResearchReference$json = {
  '1': 'ResearchReference',
  '2': [
    {'1': 'report_id', '3': 1, '4': 1, '5': 9, '10': 'reportId'},
    {'1': 'title', '3': 2, '4': 1, '5': 9, '10': 'title'},
    {
      '1': 'oos_window',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Window',
      '10': 'oosWindow'
    },
    {
      '1': 'metric',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Metric',
      '10': 'metric'
    },
  ],
};

/// Descriptor for `ResearchReference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List researchReferenceDescriptor = $convert.base64Decode(
    'ChFSZXNlYXJjaFJlZmVyZW5jZRIbCglyZXBvcnRfaWQYASABKAlSCHJlcG9ydElkEhQKBXRpdG'
    'xlGAIgASgJUgV0aXRsZRItCgpvb3Nfd2luZG93GAMgASgLMg4ubGFiLnYxLldpbmRvd1IJb29z'
    'V2luZG93EiYKBm1ldHJpYxgEIAEoCzIOLmxhYi52MS5NZXRyaWNSBm1ldHJpYw==');

@$core.Deprecated('Use reviewReportsResponseDescriptor instead')
const ReviewReportsResponse$json = {
  '1': 'ReviewReportsResponse',
  '2': [
    {
      '1': 'focus',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.ResearchFocus',
      '10': 'focus'
    },
    {
      '1': 'references',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.ResearchReference',
      '10': 'references'
    },
    {
      '1': 'blocking_assumptions',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Assumption',
      '10': 'blockingAssumptions'
    },
    {
      '1': 'minimum_closed_trades',
      '3': 4,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'minimumClosedTrades',
      '17': true
    },
    {'1': 'model', '3': 5, '4': 1, '5': 9, '10': 'model'},
    {'1': 'input_tokens', '3': 6, '4': 1, '5': 5, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 7, '4': 1, '5': 5, '10': 'outputTokens'},
    {'1': 'cached', '3': 8, '4': 1, '5': 8, '10': 'cached'},
  ],
  '8': [
    {'1': '_minimum_closed_trades'},
  ],
};

/// Descriptor for `ReviewReportsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reviewReportsResponseDescriptor = $convert.base64Decode(
    'ChVSZXZpZXdSZXBvcnRzUmVzcG9uc2USKwoFZm9jdXMYASABKA4yFS5sYWIudjEuUmVzZWFyY2'
    'hGb2N1c1IFZm9jdXMSOQoKcmVmZXJlbmNlcxgCIAMoCzIZLmxhYi52MS5SZXNlYXJjaFJlZmVy'
    'ZW5jZVIKcmVmZXJlbmNlcxJFChRibG9ja2luZ19hc3N1bXB0aW9ucxgDIAMoCzISLmxhYi52MS'
    '5Bc3N1bXB0aW9uUhNibG9ja2luZ0Fzc3VtcHRpb25zEjcKFW1pbmltdW1fY2xvc2VkX3RyYWRl'
    'cxgEIAEoBUgAUhNtaW5pbXVtQ2xvc2VkVHJhZGVziAEBEhQKBW1vZGVsGAUgASgJUgVtb2RlbB'
    'IhCgxpbnB1dF90b2tlbnMYBiABKAVSC2lucHV0VG9rZW5zEiMKDW91dHB1dF90b2tlbnMYByAB'
    'KAVSDG91dHB1dFRva2VucxIWCgZjYWNoZWQYCCABKAhSBmNhY2hlZEIYChZfbWluaW11bV9jbG'
    '9zZWRfdHJhZGVz');

@$core.Deprecated('Use explainOpportunityRequestDescriptor instead')
const ExplainOpportunityRequest$json = {
  '1': 'ExplainOpportunityRequest',
  '2': [
    {'1': 'opportunity_id', '3': 1, '4': 1, '5': 3, '10': 'opportunityId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'selected_model',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'selectedModel'
    },
  ],
};

/// Descriptor for `ExplainOpportunityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List explainOpportunityRequestDescriptor = $convert.base64Decode(
    'ChlFeHBsYWluT3Bwb3J0dW5pdHlSZXF1ZXN0EiUKDm9wcG9ydHVuaXR5X2lkGAEgASgDUg1vcH'
    'BvcnR1bml0eUlkEhkKCG1vZGVsX2lkGAIgASgJUgdtb2RlbElkEjkKDnNlbGVjdGVkX21vZGVs'
    'GAMgASgLMhIubGFiLnYxLkFpTW9kZWxSZWZSDXNlbGVjdGVkTW9kZWw=');

@$core.Deprecated('Use explainOpportunityResponseDescriptor instead')
const ExplainOpportunityResponse$json = {
  '1': 'ExplainOpportunityResponse',
  '2': [
    {
      '1': 'focus',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.ExplanationFocus',
      '10': 'focus'
    },
    {'1': 'rule_version_id', '3': 2, '4': 1, '5': 3, '10': 'ruleVersionId'},
    {'1': 'report_id', '3': 3, '4': 1, '5': 9, '10': 'reportId'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'reference_close',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'referenceClose'
    },
    {
      '1': 'candle_closed_at_unix_ms',
      '3': 6,
      '4': 1,
      '5': 3,
      '10': 'candleClosedAtUnixMs'
    },
    {
      '1': 'expires_at_unix_ms',
      '3': 7,
      '4': 1,
      '5': 3,
      '10': 'expiresAtUnixMs'
    },
    {'1': 'model', '3': 8, '4': 1, '5': 9, '10': 'model'},
    {'1': 'input_tokens', '3': 9, '4': 1, '5': 5, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 10, '4': 1, '5': 5, '10': 'outputTokens'},
    {'1': 'cached', '3': 11, '4': 1, '5': 8, '10': 'cached'},
    {
      '1': 'paper_stop',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'paperStop'
    },
    {
      '1': 'paper_take_profit',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'paperTakeProfit'
    },
  ],
};

/// Descriptor for `ExplainOpportunityResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List explainOpportunityResponseDescriptor = $convert.base64Decode(
    'ChpFeHBsYWluT3Bwb3J0dW5pdHlSZXNwb25zZRIuCgVmb2N1cxgBIAEoDjIYLmxhYi52MS5FeH'
    'BsYW5hdGlvbkZvY3VzUgVmb2N1cxImCg9ydWxlX3ZlcnNpb25faWQYAiABKANSDXJ1bGVWZXJz'
    'aW9uSWQSGwoJcmVwb3J0X2lkGAMgASgJUghyZXBvcnRJZBIWCgZyZWFzb24YBCABKAlSBnJlYX'
    'NvbhI2Cg9yZWZlcmVuY2VfY2xvc2UYBSABKAsyDS5sYWIudjEuTW9uZXlSDnJlZmVyZW5jZUNs'
    'b3NlEjYKGGNhbmRsZV9jbG9zZWRfYXRfdW5peF9tcxgGIAEoA1IUY2FuZGxlQ2xvc2VkQXRVbm'
    'l4TXMSKwoSZXhwaXJlc19hdF91bml4X21zGAcgASgDUg9leHBpcmVzQXRVbml4TXMSFAoFbW9k'
    'ZWwYCCABKAlSBW1vZGVsEiEKDGlucHV0X3Rva2VucxgJIAEoBVILaW5wdXRUb2tlbnMSIwoNb3'
    'V0cHV0X3Rva2VucxgKIAEoBVIMb3V0cHV0VG9rZW5zEhYKBmNhY2hlZBgLIAEoCFIGY2FjaGVk'
    'EiwKCnBhcGVyX3N0b3AYDCABKAsyDS5sYWIudjEuTW9uZXlSCXBhcGVyU3RvcBI5ChFwYXBlcl'
    '90YWtlX3Byb2ZpdBgNIAEoCzINLmxhYi52MS5Nb25leVIPcGFwZXJUYWtlUHJvZml0');

@$core.Deprecated('Use getAiAgentSettingsRequestDescriptor instead')
const GetAiAgentSettingsRequest$json = {
  '1': 'GetAiAgentSettingsRequest',
};

/// Descriptor for `GetAiAgentSettingsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAiAgentSettingsRequestDescriptor =
    $convert.base64Decode('ChlHZXRBaUFnZW50U2V0dGluZ3NSZXF1ZXN0');

@$core.Deprecated('Use getAiAgentSettingsResponseDescriptor instead')
const GetAiAgentSettingsResponse$json = {
  '1': 'GetAiAgentSettingsResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `GetAiAgentSettingsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAiAgentSettingsResponseDescriptor =
    $convert.base64Decode(
        'ChpHZXRBaUFnZW50U2V0dGluZ3NSZXNwb25zZRIzCghzZXR0aW5ncxgBIAEoCzIXLmxhYi52MS'
        '5BaUFnZW50U2V0dGluZ3NSCHNldHRpbmdz');

@$core.Deprecated('Use aiAgentSettingsDescriptor instead')
const AiAgentSettings$json = {
  '1': 'AiAgentSettings',
  '2': [
    {'1': 'key_configured', '3': 1, '4': 1, '5': 8, '10': 'keyConfigured'},
    {'1': 'encryption_ready', '3': 2, '4': 1, '5': 8, '10': 'encryptionReady'},
    {'1': 'enabled', '3': 3, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'default_model', '3': 4, '4': 1, '5': 9, '10': 'defaultModel'},
    {'1': 'allowed_models', '3': 5, '4': 3, '5': 9, '10': 'allowedModels'},
    {'1': 'daily_requests', '3': 6, '4': 1, '5': 5, '10': 'dailyRequests'},
    {
      '1': 'connections',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.AiConnection',
      '10': 'connections'
    },
    {
      '1': 'default_selection',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'defaultSelection'
    },
    {'1': 'legacy_available', '3': 9, '4': 1, '5': 8, '10': 'legacyAvailable'},
  ],
};

/// Descriptor for `AiAgentSettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List aiAgentSettingsDescriptor = $convert.base64Decode(
    'Cg9BaUFnZW50U2V0dGluZ3MSJQoOa2V5X2NvbmZpZ3VyZWQYASABKAhSDWtleUNvbmZpZ3VyZW'
    'QSKQoQZW5jcnlwdGlvbl9yZWFkeRgCIAEoCFIPZW5jcnlwdGlvblJlYWR5EhgKB2VuYWJsZWQY'
    'AyABKAhSB2VuYWJsZWQSIwoNZGVmYXVsdF9tb2RlbBgEIAEoCVIMZGVmYXVsdE1vZGVsEiUKDm'
    'FsbG93ZWRfbW9kZWxzGAUgAygJUg1hbGxvd2VkTW9kZWxzEiUKDmRhaWx5X3JlcXVlc3RzGAYg'
    'ASgFUg1kYWlseVJlcXVlc3RzEjYKC2Nvbm5lY3Rpb25zGAcgAygLMhQubGFiLnYxLkFpQ29ubm'
    'VjdGlvblILY29ubmVjdGlvbnMSPwoRZGVmYXVsdF9zZWxlY3Rpb24YCCABKAsyEi5sYWIudjEu'
    'QWlNb2RlbFJlZlIQZGVmYXVsdFNlbGVjdGlvbhIpChBsZWdhY3lfYXZhaWxhYmxlGAkgASgIUg'
    '9sZWdhY3lBdmFpbGFibGU=');

@$core.Deprecated('Use aiModelRefDescriptor instead')
const AiModelRef$json = {
  '1': 'AiModelRef',
  '2': [
    {'1': 'connection_id', '3': 1, '4': 1, '5': 9, '10': 'connectionId'},
    {'1': 'model_id', '3': 2, '4': 1, '5': 9, '10': 'modelId'},
  ],
};

/// Descriptor for `AiModelRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List aiModelRefDescriptor = $convert.base64Decode(
    'CgpBaU1vZGVsUmVmEiMKDWNvbm5lY3Rpb25faWQYASABKAlSDGNvbm5lY3Rpb25JZBIZCghtb2'
    'RlbF9pZBgCIAEoCVIHbW9kZWxJZA==');

@$core.Deprecated('Use aiConnectionModelDescriptor instead')
const AiConnectionModel$json = {
  '1': 'AiConnectionModel',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'json_mode', '3': 2, '4': 1, '5': 8, '10': 'jsonMode'},
    {
      '1': 'legacy_token_limit',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'legacyTokenLimit'
    },
  ],
};

/// Descriptor for `AiConnectionModel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List aiConnectionModelDescriptor = $convert.base64Decode(
    'ChFBaUNvbm5lY3Rpb25Nb2RlbBIOCgJpZBgBIAEoCVICaWQSGwoJanNvbl9tb2RlGAIgASgIUg'
    'hqc29uTW9kZRIsChJsZWdhY3lfdG9rZW5fbGltaXQYAyABKAhSEGxlZ2FjeVRva2VuTGltaXQ=');

@$core.Deprecated('Use aiConnectionDescriptor instead')
const AiConnection$json = {
  '1': 'AiConnection',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'protocol',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.AiProtocol',
      '10': 'protocol'
    },
    {'1': 'base_url', '3': 4, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'enabled', '3': 5, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'daily_requests', '3': 6, '4': 1, '5': 5, '10': 'dailyRequests'},
    {
      '1': 'models',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.AiConnectionModel',
      '10': 'models'
    },
    {'1': 'key_configured', '3': 8, '4': 1, '5': 8, '10': 'keyConfigured'},
    {
      '1': 'catalog_available',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'catalogAvailable'
    },
  ],
};

/// Descriptor for `AiConnection`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List aiConnectionDescriptor = $convert.base64Decode(
    'CgxBaUNvbm5lY3Rpb24SDgoCaWQYASABKAlSAmlkEhIKBG5hbWUYAiABKAlSBG5hbWUSLgoIcH'
    'JvdG9jb2wYAyABKA4yEi5sYWIudjEuQWlQcm90b2NvbFIIcHJvdG9jb2wSGQoIYmFzZV91cmwY'
    'BCABKAlSB2Jhc2VVcmwSGAoHZW5hYmxlZBgFIAEoCFIHZW5hYmxlZBIlCg5kYWlseV9yZXF1ZX'
    'N0cxgGIAEoBVINZGFpbHlSZXF1ZXN0cxIxCgZtb2RlbHMYByADKAsyGS5sYWIudjEuQWlDb25u'
    'ZWN0aW9uTW9kZWxSBm1vZGVscxIlCg5rZXlfY29uZmlndXJlZBgIIAEoCFINa2V5Q29uZmlndX'
    'JlZBIrChFjYXRhbG9nX2F2YWlsYWJsZRgJIAEoCFIQY2F0YWxvZ0F2YWlsYWJsZQ==');

@$core.Deprecated('Use saveAiConnectionRequestDescriptor instead')
const SaveAiConnectionRequest$json = {
  '1': 'SaveAiConnectionRequest',
  '2': [
    {
      '1': 'connection',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiConnection',
      '10': 'connection'
    },
    {'1': 'api_key', '3': 2, '4': 1, '5': 9, '10': 'apiKey'},
  ],
};

/// Descriptor for `SaveAiConnectionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveAiConnectionRequestDescriptor =
    $convert.base64Decode(
        'ChdTYXZlQWlDb25uZWN0aW9uUmVxdWVzdBI0Cgpjb25uZWN0aW9uGAEgASgLMhQubGFiLnYxLk'
        'FpQ29ubmVjdGlvblIKY29ubmVjdGlvbhIXCgdhcGlfa2V5GAIgASgJUgZhcGlLZXk=');

@$core.Deprecated('Use saveAiConnectionResponseDescriptor instead')
const SaveAiConnectionResponse$json = {
  '1': 'SaveAiConnectionResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `SaveAiConnectionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List saveAiConnectionResponseDescriptor =
    $convert.base64Decode(
        'ChhTYXZlQWlDb25uZWN0aW9uUmVzcG9uc2USMwoIc2V0dGluZ3MYASABKAsyFy5sYWIudjEuQW'
        'lBZ2VudFNldHRpbmdzUghzZXR0aW5ncw==');

@$core.Deprecated('Use deleteAiConnectionRequestDescriptor instead')
const DeleteAiConnectionRequest$json = {
  '1': 'DeleteAiConnectionRequest',
  '2': [
    {'1': 'connection_id', '3': 1, '4': 1, '5': 9, '10': 'connectionId'},
  ],
};

/// Descriptor for `DeleteAiConnectionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAiConnectionRequestDescriptor =
    $convert.base64Decode(
        'ChlEZWxldGVBaUNvbm5lY3Rpb25SZXF1ZXN0EiMKDWNvbm5lY3Rpb25faWQYASABKAlSDGNvbm'
        '5lY3Rpb25JZA==');

@$core.Deprecated('Use deleteAiConnectionResponseDescriptor instead')
const DeleteAiConnectionResponse$json = {
  '1': 'DeleteAiConnectionResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `DeleteAiConnectionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAiConnectionResponseDescriptor =
    $convert.base64Decode(
        'ChpEZWxldGVBaUNvbm5lY3Rpb25SZXNwb25zZRIzCghzZXR0aW5ncxgBIAEoCzIXLmxhYi52MS'
        '5BaUFnZW50U2V0dGluZ3NSCHNldHRpbmdz');

@$core.Deprecated('Use listAiConnectionModelsRequestDescriptor instead')
const ListAiConnectionModelsRequest$json = {
  '1': 'ListAiConnectionModelsRequest',
  '2': [
    {'1': 'connection_id', '3': 1, '4': 1, '5': 9, '10': 'connectionId'},
  ],
};

/// Descriptor for `ListAiConnectionModelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAiConnectionModelsRequestDescriptor =
    $convert.base64Decode(
        'Ch1MaXN0QWlDb25uZWN0aW9uTW9kZWxzUmVxdWVzdBIjCg1jb25uZWN0aW9uX2lkGAEgASgJUg'
        'xjb25uZWN0aW9uSWQ=');

@$core.Deprecated('Use listAiConnectionModelsResponseDescriptor instead')
const ListAiConnectionModelsResponse$json = {
  '1': 'ListAiConnectionModelsResponse',
  '2': [
    {'1': 'model_ids', '3': 1, '4': 3, '5': 9, '10': 'modelIds'},
    {
      '1': 'catalog_available',
      '3': 2,
      '4': 1,
      '5': 8,
      '10': 'catalogAvailable'
    },
  ],
};

/// Descriptor for `ListAiConnectionModelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAiConnectionModelsResponseDescriptor =
    $convert.base64Decode(
        'Ch5MaXN0QWlDb25uZWN0aW9uTW9kZWxzUmVzcG9uc2USGwoJbW9kZWxfaWRzGAEgAygJUghtb2'
        'RlbElkcxIrChFjYXRhbG9nX2F2YWlsYWJsZRgCIAEoCFIQY2F0YWxvZ0F2YWlsYWJsZQ==');

@$core.Deprecated('Use setAiAgentDefaultRequestDescriptor instead')
const SetAiAgentDefaultRequest$json = {
  '1': 'SetAiAgentDefaultRequest',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {
      '1': 'model',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'model'
    },
  ],
};

/// Descriptor for `SetAiAgentDefaultRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setAiAgentDefaultRequestDescriptor =
    $convert.base64Decode(
        'ChhTZXRBaUFnZW50RGVmYXVsdFJlcXVlc3QSGAoHZW5hYmxlZBgBIAEoCFIHZW5hYmxlZBIoCg'
        'Vtb2RlbBgCIAEoCzISLmxhYi52MS5BaU1vZGVsUmVmUgVtb2RlbA==');

@$core.Deprecated('Use setAiAgentDefaultResponseDescriptor instead')
const SetAiAgentDefaultResponse$json = {
  '1': 'SetAiAgentDefaultResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `SetAiAgentDefaultResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setAiAgentDefaultResponseDescriptor =
    $convert.base64Decode(
        'ChlTZXRBaUFnZW50RGVmYXVsdFJlc3BvbnNlEjMKCHNldHRpbmdzGAEgASgLMhcubGFiLnYxLk'
        'FpQWdlbnRTZXR0aW5nc1IIc2V0dGluZ3M=');

@$core.Deprecated('Use setAvalAiKeyRequestDescriptor instead')
const SetAvalAiKeyRequest$json = {
  '1': 'SetAvalAiKeyRequest',
  '2': [
    {'1': 'api_key', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'apiKey'},
    {'1': 'remove', '3': 2, '4': 1, '5': 8, '9': 0, '10': 'remove'},
  ],
  '8': [
    {'1': 'change'},
  ],
};

/// Descriptor for `SetAvalAiKeyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setAvalAiKeyRequestDescriptor = $convert.base64Decode(
    'ChNTZXRBdmFsQWlLZXlSZXF1ZXN0EhkKB2FwaV9rZXkYASABKAlIAFIGYXBpS2V5EhgKBnJlbW'
    '92ZRgCIAEoCEgAUgZyZW1vdmVCCAoGY2hhbmdl');

@$core.Deprecated('Use setAvalAiKeyResponseDescriptor instead')
const SetAvalAiKeyResponse$json = {
  '1': 'SetAvalAiKeyResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `SetAvalAiKeyResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setAvalAiKeyResponseDescriptor = $convert.base64Decode(
    'ChRTZXRBdmFsQWlLZXlSZXNwb25zZRIzCghzZXR0aW5ncxgBIAEoCzIXLmxhYi52MS5BaUFnZW'
    '50U2V0dGluZ3NSCHNldHRpbmdz');

@$core.Deprecated('Use listAvalAiModelsRequestDescriptor instead')
const ListAvalAiModelsRequest$json = {
  '1': 'ListAvalAiModelsRequest',
};

/// Descriptor for `ListAvalAiModelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAvalAiModelsRequestDescriptor =
    $convert.base64Decode('ChdMaXN0QXZhbEFpTW9kZWxzUmVxdWVzdA==');

@$core.Deprecated('Use listAvalAiModelsResponseDescriptor instead')
const ListAvalAiModelsResponse$json = {
  '1': 'ListAvalAiModelsResponse',
  '2': [
    {'1': 'model_ids', '3': 1, '4': 3, '5': 9, '10': 'modelIds'},
  ],
};

/// Descriptor for `ListAvalAiModelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAvalAiModelsResponseDescriptor =
    $convert.base64Decode(
        'ChhMaXN0QXZhbEFpTW9kZWxzUmVzcG9uc2USGwoJbW9kZWxfaWRzGAEgAygJUghtb2RlbElkcw'
        '==');

@$core.Deprecated('Use updateAiAgentSettingsRequestDescriptor instead')
const UpdateAiAgentSettingsRequest$json = {
  '1': 'UpdateAiAgentSettingsRequest',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {'1': 'default_model', '3': 2, '4': 1, '5': 9, '10': 'defaultModel'},
    {'1': 'allowed_models', '3': 3, '4': 3, '5': 9, '10': 'allowedModels'},
    {'1': 'daily_requests', '3': 4, '4': 1, '5': 5, '10': 'dailyRequests'},
  ],
};

/// Descriptor for `UpdateAiAgentSettingsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAiAgentSettingsRequestDescriptor = $convert.base64Decode(
    'ChxVcGRhdGVBaUFnZW50U2V0dGluZ3NSZXF1ZXN0EhgKB2VuYWJsZWQYASABKAhSB2VuYWJsZW'
    'QSIwoNZGVmYXVsdF9tb2RlbBgCIAEoCVIMZGVmYXVsdE1vZGVsEiUKDmFsbG93ZWRfbW9kZWxz'
    'GAMgAygJUg1hbGxvd2VkTW9kZWxzEiUKDmRhaWx5X3JlcXVlc3RzGAQgASgFUg1kYWlseVJlcX'
    'Vlc3Rz');

@$core.Deprecated('Use updateAiAgentSettingsResponseDescriptor instead')
const UpdateAiAgentSettingsResponse$json = {
  '1': 'UpdateAiAgentSettingsResponse',
  '2': [
    {
      '1': 'settings',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiAgentSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `UpdateAiAgentSettingsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAiAgentSettingsResponseDescriptor =
    $convert.base64Decode(
        'Ch1VcGRhdGVBaUFnZW50U2V0dGluZ3NSZXNwb25zZRIzCghzZXR0aW5ncxgBIAEoCzIXLmxhYi'
        '52MS5BaUFnZW50U2V0dGluZ3NSCHNldHRpbmdz');

@$core.Deprecated('Use analysisModelsDescriptor instead')
const AnalysisModels$json = {
  '1': 'AnalysisModels',
  '2': [
    {'1': 'model_ids', '3': 1, '4': 3, '5': 9, '10': 'modelIds'},
    {'1': 'extended_output', '3': 2, '4': 1, '5': 8, '10': 'extendedOutput'},
    {
      '1': 'selected_models',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'selectedModels'
    },
  ],
};

/// Descriptor for `AnalysisModels`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisModelsDescriptor = $convert.base64Decode(
    'Cg5BbmFseXNpc01vZGVscxIbCgltb2RlbF9pZHMYASADKAlSCG1vZGVsSWRzEicKD2V4dGVuZG'
    'VkX291dHB1dBgCIAEoCFIOZXh0ZW5kZWRPdXRwdXQSOwoPc2VsZWN0ZWRfbW9kZWxzGAMgAygL'
    'MhIubGFiLnYxLkFpTW9kZWxSZWZSDnNlbGVjdGVkTW9kZWxz');

@$core.Deprecated('Use analyzeReportsRequestDescriptor instead')
const AnalyzeReportsRequest$json = {
  '1': 'AnalyzeReportsRequest',
  '2': [
    {'1': 'report_ids', '3': 1, '4': 3, '5': 9, '10': 'reportIds'},
    {
      '1': 'models',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AnalysisModels',
      '10': 'models'
    },
  ],
};

/// Descriptor for `AnalyzeReportsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeReportsRequestDescriptor = $convert.base64Decode(
    'ChVBbmFseXplUmVwb3J0c1JlcXVlc3QSHQoKcmVwb3J0X2lkcxgBIAMoCVIJcmVwb3J0SWRzEi'
    '4KBm1vZGVscxgCIAEoCzIWLmxhYi52MS5BbmFseXNpc01vZGVsc1IGbW9kZWxz');

@$core.Deprecated('Use analyzeOpportunityRequestDescriptor instead')
const AnalyzeOpportunityRequest$json = {
  '1': 'AnalyzeOpportunityRequest',
  '2': [
    {'1': 'opportunity_id', '3': 1, '4': 1, '5': 3, '10': 'opportunityId'},
    {
      '1': 'models',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AnalysisModels',
      '10': 'models'
    },
  ],
};

/// Descriptor for `AnalyzeOpportunityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeOpportunityRequestDescriptor = $convert.base64Decode(
    'ChlBbmFseXplT3Bwb3J0dW5pdHlSZXF1ZXN0EiUKDm9wcG9ydHVuaXR5X2lkGAEgASgDUg1vcH'
    'BvcnR1bml0eUlkEi4KBm1vZGVscxgCIAEoCzIWLmxhYi52MS5BbmFseXNpc01vZGVsc1IGbW9k'
    'ZWxz');

@$core.Deprecated('Use reportAnalysisEvidenceDescriptor instead')
const ReportAnalysisEvidence$json = {
  '1': 'ReportAnalysisEvidence',
  '2': [
    {
      '1': 'report',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.ResearchReference',
      '10': 'report'
    },
    {
      '1': 'metrics',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Metric',
      '10': 'metrics'
    },
    {
      '1': 'insufficient_sample',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'insufficientSample'
    },
  ],
};

/// Descriptor for `ReportAnalysisEvidence`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reportAnalysisEvidenceDescriptor = $convert.base64Decode(
    'ChZSZXBvcnRBbmFseXNpc0V2aWRlbmNlEjEKBnJlcG9ydBgBIAEoCzIZLmxhYi52MS5SZXNlYX'
    'JjaFJlZmVyZW5jZVIGcmVwb3J0EigKB21ldHJpY3MYAiADKAsyDi5sYWIudjEuTWV0cmljUgdt'
    'ZXRyaWNzEi8KE2luc3VmZmljaWVudF9zYW1wbGUYAyABKAhSEmluc3VmZmljaWVudFNhbXBsZQ'
    '==');

@$core.Deprecated('Use analyzeReportsResponseDescriptor instead')
const AnalyzeReportsResponse$json = {
  '1': 'AnalyzeReportsResponse',
  '2': [
    {
      '1': 'evidence',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.ReportAnalysisEvidence',
      '10': 'evidence'
    },
    {
      '1': 'blocking_assumptions',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Assumption',
      '10': 'blockingAssumptions'
    },
    {
      '1': 'minimum_closed_trades',
      '3': 3,
      '4': 1,
      '5': 5,
      '9': 0,
      '10': 'minimumClosedTrades',
      '17': true
    },
    {
      '1': 'analyses',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.ModelAnalysis',
      '10': 'analyses'
    },
  ],
  '8': [
    {'1': '_minimum_closed_trades'},
  ],
};

/// Descriptor for `AnalyzeReportsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeReportsResponseDescriptor = $convert.base64Decode(
    'ChZBbmFseXplUmVwb3J0c1Jlc3BvbnNlEjoKCGV2aWRlbmNlGAEgAygLMh4ubGFiLnYxLlJlcG'
    '9ydEFuYWx5c2lzRXZpZGVuY2VSCGV2aWRlbmNlEkUKFGJsb2NraW5nX2Fzc3VtcHRpb25zGAIg'
    'AygLMhIubGFiLnYxLkFzc3VtcHRpb25SE2Jsb2NraW5nQXNzdW1wdGlvbnMSNwoVbWluaW11bV'
    '9jbG9zZWRfdHJhZGVzGAMgASgFSABSE21pbmltdW1DbG9zZWRUcmFkZXOIAQESMQoIYW5hbHlz'
    'ZXMYBCADKAsyFS5sYWIudjEuTW9kZWxBbmFseXNpc1IIYW5hbHlzZXNCGAoWX21pbmltdW1fY2'
    'xvc2VkX3RyYWRlcw==');

@$core.Deprecated('Use analyzeOpportunityResponseDescriptor instead')
const AnalyzeOpportunityResponse$json = {
  '1': 'AnalyzeOpportunityResponse',
  '2': [
    {
      '1': 'evidence',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.ExplainOpportunityResponse',
      '10': 'evidence'
    },
    {'1': 'open', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'open'},
    {'1': 'high', '3': 3, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'high'},
    {'1': 'low', '3': 4, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'low'},
    {'1': 'symbol', '3': 5, '4': 1, '5': 9, '10': 'symbol'},
    {
      '1': 'analyses',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.ModelAnalysis',
      '10': 'analyses'
    },
  ],
};

/// Descriptor for `AnalyzeOpportunityResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analyzeOpportunityResponseDescriptor = $convert.base64Decode(
    'ChpBbmFseXplT3Bwb3J0dW5pdHlSZXNwb25zZRI+CghldmlkZW5jZRgBIAEoCzIiLmxhYi52MS'
    '5FeHBsYWluT3Bwb3J0dW5pdHlSZXNwb25zZVIIZXZpZGVuY2USIQoEb3BlbhgCIAEoCzINLmxh'
    'Yi52MS5Nb25leVIEb3BlbhIhCgRoaWdoGAMgASgLMg0ubGFiLnYxLk1vbmV5UgRoaWdoEh8KA2'
    'xvdxgEIAEoCzINLmxhYi52MS5Nb25leVIDbG93EhYKBnN5bWJvbBgFIAEoCVIGc3ltYm9sEjEK'
    'CGFuYWx5c2VzGAYgAygLMhUubGFiLnYxLk1vZGVsQW5hbHlzaXNSCGFuYWx5c2Vz');

@$core.Deprecated('Use analysisPointDescriptor instead')
const AnalysisPoint$json = {
  '1': 'AnalysisPoint',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
    {'1': 'evidence_refs', '3': 2, '4': 3, '5': 9, '10': 'evidenceRefs'},
  ],
};

/// Descriptor for `AnalysisPoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List analysisPointDescriptor = $convert.base64Decode(
    'Cg1BbmFseXNpc1BvaW50EhIKBHRleHQYASABKAlSBHRleHQSIwoNZXZpZGVuY2VfcmVmcxgCIA'
    'MoCVIMZXZpZGVuY2VSZWZz');

@$core.Deprecated('Use modelAnalysisDescriptor instead')
const ModelAnalysis$json = {
  '1': 'ModelAnalysis',
  '2': [
    {'1': 'model_id', '3': 1, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.lab.v1.AnalysisStatus',
      '10': 'status'
    },
    {
      '1': 'findings',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.AnalysisPoint',
      '10': 'findings'
    },
    {
      '1': 'follow_up',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AnalysisPoint',
      '10': 'followUp'
    },
    {'1': 'input_tokens', '3': 5, '4': 1, '5': 5, '10': 'inputTokens'},
    {'1': 'output_tokens', '3': 6, '4': 1, '5': 5, '10': 'outputTokens'},
    {'1': 'cached', '3': 7, '4': 1, '5': 8, '10': 'cached'},
    {
      '1': 'selection',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.AiModelRef',
      '10': 'selection'
    },
    {'1': 'connection_name', '3': 9, '4': 1, '5': 9, '10': 'connectionName'},
    {'1': 'usage_unknown', '3': 10, '4': 1, '5': 8, '10': 'usageUnknown'},
  ],
};

/// Descriptor for `ModelAnalysis`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelAnalysisDescriptor = $convert.base64Decode(
    'Cg1Nb2RlbEFuYWx5c2lzEhkKCG1vZGVsX2lkGAEgASgJUgdtb2RlbElkEi4KBnN0YXR1cxgCIA'
    'EoDjIWLmxhYi52MS5BbmFseXNpc1N0YXR1c1IGc3RhdHVzEjEKCGZpbmRpbmdzGAMgAygLMhUu'
    'bGFiLnYxLkFuYWx5c2lzUG9pbnRSCGZpbmRpbmdzEjIKCWZvbGxvd191cBgEIAEoCzIVLmxhYi'
    '52MS5BbmFseXNpc1BvaW50Ughmb2xsb3dVcBIhCgxpbnB1dF90b2tlbnMYBSABKAVSC2lucHV0'
    'VG9rZW5zEiMKDW91dHB1dF90b2tlbnMYBiABKAVSDG91dHB1dFRva2VucxIWCgZjYWNoZWQYBy'
    'ABKAhSBmNhY2hlZBIwCglzZWxlY3Rpb24YCCABKAsyEi5sYWIudjEuQWlNb2RlbFJlZlIJc2Vs'
    'ZWN0aW9uEicKD2Nvbm5lY3Rpb25fbmFtZRgJIAEoCVIOY29ubmVjdGlvbk5hbWUSIwoNdXNhZ2'
    'VfdW5rbm93bhgKIAEoCFIMdXNhZ2VVbmtub3du');

const $core.Map<$core.String, $core.dynamic> AssistantServiceBase$json = {
  '1': 'AssistantService',
  '2': [
    {
      '1': 'ExplainOpportunity',
      '2': '.lab.v1.ExplainOpportunityRequest',
      '3': '.lab.v1.ExplainOpportunityResponse'
    },
    {
      '1': 'ReviewReports',
      '2': '.lab.v1.ReviewReportsRequest',
      '3': '.lab.v1.ReviewReportsResponse'
    },
    {
      '1': 'DraftStrategy',
      '2': '.lab.v1.DraftStrategyRequest',
      '3': '.lab.v1.DraftStrategyResponse'
    },
    {
      '1': 'GetAiAgentSettings',
      '2': '.lab.v1.GetAiAgentSettingsRequest',
      '3': '.lab.v1.GetAiAgentSettingsResponse'
    },
    {
      '1': 'SetAvalAiKey',
      '2': '.lab.v1.SetAvalAiKeyRequest',
      '3': '.lab.v1.SetAvalAiKeyResponse'
    },
    {
      '1': 'ListAvalAiModels',
      '2': '.lab.v1.ListAvalAiModelsRequest',
      '3': '.lab.v1.ListAvalAiModelsResponse'
    },
    {
      '1': 'UpdateAiAgentSettings',
      '2': '.lab.v1.UpdateAiAgentSettingsRequest',
      '3': '.lab.v1.UpdateAiAgentSettingsResponse'
    },
    {
      '1': 'SaveAiConnection',
      '2': '.lab.v1.SaveAiConnectionRequest',
      '3': '.lab.v1.SaveAiConnectionResponse'
    },
    {
      '1': 'DeleteAiConnection',
      '2': '.lab.v1.DeleteAiConnectionRequest',
      '3': '.lab.v1.DeleteAiConnectionResponse'
    },
    {
      '1': 'ListAiConnectionModels',
      '2': '.lab.v1.ListAiConnectionModelsRequest',
      '3': '.lab.v1.ListAiConnectionModelsResponse'
    },
    {
      '1': 'SetAiAgentDefault',
      '2': '.lab.v1.SetAiAgentDefaultRequest',
      '3': '.lab.v1.SetAiAgentDefaultResponse'
    },
    {
      '1': 'AnalyzeReports',
      '2': '.lab.v1.AnalyzeReportsRequest',
      '3': '.lab.v1.AnalyzeReportsResponse'
    },
    {
      '1': 'AnalyzeOpportunity',
      '2': '.lab.v1.AnalyzeOpportunityRequest',
      '3': '.lab.v1.AnalyzeOpportunityResponse'
    },
  ],
};

@$core.Deprecated('Use assistantServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    AssistantServiceBase$messageJson = {
  '.lab.v1.ExplainOpportunityRequest': ExplainOpportunityRequest$json,
  '.lab.v1.AiModelRef': AiModelRef$json,
  '.lab.v1.ExplainOpportunityResponse': ExplainOpportunityResponse$json,
  '.lab.v1.Money': $1.Money$json,
  '.lab.v1.ReviewReportsRequest': ReviewReportsRequest$json,
  '.lab.v1.ReviewReportsResponse': ReviewReportsResponse$json,
  '.lab.v1.ResearchReference': ResearchReference$json,
  '.lab.v1.Window': $0.Window$json,
  '.lab.v1.Metric': $1.Metric$json,
  '.lab.v1.Decimal': $1.Decimal$json,
  '.lab.v1.Assumption': $0.Assumption$json,
  '.lab.v1.DraftStrategyRequest': DraftStrategyRequest$json,
  '.lab.v1.DraftStrategyResponse': DraftStrategyResponse$json,
  '.lab.v1.GetAiAgentSettingsRequest': GetAiAgentSettingsRequest$json,
  '.lab.v1.GetAiAgentSettingsResponse': GetAiAgentSettingsResponse$json,
  '.lab.v1.AiAgentSettings': AiAgentSettings$json,
  '.lab.v1.AiConnection': AiConnection$json,
  '.lab.v1.AiConnectionModel': AiConnectionModel$json,
  '.lab.v1.SetAvalAiKeyRequest': SetAvalAiKeyRequest$json,
  '.lab.v1.SetAvalAiKeyResponse': SetAvalAiKeyResponse$json,
  '.lab.v1.ListAvalAiModelsRequest': ListAvalAiModelsRequest$json,
  '.lab.v1.ListAvalAiModelsResponse': ListAvalAiModelsResponse$json,
  '.lab.v1.UpdateAiAgentSettingsRequest': UpdateAiAgentSettingsRequest$json,
  '.lab.v1.UpdateAiAgentSettingsResponse': UpdateAiAgentSettingsResponse$json,
  '.lab.v1.SaveAiConnectionRequest': SaveAiConnectionRequest$json,
  '.lab.v1.SaveAiConnectionResponse': SaveAiConnectionResponse$json,
  '.lab.v1.DeleteAiConnectionRequest': DeleteAiConnectionRequest$json,
  '.lab.v1.DeleteAiConnectionResponse': DeleteAiConnectionResponse$json,
  '.lab.v1.ListAiConnectionModelsRequest': ListAiConnectionModelsRequest$json,
  '.lab.v1.ListAiConnectionModelsResponse': ListAiConnectionModelsResponse$json,
  '.lab.v1.SetAiAgentDefaultRequest': SetAiAgentDefaultRequest$json,
  '.lab.v1.SetAiAgentDefaultResponse': SetAiAgentDefaultResponse$json,
  '.lab.v1.AnalyzeReportsRequest': AnalyzeReportsRequest$json,
  '.lab.v1.AnalysisModels': AnalysisModels$json,
  '.lab.v1.AnalyzeReportsResponse': AnalyzeReportsResponse$json,
  '.lab.v1.ReportAnalysisEvidence': ReportAnalysisEvidence$json,
  '.lab.v1.ModelAnalysis': ModelAnalysis$json,
  '.lab.v1.AnalysisPoint': AnalysisPoint$json,
  '.lab.v1.AnalyzeOpportunityRequest': AnalyzeOpportunityRequest$json,
  '.lab.v1.AnalyzeOpportunityResponse': AnalyzeOpportunityResponse$json,
};

/// Descriptor for `AssistantService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List assistantServiceDescriptor = $convert.base64Decode(
    'ChBBc3Npc3RhbnRTZXJ2aWNlElsKEkV4cGxhaW5PcHBvcnR1bml0eRIhLmxhYi52MS5FeHBsYW'
    'luT3Bwb3J0dW5pdHlSZXF1ZXN0GiIubGFiLnYxLkV4cGxhaW5PcHBvcnR1bml0eVJlc3BvbnNl'
    'EkwKDVJldmlld1JlcG9ydHMSHC5sYWIudjEuUmV2aWV3UmVwb3J0c1JlcXVlc3QaHS5sYWIudj'
    'EuUmV2aWV3UmVwb3J0c1Jlc3BvbnNlEkwKDURyYWZ0U3RyYXRlZ3kSHC5sYWIudjEuRHJhZnRT'
    'dHJhdGVneVJlcXVlc3QaHS5sYWIudjEuRHJhZnRTdHJhdGVneVJlc3BvbnNlElsKEkdldEFpQW'
    'dlbnRTZXR0aW5ncxIhLmxhYi52MS5HZXRBaUFnZW50U2V0dGluZ3NSZXF1ZXN0GiIubGFiLnYx'
    'LkdldEFpQWdlbnRTZXR0aW5nc1Jlc3BvbnNlEkkKDFNldEF2YWxBaUtleRIbLmxhYi52MS5TZX'
    'RBdmFsQWlLZXlSZXF1ZXN0GhwubGFiLnYxLlNldEF2YWxBaUtleVJlc3BvbnNlElUKEExpc3RB'
    'dmFsQWlNb2RlbHMSHy5sYWIudjEuTGlzdEF2YWxBaU1vZGVsc1JlcXVlc3QaIC5sYWIudjEuTG'
    'lzdEF2YWxBaU1vZGVsc1Jlc3BvbnNlEmQKFVVwZGF0ZUFpQWdlbnRTZXR0aW5ncxIkLmxhYi52'
    'MS5VcGRhdGVBaUFnZW50U2V0dGluZ3NSZXF1ZXN0GiUubGFiLnYxLlVwZGF0ZUFpQWdlbnRTZX'
    'R0aW5nc1Jlc3BvbnNlElUKEFNhdmVBaUNvbm5lY3Rpb24SHy5sYWIudjEuU2F2ZUFpQ29ubmVj'
    'dGlvblJlcXVlc3QaIC5sYWIudjEuU2F2ZUFpQ29ubmVjdGlvblJlc3BvbnNlElsKEkRlbGV0ZU'
    'FpQ29ubmVjdGlvbhIhLmxhYi52MS5EZWxldGVBaUNvbm5lY3Rpb25SZXF1ZXN0GiIubGFiLnYx'
    'LkRlbGV0ZUFpQ29ubmVjdGlvblJlc3BvbnNlEmcKFkxpc3RBaUNvbm5lY3Rpb25Nb2RlbHMSJS'
    '5sYWIudjEuTGlzdEFpQ29ubmVjdGlvbk1vZGVsc1JlcXVlc3QaJi5sYWIudjEuTGlzdEFpQ29u'
    'bmVjdGlvbk1vZGVsc1Jlc3BvbnNlElgKEVNldEFpQWdlbnREZWZhdWx0EiAubGFiLnYxLlNldE'
    'FpQWdlbnREZWZhdWx0UmVxdWVzdBohLmxhYi52MS5TZXRBaUFnZW50RGVmYXVsdFJlc3BvbnNl'
    'Ek8KDkFuYWx5emVSZXBvcnRzEh0ubGFiLnYxLkFuYWx5emVSZXBvcnRzUmVxdWVzdBoeLmxhYi'
    '52MS5BbmFseXplUmVwb3J0c1Jlc3BvbnNlElsKEkFuYWx5emVPcHBvcnR1bml0eRIhLmxhYi52'
    'MS5BbmFseXplT3Bwb3J0dW5pdHlSZXF1ZXN0GiIubGFiLnYxLkFuYWx5emVPcHBvcnR1bml0eV'
    'Jlc3BvbnNl');
