import 'package:connectrpc/connect.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/nav.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../core/widgets/num.dart';
import '../../gen/lab/v1/assistant.pb.dart';
import '../../gen/lab/v1/paper.pb.dart';
import '../../l10n/app_localizations.dart';
import '../assistant/ai_agent_screen.dart';
import '../assistant/ai_model_comparison.dart';
import '../assistant/assistant_request_card.dart';
import '../library/rule_draft_dialog.dart' show ruleVersionPath;
import '../paper/paper_providers.dart';

class OpportunityAssistant extends ConsumerWidget {
  const OpportunityAssistant({
    super.key,
    required this.opportunityId,
    required this.connected,
    required this.current,
  });

  final Int64 opportunityId;
  final bool connected;
  final bool current;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L10n.of(context);
    final settingsState = ref.watch(aiAgentSettingsProvider);
    final settings = settingsState.value;
    if (settings != null && settings.enabled) {
      return AiModelComparison<AnalyzeOpportunityResponse>(
        key: ValueKey((opportunityId, settings.writeToJson())),
        title: l.assistantOpportunityTitle,
        settings: settings,
        connected: connected,
        request: (client, models, signal) => client.analyzeOpportunity(
          AnalyzeOpportunityRequest(
            opportunityId: opportunityId,
            models: models,
          ),
          signal: signal,
        ),
        analyses: (reply) => reply.analyses,
        evidence: (reply) => _OpportunityAnalysisEvidence(
          reply: reply,
          opportunityId: opportunityId,
          canPreview: connected && current,
        ),
        referenceLabel: (l, _, id) => switch (id) {
          'rule' => l.marketOpportunityRule,
          'candle' => l.assistantOpportunityOpenSnapshot,
          'validity' => l.marketOpportunityExpires,
          _ => l.marketOpportunityReport,
        },
      );
    }
    return AssistantRequestCard<ExplainOpportunityResponse>(
      key: ValueKey(opportunityId),
      title: l.assistantOpportunityTitle,
      disclosure: l.assistantOpportunityProvider,
      connected: connected && legacyAssistantReady(settingsState),
      request: (client, signal) => client.explainOpportunity(
        ExplainOpportunityRequest(opportunityId: opportunityId),
        signal: signal,
      ),
      result: (reply) => _ExplanationEvidence(
        explanation: reply,
        opportunityId: opportunityId,
        canPreview: connected && current,
      ),
    );
  }
}

class _OpportunityAnalysisEvidence extends StatelessWidget {
  const _OpportunityAnalysisEvidence({
    required this.reply,
    required this.opportunityId,
    required this.canPreview,
  });

  final AnalyzeOpportunityResponse reply;
  final Int64 opportunityId;
  final bool canPreview;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final evidence = reply.evidence;
    final prices = [
      (l.aiAgentCandleOpen, reply.open),
      (l.aiAgentCandleHigh, reply.high),
      (l.aiAgentCandleLow, reply.low),
      (l.aiAgentCandleClose, evidence.referenceClose),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExpansionTile(
          title: Text(l.aiAgentEvidence),
          initiallyExpanded: true,
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Mono(reply.symbol),
            Text(evidence.reason),
            Wrap(
              spacing: AppSpace.md,
              runSpacing: AppSpace.xs,
              children: [
                for (final (label, price) in prices)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label),
                      Num(moneyValue(price), unit: price.asset),
                    ],
                  ),
              ],
            ),
            Text(l.marketClosedAt),
            Mono('${fmtDateTime(utcMs(evidence.candleClosedAtUnixMs))} UTC'),
            Text(l.marketOpportunityExpires),
            Mono('${fmtDateTime(utcMs(evidence.expiresAtUnixMs))} UTC'),
            Wrap(
              spacing: AppSpace.sm,
              children: [
                TextButton(
                  onPressed: () =>
                      context.go(ruleVersionPath(evidence.ruleVersionId)),
                  child: Text(l.marketOpportunityRule),
                ),
                if (evidence.reportId.isNotEmpty)
                  TextButton(
                    onPressed: () => context.go(
                      '/reports/${Uri.encodeComponent(evidence.reportId)}',
                    ),
                    child: Text(l.marketOpportunityReport),
                  ),
              ],
            ),
          ],
        ),
        if (evidence.hasPaperStop() && evidence.hasPaperTakeProfit())
          _SignalPlanAction(
            opportunityId: opportunityId,
            explanation: evidence,
            enabled: canPreview,
          ),
      ],
    );
  }
}

class _ExplanationEvidence extends StatelessWidget {
  const _ExplanationEvidence({
    required this.explanation,
    required this.opportunityId,
    required this.canPreview,
  });

