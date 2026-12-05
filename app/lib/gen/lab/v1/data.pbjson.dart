// This is a generated file - do not edit.
//
// Generated from lab/v1/data.proto.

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
import 'workspace.pbjson.dart' as $0;

@$core.Deprecated('Use getOverviewRequestDescriptor instead')
const GetOverviewRequest$json = {
  '1': 'GetOverviewRequest',
};

/// Descriptor for `GetOverviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getOverviewRequestDescriptor =
    $convert.base64Decode('ChJHZXRPdmVydmlld1JlcXVlc3Q=');

@$core.Deprecated('Use getOverviewResponseDescriptor instead')
const GetOverviewResponse$json = {
  '1': 'GetOverviewResponse',
  '2': [
    {'1': 'live_symbols', '3': 1, '4': 1, '5': 5, '10': 'liveSymbols'},
    {'1': 'live_source', '3': 2, '4': 1, '5': 9, '10': 'liveSource'},
    {'1': 'outages_today', '3': 3, '4': 1, '5': 5, '10': 'outagesToday'},
    {
      '1': 'outage_seconds_today',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'outageSecondsToday'
    },
    {'1': 'storage_bytes', '3': 5, '4': 1, '5': 3, '10': 'storageBytes'},
    {'1': 'symbols', '3': 6, '4': 3, '5': 9, '10': 'symbols'},
    {
      '1': 'research_capabilities',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.ResearchCapability',
      '10': 'researchCapabilities'
    },
  ],
};

/// Descriptor for `GetOverviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getOverviewResponseDescriptor = $convert.base64Decode(
    'ChNHZXRPdmVydmlld1Jlc3BvbnNlEiEKDGxpdmVfc3ltYm9scxgBIAEoBVILbGl2ZVN5bWJvbH'
    'MSHwoLbGl2ZV9zb3VyY2UYAiABKAlSCmxpdmVTb3VyY2USIwoNb3V0YWdlc190b2RheRgDIAEo'
    'BVIMb3V0YWdlc1RvZGF5EjAKFG91dGFnZV9zZWNvbmRzX3RvZGF5GAQgASgDUhJvdXRhZ2VTZW'
    'NvbmRzVG9kYXkSIwoNc3RvcmFnZV9ieXRlcxgFIAEoA1IMc3RvcmFnZUJ5dGVzEhgKB3N5bWJv'
    'bHMYBiADKAlSB3N5bWJvbHMSTwoVcmVzZWFyY2hfY2FwYWJpbGl0aWVzGAcgAygLMhoubGFiLn'
    'YxLlJlc2VhcmNoQ2FwYWJpbGl0eVIUcmVzZWFyY2hDYXBhYmlsaXRpZXM=');

@$core.Deprecated('Use researchCapabilityDescriptor instead')
const ResearchCapability$json = {
  '1': 'ResearchCapability',
  '2': [
    {'1': 'symbol', '3': 1, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'supported', '3': 2, '4': 1, '5': 8, '10': 'supported'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'instrument',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.InstrumentKey',
      '10': 'instrument'
    },
  ],
};

/// Descriptor for `ResearchCapability`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List researchCapabilityDescriptor = $convert.base64Decode(
    'ChJSZXNlYXJjaENhcGFiaWxpdHkSFgoGc3ltYm9sGAEgASgJUgZzeW1ib2wSHAoJc3VwcG9ydG'
    'VkGAIgASgIUglzdXBwb3J0ZWQSFgoGcmVhc29uGAMgASgJUgZyZWFzb24SNQoKaW5zdHJ1bWVu'
    'dBgEIAEoCzIVLmxhYi52MS5JbnN0cnVtZW50S2V5UgppbnN0cnVtZW50');

@$core.Deprecated('Use datasetDescriptor instead')
const Dataset$json = {
  '1': 'Dataset',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'symbol', '3': 2, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'timeframe', '3': 3, '4': 1, '5': 9, '10': 'timeframe'},
    {'1': 'from_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'fromUnixMs'},
    {'1': 'to_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'toUnixMs'},
    {'1': 'gap_policy', '3': 6, '4': 1, '5': 9, '10': 'gapPolicy'},
    {'1': 'bar_count', '3': 7, '4': 1, '5': 5, '10': 'barCount'},
    {'1': 'gaps', '3': 8, '4': 1, '5': 5, '10': 'gaps'},
    {'1': 'filled', '3': 9, '4': 1, '5': 5, '10': 'filled'},
    {'1': 'created_unix_ms', '3': 10, '4': 1, '5': 3, '10': 'createdUnixMs'},
    {'1': 'experiments', '3': 11, '4': 1, '5': 5, '10': 'experiments'},
  ],
};

