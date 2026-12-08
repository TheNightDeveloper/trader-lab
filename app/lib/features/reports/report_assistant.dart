import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/format.dart';
import '../../core/metric.dart';
import '../../core/money.dart' show formatDecimal;
import '../../core/theme/tokens.dart';
import '../../core/widgets/layout.dart';
import '../../core/widgets/num.dart';
import '../../gen/lab/v1/assistant.pb.dart';
import '../../gen/lab/v1/common.pb.dart' show Metric;
import '../../l10n/app_localizations.dart';
import '../assistant/assistant_request_card.dart';
import '../assistant/ai_agent_screen.dart';
import '../assistant/ai_model_comparison.dart';

class ReportAssistant extends ConsumerWidget {
  const ReportAssistant({
    super.key,
    required this.reportIds,
    this.labels = const [],
  });

  final List<String> reportIds;
  final List<String> labels;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L10n.of(context);
    final title = reportIds.length == 1
        ? l.assistantResearchTitle
        : l.assistantResearchCompareTitle;
    final settingsState = ref.watch(aiAgentSettingsProvider);
    final settings = settingsState.value;
    if (settings != null && settings.enabled) {
      return AiModelComparison<AnalyzeReportsResponse>(
        // A change in the baseline or allowed models cancels the old request.
        key: ValueKey(jsonEncode([reportIds, settings.toProto3Json()])),
        title: title,
        settings: settings,
        request: (client, models, signal) => client.analyzeReports(
          AnalyzeReportsRequest(reportIds: reportIds, models: models),
          signal: signal,
        ),
        analyses: (reply) => reply.analyses,
        evidence: (reply) =>
            _ReportAnalysisEvidence(reply: reply, labels: labels),
        referenceLabel: _reportAnalysisReference,
      );
    }
    return AssistantRequestCard<ReviewReportsResponse>(
      // A changed selection must cancel a pending result for the old baseline.
      key: ValueKey(jsonEncode(reportIds)),
      title: title,
      connected: legacyAssistantReady(settingsState),
      disclosure: l.assistantResearchProvider,
      request: (client, signal) => client.reviewReports(
        ReviewReportsRequest(reportIds: reportIds),
        signal: signal,
      ),
      result: (reply) => _ResearchEvidence(reply: reply, labels: labels),
    );
  }
}

String _reportAnalysisReference(
  L10n l,
  AnalyzeReportsResponse reply,
  String ref,
) {
  final i = int.parse(ref.substring(0, ref.length - 1)) - 1;
  final label = switch (ref[ref.length - 1]) {
    'r' => l.aiAgentReturn,
    'd' => l.aiAgentDrawdown,
    'n' => l.aiAgentClosedTrades,
    'w' => l.assistantResearchOos,
    's' => l.aiAgentInsufficientSample,
    _ => l.aiAgentMissing,
  };
  return '${reply.evidence[i].report.title} · $label';
}

class _ReportAnalysisEvidence extends StatelessWidget {
  const _ReportAnalysisEvidence({required this.reply, required this.labels});

  final AnalyzeReportsResponse reply;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (reply.blockingAssumptions.isNotEmpty)
          WarningBanner(l.assistantResearchAssumptions)
        else if (reply.analyses.isEmpty)
          WarningBanner(l.aiAgentNoEvidence),
        if (reply.hasMinimumClosedTrades())
          WarningBanner(l.assistantResearchThin(reply.minimumClosedTrades)),
        ExpansionTile(
          initiallyExpanded: true,
          title: Text(l.aiAgentEvidence),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, row) in reply.evidence.indexed)
              _ReportReference(
                source: row.report,
                label: i < labels.length ? labels[i] : '',
                link: reply.evidence.length > 1,
                assumptions: [
                  for (final a in reply.blockingAssumptions)
                    (a.label, a.values[i]),
                ],
                allMetrics: row.metrics,
                thinSample: row.insufficientSample,
              ),
          ],
        ),
      ],
    );
  }
}

class _ResearchEvidence extends StatelessWidget {
  const _ResearchEvidence({required this.reply, required this.labels});