  final ExplainOpportunityResponse explanation;
  final Int64 opportunityId;
  final bool canPreview;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final (message, source) = switch (explanation.focus) {
      ExplanationFocus.EXPLANATION_FOCUS_RULE => (
        l.assistantOpportunityRule,
        TextButton(
          onPressed: () =>
              context.go(ruleVersionPath(explanation.ruleVersionId)),
          child: Text(l.marketOpportunityRule),
        ),
      ),
      ExplanationFocus.EXPLANATION_FOCUS_SNAPSHOT => (
        l.assistantOpportunitySnapshot,
        _SnapshotEvidence(explanation),
      ),
      ExplanationFocus.EXPLANATION_FOCUS_REPORT => (
        l.assistantOpportunityReport,
        TextButton(
          onPressed: () => context.go(
            '/reports/${Uri.encodeComponent(explanation.reportId)}',
          ),
          child: Text(l.marketOpportunityReport),
        ),
      ),
      _ => (l.assistantOpportunityFailed, const SizedBox.shrink()),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(liveRegion: true, child: Text(message, style: AppText.body)),
        source,
        const SizedBox(height: AppSpace.sm),
        AssistantUsage(
          model: explanation.model,
          cached: explanation.cached,
          input: explanation.inputTokens,
          output: explanation.outputTokens,
        ),
        if (explanation.hasPaperStop() && explanation.hasPaperTakeProfit())
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.md),
            child: _SignalPlanAction(
              opportunityId: opportunityId,
              explanation: explanation,
              enabled: canPreview,
            ),
          ),
      ],
    );
  }
}

class _SnapshotEvidence extends StatelessWidget {
  const _SnapshotEvidence(this.explanation);

  final ExplainOpportunityResponse explanation;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final close = explanation.referenceClose;
    // The timestamps describe the original observation even after it expires.
    return ExpansionTile(
      title: Text(l.assistantOpportunityOpenSnapshot),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpace.sm,
          children: [
            Text(l.marketOpportunityPrice),
            Num(moneyValue(close), unit: close.asset),
          ],
        ),
        Wrap(
          spacing: AppSpace.sm,
          children: [
            Text(l.marketClosedAt),
            Mono('${fmtDateTime(utcMs(explanation.candleClosedAtUnixMs))} UTC'),
          ],
        ),
        Wrap(
          spacing: AppSpace.sm,
          children: [
            Text(l.marketOpportunityExpires),
            Mono('${fmtDateTime(utcMs(explanation.expiresAtUnixMs))} UTC'),
          ],
        ),
      ],
    );
  }
}

class _SignalPlanAction extends ConsumerStatefulWidget {
  const _SignalPlanAction({
    required this.opportunityId,
    required this.explanation,
    required this.enabled,
  });

  final Int64 opportunityId;
  final ExplainOpportunityResponse explanation;
  final bool enabled;

  @override
  ConsumerState<_SignalPlanAction> createState() => _SignalPlanActionState();
}

class _SignalPlanActionState extends ConsumerState<_SignalPlanAction> {
  final _signal = CancelableSignal();
  bool _loading = false;
  bool _needsAccount = false;
  String? _notice;

  @override
  void dispose() {
    _signal.cancel();
    super.dispose();
  }

  Future<void> _preview() async {
    final l = L10n.of(context);
    setState(() {
      _loading = true;
      _needsAccount = false;
      _notice = null;
    });
    final signal = TimeoutSignal(const Duration(seconds: 8), parent: _signal);
    try {
      final client = ref.read(paperClientProvider);
      final account = await client.getPaperAccount(
        GetPaperAccountRequest(),
        signal: signal,
      );
      if (!mounted) return;
      if (!account.hasPaperAccount()) {
        setState(() {
          _needsAccount = true;
          _notice = l.assistantPaperAccountNeeded;
        });
        return;
      }
      final preview = await client.previewPaperPlan(
        PreviewPaperPlanRequest(
          account: account.paperAccount.snapshot.account,
          opportunityId: widget.opportunityId,
          useSignalRange: true,
        ),
        signal: signal,
      );
      if (!mounted) return;
      if (preview.hasPlan()) {
        context.go('/paper/plans/${preview.plan.planHash}');
      } else {
        setState(
          () => _notice = preview.hasRestriction()
              ? preview.restriction.detail
              : l.assistantPaperPreviewFailed,
        );
      }
    } catch (error) {
      if (mounted) setState(() => _notice = errorText(error));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final evidence = widget.explanation;
    final readings = [
      (l.marketOpportunityPrice, evidence.referenceClose),
      (l.paperStop, evidence.paperStop),
      (l.paperTarget, evidence.paperTakeProfit),
    ];
    return SectionCard(
      title: l.assistantPaperProposal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.assistantPaperSignalRange),
          Mono('${fmtDateTime(utcMs(evidence.candleClosedAtUnixMs))} UTC'),
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: AppSpace.xs,
            children: [
              for (final (label, money) in readings)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: AppText.caption),
                    Num(moneyValue(money), unit: money.asset),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          Text(l.assistantPaperCostInPreview, style: AppText.caption),
          if (!widget.enabled && !_loading)
            Text(l.assistantPaperPreviewInactive, style: AppText.caption),
          if (_notice case final notice?)
            Semantics(liveRegion: true, child: WarningBanner(notice)),
          if (_needsAccount)
            TextButton(
              onPressed: () => context.go(Dest.paper.path),
              child: Text(Dest.paper.label(l)),
            ),
          OutlinedButton(
            onPressed: widget.enabled && !_loading ? _preview : null,
            child: Semantics(
              liveRegion: true,
              child: Text(
                _loading
                    ? l.assistantPaperPreviewLoading
                    : l.assistantPaperPreview,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