/// Descriptor for `Dataset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List datasetDescriptor = $convert.base64Decode(
    'CgdEYXRhc2V0Eg4KAmlkGAEgASgJUgJpZBIWCgZzeW1ib2wYAiABKAlSBnN5bWJvbBIcCgl0aW'
    '1lZnJhbWUYAyABKAlSCXRpbWVmcmFtZRIgCgxmcm9tX3VuaXhfbXMYBCABKANSCmZyb21Vbml4'
    'TXMSHAoKdG9fdW5peF9tcxgFIAEoA1IIdG9Vbml4TXMSHQoKZ2FwX3BvbGljeRgGIAEoCVIJZ2'
    'FwUG9saWN5EhsKCWJhcl9jb3VudBgHIAEoBVIIYmFyQ291bnQSEgoEZ2FwcxgIIAEoBVIEZ2Fw'
    'cxIWCgZmaWxsZWQYCSABKAVSBmZpbGxlZBImCg9jcmVhdGVkX3VuaXhfbXMYCiABKANSDWNyZW'
    'F0ZWRVbml4TXMSIAoLZXhwZXJpbWVudHMYCyABKAVSC2V4cGVyaW1lbnRz');

@$core.Deprecated('Use listDatasetsRequestDescriptor instead')
const ListDatasetsRequest$json = {
  '1': 'ListDatasetsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'offset', '3': 2, '4': 1, '5': 5, '10': 'offset'},
    {'1': 'query', '3': 3, '4': 1, '5': 9, '10': 'query'},
    {'1': 'symbol', '3': 4, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'research_only', '3': 5, '4': 1, '5': 8, '10': 'researchOnly'},
    {'1': 'ids', '3': 6, '4': 3, '5': 9, '10': 'ids'},
    {'1': 'timeframe', '3': 7, '4': 1, '5': 9, '10': 'timeframe'},
  ],
};

/// Descriptor for `ListDatasetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDatasetsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0RGF0YXNldHNSZXF1ZXN0EhsKCXBhZ2Vfc2l6ZRgBIAEoBVIIcGFnZVNpemUSFgoGb2'
    'Zmc2V0GAIgASgFUgZvZmZzZXQSFAoFcXVlcnkYAyABKAlSBXF1ZXJ5EhYKBnN5bWJvbBgEIAEo'
    'CVIGc3ltYm9sEiMKDXJlc2VhcmNoX29ubHkYBSABKAhSDHJlc2VhcmNoT25seRIQCgNpZHMYBi'
    'ADKAlSA2lkcxIcCgl0aW1lZnJhbWUYByABKAlSCXRpbWVmcmFtZQ==');

@$core.Deprecated('Use listDatasetsResponseDescriptor instead')
const ListDatasetsResponse$json = {
  '1': 'ListDatasetsResponse',
  '2': [
    {
      '1': 'datasets',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Dataset',
      '10': 'datasets'
    },
    {'1': 'total', '3': 2, '4': 1, '5': 3, '10': 'total'},
  ],
};

/// Descriptor for `ListDatasetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDatasetsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0RGF0YXNldHNSZXNwb25zZRIrCghkYXRhc2V0cxgBIAMoCzIPLmxhYi52MS5EYXRhc2'
    'V0UghkYXRhc2V0cxIUCgV0b3RhbBgCIAEoA1IFdG90YWw=');

@$core.Deprecated('Use getCoverageRequestDescriptor instead')
const GetCoverageRequest$json = {
  '1': 'GetCoverageRequest',
};

/// Descriptor for `GetCoverageRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCoverageRequestDescriptor =
    $convert.base64Decode('ChJHZXRDb3ZlcmFnZVJlcXVlc3Q=');

@$core.Deprecated('Use coverageDescriptor instead')
const Coverage$json = {
  '1': 'Coverage',
  '2': [
    {'1': 'symbol', '3': 1, '4': 1, '5': 9, '10': 'symbol'},
    {
      '1': 'first_open_unix_ms',
      '3': 2,
      '4': 1,
      '5': 3,
      '10': 'firstOpenUnixMs'
    },
    {'1': 'last_open_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'lastOpenUnixMs'},
    {'1': 'bars', '3': 4, '4': 1, '5': 3, '10': 'bars'},
    {
      '1': 'problems',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.TimeRange',
      '10': 'problems'
    },
    {
      '1': 'segments',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.TimeRange',
      '10': 'segments'
    },
  ],
};

/// Descriptor for `Coverage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List coverageDescriptor = $convert.base64Decode(
    'CghDb3ZlcmFnZRIWCgZzeW1ib2wYASABKAlSBnN5bWJvbBIrChJmaXJzdF9vcGVuX3VuaXhfbX'
    'MYAiABKANSD2ZpcnN0T3BlblVuaXhNcxIpChFsYXN0X29wZW5fdW5peF9tcxgDIAEoA1IObGFz'
    'dE9wZW5Vbml4TXMSEgoEYmFycxgEIAEoA1IEYmFycxItCghwcm9ibGVtcxgFIAMoCzIRLmxhYi'
    '52MS5UaW1lUmFuZ2VSCHByb2JsZW1zEi0KCHNlZ21lbnRzGAYgAygLMhEubGFiLnYxLlRpbWVS'
    'YW5nZVIIc2VnbWVudHM=');