  final ReviewReportsResponse reply;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final message = switch (reply.focus) {
      ResearchFocus.RESEARCH_FOCUS_ASSUMPTIONS =>
        l.assistantResearchAssumptions,
      ResearchFocus.RESEARCH_FOCUS_RETURN => l.assistantResearchReturn,
      ResearchFocus.RESEARCH_FOCUS_DRAWDOWN => l.assistantResearchDrawdown,
      ResearchFocus.RESEARCH_FOCUS_SAMPLE => l.assistantResearchSample,
      _ => l.assistantOpportunityFailed,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(liveRegion: true, child: Text(message, style: AppText.body)),
        if (reply.hasMinimumClosedTrades()) ...[
          const SizedBox(height: AppSpace.sm),
          WarningBanner(l.assistantResearchThin(reply.minimumClosedTrades)),
        ],
        ExpansionTile(
          title: Text(l.assistantResearchSources),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, source) in reply.references.indexed)
              _ReportReference(
                source: source,
                label: i < labels.length ? labels[i] : '',
                link: reply.references.length > 1,
                assumptions: [
                  for (final a in reply.blockingAssumptions)
                    (a.label, a.values[i]),
                ],
              ),
          ],
        ),
        if (reply.model.isNotEmpty)
          AssistantUsage(
            model: reply.model,
            cached: reply.cached,
            input: reply.inputTokens,
            output: reply.outputTokens,
          ),
      ],
    );
  }
}

class _ReportReference extends StatelessWidget {
  const _ReportReference({
    required this.source,
    required this.label,
    required this.link,
    required this.assumptions,
    this.allMetrics,
    this.thinSample = false,
  });

  final ResearchReference source;
  final String label;
  final bool link;
  final List<(String, String)> assumptions;
  final List<Metric>? allMetrics;
  final bool thinSample;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final metric = source.hasMetric() ? formatMetric(l, source.metric) : null;
    final window = source.oosWindow;
    final title = label.isEmpty ? source.title : '$label · ${source.title}';
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (link)
            TextButton(
              onPressed: () => context.go(
                '/reports/${Uri.encodeComponent(source.reportId)}',
              ),
              child: Text(title),
            )
          else
            Text(title, style: AppText.label),
          Wrap(
            spacing: AppSpace.sm,
            children: [
              Text(l.assistantResearchOos),
              Mono(
                '${fmtDateTime(utcMs(window.fromUnixMs))} → ${fmtDateTime(utcMs(window.toUnixMs))} UTC',
              ),
            ],
          ),
          if (allMetrics case final all?)
            for (final value in all) _ResearchMetric(value)
          else if (metric != null)
            Wrap(
              spacing: AppSpace.sm,
              children: [
                Text(source.metric.label),
                Mono([metric.text, ?metric.unit].join(' ')),
              ],
            )
          else if (assumptions.isEmpty)
            Text(l.assistantResearchMissingMetric, style: AppText.caption),
          if (thinSample)
            Text(l.aiAgentInsufficientSample, style: AppText.caption),
          for (final (name, value) in assumptions)
            Wrap(spacing: AppSpace.sm, children: [Text(name), Mono(value)]),
        ],
      ),
    );
  }
}

class _ResearchMetric extends StatelessWidget {
  const _ResearchMetric(this.metric);

  final Metric metric;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final value = formatMetric(l, metric);
    final sign = metric.key == 'max_drawdown' ? -Decimal.one : Decimal.one;
    final text = metric.unit == 'ratio' && metric.valid
        ? '${formatDecimal(fractionToPct(metric.value) * sign, fractionDigits: 4)} %'
        : [value.text, ?value.unit].join(' ');
    final label = switch (metric.key) {
      'total_return' => l.aiAgentReturn,
      'max_drawdown' => l.aiAgentDrawdown,
      _ => l.aiAgentClosedTrades,
    };
    return Wrap(
      spacing: AppSpace.sm,
      children: [
        Text(label),
        if (metric.valid) Mono(text) else Text(l.aiAgentMissing),
      ],
    );
  }
}
