// This is a generated file - do not edit.
//
// Generated from lab/v1/data.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'data.pb.dart' as $2;
import 'data.pbjson.dart';

export 'data.pb.dart';

abstract class DataServiceBase extends $pb.GeneratedService {
  $async.Future<$2.GetOverviewResponse> getOverview(
      $pb.ServerContext ctx, $2.GetOverviewRequest request);
  $async.Future<$2.ListDatasetsResponse> listDatasets(
      $pb.ServerContext ctx, $2.ListDatasetsRequest request);
  $async.Future<$2.GetCoverageResponse> getCoverage(
      $pb.ServerContext ctx, $2.GetCoverageRequest request);
  $async.Future<$2.ListQualityIssuesResponse> listQualityIssues(
      $pb.ServerContext ctx, $2.ListQualityIssuesRequest request);
  $async.Future<$2.ImportResponse> import(
      $pb.ServerContext ctx, $2.ImportRequest request);
  $async.Future<$2.GetPerpetualMonthResponse> getPerpetualMonth(
      $pb.ServerContext ctx, $2.GetPerpetualMonthRequest request);
  $async.Future<$2.ImportPerpetualMonthResponse> importPerpetualMonth(
      $pb.ServerContext ctx, $2.ImportPerpetualMonthRequest request);
  $async.Future<$2.VerifyPerpetualFundingResponse> verifyPerpetualFunding(
      $pb.ServerContext ctx, $2.VerifyPerpetualFundingRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'GetOverview':
        return $2.GetOverviewRequest();
      case 'ListDatasets':
        return $2.ListDatasetsRequest();
      case 'GetCoverage':
        return $2.GetCoverageRequest();
      case 'ListQualityIssues':
        return $2.ListQualityIssuesRequest();
      case 'Import':
        return $2.ImportRequest();
      case 'GetPerpetualMonth':
        return $2.GetPerpetualMonthRequest();
      case 'ImportPerpetualMonth':
        return $2.ImportPerpetualMonthRequest();
      case 'VerifyPerpetualFunding':
        return $2.VerifyPerpetualFundingRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'GetOverview':
        return getOverview(ctx, request as $2.GetOverviewRequest);
      case 'ListDatasets':
        return listDatasets(ctx, request as $2.ListDatasetsRequest);
      case 'GetCoverage':
        return getCoverage(ctx, request as $2.GetCoverageRequest);
      case 'ListQualityIssues':
        return listQualityIssues(ctx, request as $2.ListQualityIssuesRequest);
      case 'Import':
        return import(ctx, request as $2.ImportRequest);
      case 'GetPerpetualMonth':
        return getPerpetualMonth(ctx, request as $2.GetPerpetualMonthRequest);
      case 'ImportPerpetualMonth':
        return importPerpetualMonth(
            ctx, request as $2.ImportPerpetualMonthRequest);
      case 'VerifyPerpetualFunding':
        return verifyPerpetualFunding(
            ctx, request as $2.VerifyPerpetualFundingRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => DataServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => DataServiceBase$messageJson;
}