@$core.Deprecated('Use timeRangeDescriptor instead')
const TimeRange$json = {
  '1': 'TimeRange',
  '2': [
    {'1': 'from_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'fromUnixMs'},
    {'1': 'until_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'untilUnixMs'},
  ],
};

/// Descriptor for `TimeRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timeRangeDescriptor = $convert.base64Decode(
    'CglUaW1lUmFuZ2USIAoMZnJvbV91bml4X21zGAEgASgDUgpmcm9tVW5peE1zEiIKDXVudGlsX3'
    'VuaXhfbXMYAiABKANSC3VudGlsVW5peE1z');

@$core.Deprecated('Use getCoverageResponseDescriptor instead')
const GetCoverageResponse$json = {
  '1': 'GetCoverageResponse',
  '2': [
    {
      '1': 'coverage',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.Coverage',
      '10': 'coverage'
    },
  ],
};

/// Descriptor for `GetCoverageResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCoverageResponseDescriptor = $convert.base64Decode(
    'ChNHZXRDb3ZlcmFnZVJlc3BvbnNlEiwKCGNvdmVyYWdlGAEgAygLMhAubGFiLnYxLkNvdmVyYW'
    'dlUghjb3ZlcmFnZQ==');

@$core.Deprecated('Use qualityIssueDescriptor instead')
const QualityIssue$json = {
  '1': 'QualityIssue',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'symbol', '3': 2, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'kind', '3': 3, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'at_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'atUnixMs'},
    {'1': 'until_unix_ms', '3': 5, '4': 1, '5': 3, '10': 'untilUnixMs'},
    {'1': 'detail', '3': 6, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `QualityIssue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List qualityIssueDescriptor = $convert.base64Decode(
    'CgxRdWFsaXR5SXNzdWUSDgoCaWQYASABKANSAmlkEhYKBnN5bWJvbBgCIAEoCVIGc3ltYm9sEh'
    'IKBGtpbmQYAyABKAlSBGtpbmQSHAoKYXRfdW5peF9tcxgEIAEoA1IIYXRVbml4TXMSIgoNdW50'
    'aWxfdW5peF9tcxgFIAEoA1ILdW50aWxVbml4TXMSFgoGZGV0YWlsGAYgASgJUgZkZXRhaWw=');

@$core.Deprecated('Use listQualityIssuesRequestDescriptor instead')
const ListQualityIssuesRequest$json = {
  '1': 'ListQualityIssuesRequest',
  '2': [
    {'1': 'symbol', '3': 1, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'offset', '3': 3, '4': 1, '5': 5, '10': 'offset'},
  ],
};

/// Descriptor for `ListQualityIssuesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listQualityIssuesRequestDescriptor =
    $convert.base64Decode(
        'ChhMaXN0UXVhbGl0eUlzc3Vlc1JlcXVlc3QSFgoGc3ltYm9sGAEgASgJUgZzeW1ib2wSGwoJcG'
        'FnZV9zaXplGAIgASgFUghwYWdlU2l6ZRIWCgZvZmZzZXQYAyABKAVSBm9mZnNldA==');

@$core.Deprecated('Use listQualityIssuesResponseDescriptor instead')
const ListQualityIssuesResponse$json = {
  '1': 'ListQualityIssuesResponse',
  '2': [
    {
      '1': 'issues',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.QualityIssue',
      '10': 'issues'
    },
    {'1': 'total', '3': 2, '4': 1, '5': 3, '10': 'total'},
  ],
};

/// Descriptor for `ListQualityIssuesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listQualityIssuesResponseDescriptor =
    $convert.base64Decode(
        'ChlMaXN0UXVhbGl0eUlzc3Vlc1Jlc3BvbnNlEiwKBmlzc3VlcxgBIAMoCzIULmxhYi52MS5RdW'
        'FsaXR5SXNzdWVSBmlzc3VlcxIUCgV0b3RhbBgCIAEoA1IFdG90YWw=');

@$core.Deprecated('Use importRequestDescriptor instead')
const ImportRequest$json = {
  '1': 'ImportRequest',
  '2': [
    {'1': 'symbols', '3': 1, '4': 3, '5': 9, '10': 'symbols'},
    {'1': 'from_date', '3': 2, '4': 1, '5': 9, '10': 'fromDate'},
    {'1': 'to_date', '3': 3, '4': 1, '5': 9, '10': 'toDate'},
    {'1': 'timeframe', '3': 4, '4': 1, '5': 9, '10': 'timeframe'},
    {'1': 'gap_policy', '3': 5, '4': 1, '5': 9, '10': 'gapPolicy'},
  ],
};

/// Descriptor for `ImportRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importRequestDescriptor = $convert.base64Decode(
    'Cg1JbXBvcnRSZXF1ZXN0EhgKB3N5bWJvbHMYASADKAlSB3N5bWJvbHMSGwoJZnJvbV9kYXRlGA'
    'IgASgJUghmcm9tRGF0ZRIXCgd0b19kYXRlGAMgASgJUgZ0b0RhdGUSHAoJdGltZWZyYW1lGAQg'
    'ASgJUgl0aW1lZnJhbWUSHQoKZ2FwX3BvbGljeRgFIAEoCVIJZ2FwUG9saWN5');

@$core.Deprecated('Use importResponseDescriptor instead')
const ImportResponse$json = {
  '1': 'ImportResponse',
  '2': [
    {
      '1': 'progress',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.ImportProgress',
      '9': 0,
      '10': 'progress'
    },
    {
      '1': 'dataset',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Dataset',
      '9': 0,
      '10': 'dataset'
    },
  ],
  '8': [
    {'1': 'event'},
  ],
};

/// Descriptor for `ImportResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importResponseDescriptor = $convert.base64Decode(
    'Cg5JbXBvcnRSZXNwb25zZRI0Cghwcm9ncmVzcxgBIAEoCzIWLmxhYi52MS5JbXBvcnRQcm9ncm'
    'Vzc0gAUghwcm9ncmVzcxIrCgdkYXRhc2V0GAIgASgLMg8ubGFiLnYxLkRhdGFzZXRIAFIHZGF0'
    'YXNldEIHCgVldmVudA==');

@$core.Deprecated('Use importProgressDescriptor instead')
const ImportProgress$json = {
  '1': 'ImportProgress',
  '2': [
    {'1': 'symbol', '3': 1, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'file', '3': 2, '4': 1, '5': 9, '10': 'file'},
    {'1': 'files_done', '3': 3, '4': 1, '5': 5, '10': 'filesDone'},
    {'1': 'files_total', '3': 4, '4': 1, '5': 5, '10': 'filesTotal'},
    {'1': 'rows', '3': 5, '4': 1, '5': 5, '10': 'rows'},
    {'1': 'inserted', '3': 6, '4': 1, '5': 5, '10': 'inserted'},
    {'1': 'corrections', '3': 7, '4': 1, '5': 5, '10': 'corrections'},
    {'1': 'missing', '3': 8, '4': 1, '5': 5, '10': 'missing'},
  ],
};

/// Descriptor for `ImportProgress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importProgressDescriptor = $convert.base64Decode(
    'Cg5JbXBvcnRQcm9ncmVzcxIWCgZzeW1ib2wYASABKAlSBnN5bWJvbBISCgRmaWxlGAIgASgJUg'
    'RmaWxlEh0KCmZpbGVzX2RvbmUYAyABKAVSCWZpbGVzRG9uZRIfCgtmaWxlc190b3RhbBgEIAEo'
    'BVIKZmlsZXNUb3RhbBISCgRyb3dzGAUgASgFUgRyb3dzEhoKCGluc2VydGVkGAYgASgFUghpbn'
    'NlcnRlZBIgCgtjb3JyZWN0aW9ucxgHIAEoBVILY29ycmVjdGlvbnMSGAoHbWlzc2luZxgIIAEo'
    'BVIHbWlzc2luZw==');

@$core.Deprecated('Use getPerpetualMonthRequestDescriptor instead')
const GetPerpetualMonthRequest$json = {
  '1': 'GetPerpetualMonthRequest',
  '2': [
    {'1': 'month', '3': 1, '4': 1, '5': 9, '10': 'month'},
  ],
};

/// Descriptor for `GetPerpetualMonthRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPerpetualMonthRequestDescriptor =
    $convert.base64Decode(
        'ChhHZXRQZXJwZXR1YWxNb250aFJlcXVlc3QSFAoFbW9udGgYASABKAlSBW1vbnRo');

@$core.Deprecated('Use getPerpetualMonthResponseDescriptor instead')
const GetPerpetualMonthResponse$json = {
  '1': 'GetPerpetualMonthResponse',
  '2': [
    {
      '1': 'archive',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualArchive',
      '10': 'archive'
    },
    {
      '1': 'daily_closes',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.PerpetualDailyClose',
      '10': 'dailyCloses'
    },
    {
      '1': 'replay_restriction',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'replayRestriction'
    },
    {
      '1': 'funding_evidence',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualFundingEvidence',
      '10': 'fundingEvidence'
    },
    {
      '1': 'margin_schedule',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualMarginSchedule',
      '10': 'marginSchedule'
    },
  ],
};

/// Descriptor for `GetPerpetualMonthResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPerpetualMonthResponseDescriptor = $convert.base64Decode(
    'ChlHZXRQZXJwZXR1YWxNb250aFJlc3BvbnNlEjIKB2FyY2hpdmUYASABKAsyGC5sYWIudjEuUG'
    'VycGV0dWFsQXJjaGl2ZVIHYXJjaGl2ZRI+CgxkYWlseV9jbG9zZXMYAiADKAsyGy5sYWIudjEu'
    'UGVycGV0dWFsRGFpbHlDbG9zZVILZGFpbHlDbG9zZXMSLQoScmVwbGF5X3Jlc3RyaWN0aW9uGA'
    'MgASgJUhFyZXBsYXlSZXN0cmljdGlvbhJLChBmdW5kaW5nX2V2aWRlbmNlGAQgASgLMiAubGFi'
    'LnYxLlBlcnBldHVhbEZ1bmRpbmdFdmlkZW5jZVIPZnVuZGluZ0V2aWRlbmNlEkgKD21hcmdpbl'
    '9zY2hlZHVsZRgFIAEoCzIfLmxhYi52MS5QZXJwZXR1YWxNYXJnaW5TY2hlZHVsZVIObWFyZ2lu'
    'U2NoZWR1bGU=');

@$core.Deprecated('Use importPerpetualMonthRequestDescriptor instead')
const ImportPerpetualMonthRequest$json = {
  '1': 'ImportPerpetualMonthRequest',
  '2': [
    {'1': 'month', '3': 1, '4': 1, '5': 9, '10': 'month'},
  ],
};

/// Descriptor for `ImportPerpetualMonthRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importPerpetualMonthRequestDescriptor =
    $convert.base64Decode(
        'ChtJbXBvcnRQZXJwZXR1YWxNb250aFJlcXVlc3QSFAoFbW9udGgYASABKAlSBW1vbnRo');

@$core.Deprecated('Use importPerpetualMonthResponseDescriptor instead')
const ImportPerpetualMonthResponse$json = {
  '1': 'ImportPerpetualMonthResponse',
  '2': [
    {
      '1': 'archive',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualArchive',
      '10': 'archive'
    },
  ],
};

/// Descriptor for `ImportPerpetualMonthResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importPerpetualMonthResponseDescriptor =
    $convert.base64Decode(
        'ChxJbXBvcnRQZXJwZXR1YWxNb250aFJlc3BvbnNlEjIKB2FyY2hpdmUYASABKAsyGC5sYWIudj'
        'EuUGVycGV0dWFsQXJjaGl2ZVIHYXJjaGl2ZQ==');

@$core.Deprecated('Use perpetualArchiveDescriptor instead')
const PerpetualArchive$json = {
  '1': 'PerpetualArchive',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'instrument', '3': 2, '4': 1, '5': 9, '10': 'instrument'},
    {'1': 'from_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'fromUnixMs'},
    {'1': 'until_unix_ms', '3': 4, '4': 1, '5': 3, '10': 'untilUnixMs'},
    {
      '1': 'minutes_per_series',
      '3': 5,
      '4': 1,
      '5': 5,
      '10': 'minutesPerSeries'
    },
    {'1': 'funding_rates', '3': 6, '4': 1, '5': 5, '10': 'fundingRates'},
    {'1': 'last_sha256', '3': 7, '4': 1, '5': 9, '10': 'lastSha256'},
    {'1': 'mark_sha256', '3': 8, '4': 1, '5': 9, '10': 'markSha256'},
    {'1': 'funding_sha256', '3': 9, '4': 1, '5': 9, '10': 'fundingSha256'},
  ],
};

/// Descriptor for `PerpetualArchive`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualArchiveDescriptor = $convert.base64Decode(
    'ChBQZXJwZXR1YWxBcmNoaXZlEg4KAmlkGAEgASgJUgJpZBIeCgppbnN0cnVtZW50GAIgASgJUg'
    'ppbnN0cnVtZW50EiAKDGZyb21fdW5peF9tcxgDIAEoA1IKZnJvbVVuaXhNcxIiCg11bnRpbF91'
    'bml4X21zGAQgASgDUgt1bnRpbFVuaXhNcxIsChJtaW51dGVzX3Blcl9zZXJpZXMYBSABKAVSEG'
    '1pbnV0ZXNQZXJTZXJpZXMSIwoNZnVuZGluZ19yYXRlcxgGIAEoBVIMZnVuZGluZ1JhdGVzEh8K'
    'C2xhc3Rfc2hhMjU2GAcgASgJUgpsYXN0U2hhMjU2Eh8KC21hcmtfc2hhMjU2GAggASgJUgptYX'
    'JrU2hhMjU2EiUKDmZ1bmRpbmdfc2hhMjU2GAkgASgJUg1mdW5kaW5nU2hhMjU2');

@$core.Deprecated('Use perpetualDailyCloseDescriptor instead')
const PerpetualDailyClose$json = {
  '1': 'PerpetualDailyClose',
  '2': [
    {'1': 'closed_at_unix_ms', '3': 1, '4': 1, '5': 3, '10': 'closedAtUnixMs'},
    {'1': 'last', '3': 2, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'last'},
    {'1': 'mark', '3': 3, '4': 1, '5': 11, '6': '.lab.v1.Money', '10': 'mark'},
  ],
};

/// Descriptor for `PerpetualDailyClose`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualDailyCloseDescriptor = $convert.base64Decode(
    'ChNQZXJwZXR1YWxEYWlseUNsb3NlEikKEWNsb3NlZF9hdF91bml4X21zGAEgASgDUg5jbG9zZW'
    'RBdFVuaXhNcxIhCgRsYXN0GAIgASgLMg0ubGFiLnYxLk1vbmV5UgRsYXN0EiEKBG1hcmsYAyAB'
    'KAsyDS5sYWIudjEuTW9uZXlSBG1hcms=');

@$core.Deprecated('Use verifyPerpetualFundingRequestDescriptor instead')
const VerifyPerpetualFundingRequest$json = {
  '1': 'VerifyPerpetualFundingRequest',
  '2': [
    {'1': 'archive_id', '3': 1, '4': 1, '5': 9, '10': 'archiveId'},
  ],
};

/// Descriptor for `VerifyPerpetualFundingRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyPerpetualFundingRequestDescriptor =
    $convert.base64Decode(
        'Ch1WZXJpZnlQZXJwZXR1YWxGdW5kaW5nUmVxdWVzdBIdCgphcmNoaXZlX2lkGAEgASgJUglhcm'
        'NoaXZlSWQ=');

@$core.Deprecated('Use verifyPerpetualFundingResponseDescriptor instead')
const VerifyPerpetualFundingResponse$json = {
  '1': 'VerifyPerpetualFundingResponse',
  '2': [
    {
      '1': 'funding_evidence',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.PerpetualFundingEvidence',
      '10': 'fundingEvidence'
    },
  ],
};

/// Descriptor for `VerifyPerpetualFundingResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List verifyPerpetualFundingResponseDescriptor =
    $convert.base64Decode(
        'Ch5WZXJpZnlQZXJwZXR1YWxGdW5kaW5nUmVzcG9uc2USSwoQZnVuZGluZ19ldmlkZW5jZRgBIA'
        'EoCzIgLmxhYi52MS5QZXJwZXR1YWxGdW5kaW5nRXZpZGVuY2VSD2Z1bmRpbmdFdmlkZW5jZQ==');

@$core.Deprecated('Use perpetualFundingEvidenceDescriptor instead')
const PerpetualFundingEvidence$json = {
  '1': 'PerpetualFundingEvidence',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'settlement_count', '3': 2, '4': 1, '5': 5, '10': 'settlementCount'},
    {'1': 'source_sha256', '3': 3, '4': 1, '5': 9, '10': 'sourceSha256'},
    {
      '1': 'verified_at_unix_ms',
      '3': 4,
      '4': 1,
      '5': 3,
      '10': 'verifiedAtUnixMs'
    },
  ],
};

/// Descriptor for `PerpetualFundingEvidence`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualFundingEvidenceDescriptor = $convert.base64Decode(
    'ChhQZXJwZXR1YWxGdW5kaW5nRXZpZGVuY2USDgoCaWQYASABKAlSAmlkEikKEHNldHRsZW1lbn'
    'RfY291bnQYAiABKAVSD3NldHRsZW1lbnRDb3VudBIjCg1zb3VyY2Vfc2hhMjU2GAMgASgJUgxz'
    'b3VyY2VTaGEyNTYSLQoTdmVyaWZpZWRfYXRfdW5peF9tcxgEIAEoA1IQdmVyaWZpZWRBdFVuaX'
    'hNcw==');

@$core.Deprecated('Use perpetualMarginScheduleDescriptor instead')
const PerpetualMarginSchedule$json = {
  '1': 'PerpetualMarginSchedule',
  '2': [
    {'1': 'revision', '3': 1, '4': 1, '5': 9, '10': 'revision'},
    {'1': 'from_unix_ms', '3': 2, '4': 1, '5': 3, '10': 'fromUnixMs'},
    {'1': 'until_unix_ms', '3': 3, '4': 1, '5': 3, '10': 'untilUnixMs'},
    {'1': 'sources', '3': 4, '4': 3, '5': 9, '10': 'sources'},
    {
      '1': 'tiers',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.lab.v1.PerpetualMarginTier',
      '10': 'tiers'
    },
  ],
};

/// Descriptor for `PerpetualMarginSchedule`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualMarginScheduleDescriptor = $convert.base64Decode(
    'ChdQZXJwZXR1YWxNYXJnaW5TY2hlZHVsZRIaCghyZXZpc2lvbhgBIAEoCVIIcmV2aXNpb24SIA'
    'oMZnJvbV91bml4X21zGAIgASgDUgpmcm9tVW5peE1zEiIKDXVudGlsX3VuaXhfbXMYAyABKANS'
    'C3VudGlsVW5peE1zEhgKB3NvdXJjZXMYBCADKAlSB3NvdXJjZXMSMQoFdGllcnMYBSADKAsyGy'
    '5sYWIudjEuUGVycGV0dWFsTWFyZ2luVGllclIFdGllcnM=');

@$core.Deprecated('Use perpetualMarginTierDescriptor instead')
const PerpetualMarginTier$json = {
  '1': 'PerpetualMarginTier',
  '2': [
    {
      '1': 'notional_cap',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'notionalCap'
    },
    {
      '1': 'max_initial_leverage',
      '3': 2,
      '4': 1,
      '5': 5,
      '10': 'maxInitialLeverage'
    },
    {
      '1': 'maintenance_rate',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Decimal',
      '10': 'maintenanceRate'
    },
    {
      '1': 'margin_at_cap',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.lab.v1.Money',
      '10': 'marginAtCap'
    },
  ],
};

/// Descriptor for `PerpetualMarginTier`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List perpetualMarginTierDescriptor = $convert.base64Decode(
    'ChNQZXJwZXR1YWxNYXJnaW5UaWVyEjAKDG5vdGlvbmFsX2NhcBgBIAEoCzINLmxhYi52MS5Nb2'
    '5leVILbm90aW9uYWxDYXASMAoUbWF4X2luaXRpYWxfbGV2ZXJhZ2UYAiABKAVSEm1heEluaXRp'
    'YWxMZXZlcmFnZRI6ChBtYWludGVuYW5jZV9yYXRlGAMgASgLMg8ubGFiLnYxLkRlY2ltYWxSD2'
    '1haW50ZW5hbmNlUmF0ZRIxCg1tYXJnaW5fYXRfY2FwGAQgASgLMg0ubGFiLnYxLk1vbmV5Ugtt'
    'YXJnaW5BdENhcA==');

const $core.Map<$core.String, $core.dynamic> DataServiceBase$json = {
  '1': 'DataService',
  '2': [
    {
      '1': 'GetOverview',
      '2': '.lab.v1.GetOverviewRequest',
      '3': '.lab.v1.GetOverviewResponse'
    },
    {
      '1': 'ListDatasets',
      '2': '.lab.v1.ListDatasetsRequest',
      '3': '.lab.v1.ListDatasetsResponse'
    },
    {
      '1': 'GetCoverage',
      '2': '.lab.v1.GetCoverageRequest',
      '3': '.lab.v1.GetCoverageResponse'
    },
    {
      '1': 'ListQualityIssues',
      '2': '.lab.v1.ListQualityIssuesRequest',
      '3': '.lab.v1.ListQualityIssuesResponse'
    },
    {
      '1': 'Import',
      '2': '.lab.v1.ImportRequest',
      '3': '.lab.v1.ImportResponse',
      '6': true
    },
    {
      '1': 'GetPerpetualMonth',
      '2': '.lab.v1.GetPerpetualMonthRequest',
      '3': '.lab.v1.GetPerpetualMonthResponse'
    },
    {
      '1': 'ImportPerpetualMonth',
      '2': '.lab.v1.ImportPerpetualMonthRequest',
      '3': '.lab.v1.ImportPerpetualMonthResponse'
    },
    {
      '1': 'VerifyPerpetualFunding',
      '2': '.lab.v1.VerifyPerpetualFundingRequest',
      '3': '.lab.v1.VerifyPerpetualFundingResponse'
    },
  ],
};

@$core.Deprecated('Use dataServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    DataServiceBase$messageJson = {
  '.lab.v1.GetOverviewRequest': GetOverviewRequest$json,
  '.lab.v1.GetOverviewResponse': GetOverviewResponse$json,
  '.lab.v1.ResearchCapability': ResearchCapability$json,
  '.lab.v1.InstrumentKey': $0.InstrumentKey$json,
  '.lab.v1.ListDatasetsRequest': ListDatasetsRequest$json,
  '.lab.v1.ListDatasetsResponse': ListDatasetsResponse$json,
  '.lab.v1.Dataset': Dataset$json,
  '.lab.v1.GetCoverageRequest': GetCoverageRequest$json,
  '.lab.v1.GetCoverageResponse': GetCoverageResponse$json,
  '.lab.v1.Coverage': Coverage$json,
  '.lab.v1.TimeRange': TimeRange$json,
  '.lab.v1.ListQualityIssuesRequest': ListQualityIssuesRequest$json,
  '.lab.v1.ListQualityIssuesResponse': ListQualityIssuesResponse$json,
  '.lab.v1.QualityIssue': QualityIssue$json,
  '.lab.v1.ImportRequest': ImportRequest$json,
  '.lab.v1.ImportResponse': ImportResponse$json,
  '.lab.v1.ImportProgress': ImportProgress$json,
  '.lab.v1.GetPerpetualMonthRequest': GetPerpetualMonthRequest$json,
  '.lab.v1.GetPerpetualMonthResponse': GetPerpetualMonthResponse$json,
  '.lab.v1.PerpetualArchive': PerpetualArchive$json,
  '.lab.v1.PerpetualDailyClose': PerpetualDailyClose$json,
  '.lab.v1.Money': $1.Money$json,
  '.lab.v1.PerpetualFundingEvidence': PerpetualFundingEvidence$json,
  '.lab.v1.PerpetualMarginSchedule': PerpetualMarginSchedule$json,
  '.lab.v1.PerpetualMarginTier': PerpetualMarginTier$json,
  '.lab.v1.Decimal': $1.Decimal$json,
  '.lab.v1.ImportPerpetualMonthRequest': ImportPerpetualMonthRequest$json,
  '.lab.v1.ImportPerpetualMonthResponse': ImportPerpetualMonthResponse$json,
  '.lab.v1.VerifyPerpetualFundingRequest': VerifyPerpetualFundingRequest$json,
  '.lab.v1.VerifyPerpetualFundingResponse': VerifyPerpetualFundingResponse$json,
};

/// Descriptor for `DataService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List dataServiceDescriptor = $convert.base64Decode(
    'CgtEYXRhU2VydmljZRJGCgtHZXRPdmVydmlldxIaLmxhYi52MS5HZXRPdmVydmlld1JlcXVlc3'
    'QaGy5sYWIudjEuR2V0T3ZlcnZpZXdSZXNwb25zZRJJCgxMaXN0RGF0YXNldHMSGy5sYWIudjEu'
    'TGlzdERhdGFzZXRzUmVxdWVzdBocLmxhYi52MS5MaXN0RGF0YXNldHNSZXNwb25zZRJGCgtHZX'
    'RDb3ZlcmFnZRIaLmxhYi52MS5HZXRDb3ZlcmFnZVJlcXVlc3QaGy5sYWIudjEuR2V0Q292ZXJh'
    'Z2VSZXNwb25zZRJYChFMaXN0UXVhbGl0eUlzc3VlcxIgLmxhYi52MS5MaXN0UXVhbGl0eUlzc3'
    'Vlc1JlcXVlc3QaIS5sYWIudjEuTGlzdFF1YWxpdHlJc3N1ZXNSZXNwb25zZRI5CgZJbXBvcnQS'
    'FS5sYWIudjEuSW1wb3J0UmVxdWVzdBoWLmxhYi52MS5JbXBvcnRSZXNwb25zZTABElgKEUdldF'
    'BlcnBldHVhbE1vbnRoEiAubGFiLnYxLkdldFBlcnBldHVhbE1vbnRoUmVxdWVzdBohLmxhYi52'
    'MS5HZXRQZXJwZXR1YWxNb250aFJlc3BvbnNlEmEKFEltcG9ydFBlcnBldHVhbE1vbnRoEiMubG'
    'FiLnYxLkltcG9ydFBlcnBldHVhbE1vbnRoUmVxdWVzdBokLmxhYi52MS5JbXBvcnRQZXJwZXR1'
    'YWxNb250aFJlc3BvbnNlEmcKFlZlcmlmeVBlcnBldHVhbEZ1bmRpbmcSJS5sYWIudjEuVmVyaW'
    'Z5UGVycGV0dWFsRnVuZGluZ1JlcXVlc3QaJi5sYWIudjEuVmVyaWZ5UGVycGV0dWFsRnVuZGlu'
    'Z1Jlc3BvbnNl');
