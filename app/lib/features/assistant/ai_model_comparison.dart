import 'package:connectrpc/connect.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../gen/lab/v1/assistant.connect.client.dart';
import '../../gen/lab/v1/assistant.pb.dart';
import '../../l10n/app_localizations.dart';
import 'ai_agent_screen.dart';
import 'ai_model_picker.dart';
import 'assistant_request_card.dart';

/// Shares selection, confirmation and independent retries across analysis screens.
class AiModelComparison<T extends Object> extends ConsumerStatefulWidget {
  const AiModelComparison({
    super.key,
    required this.title,
    required this.settings,
    required this.request,
    required this.analyses,
    required this.evidence,
    required this.referenceLabel,
    this.connected = true,
  });

  final String title;
  final AiAgentSettings settings;
  final bool connected;
  final Future<T> Function(AssistantServiceClient, AnalysisModels, AbortSignal)
  request;
  final List<ModelAnalysis> Function(T) analyses;
  final Widget Function(T) evidence;
  final String Function(L10n, T, String) referenceLabel;

  @override
  ConsumerState<AiModelComparison<T>> createState() =>
      _AiModelComparisonState<T>();
}

class _AiModelComparisonState<T extends Object>
    extends ConsumerState<AiModelComparison<T>> {
  late Set<AiModelKey> _selected = {
    if (widget.settings.hasDefaultSelection())
      aiModelKey(widget.settings.defaultSelection),
  };
  final _results = <AiModelKey, ModelAnalysis>{};
  final _extended = <AiModelKey>{};
  CancelableSignal? _active;
  T? _reply;
  Object? _error;

  @override
  void dispose() {
    _active?.cancel();
    super.dispose();
  }

  Future<void> _confirm(
    List<AiModelKey> ids, {
    bool extended = false,
    bool retry = false,
  }) async {
    final l = L10n.of(context);
    final label = extended
        ? l.aiAgentExtendedRetry
        : ids.length == 1
        ? l.aiAgentRunAnalysis
        : l.aiAgentCompareModels;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpace.sm,
          children: [
            Text(
              extended ? l.aiAgentConfirmExtended : l.aiAgentConfirmAnalysis,
            ),
            for (final id in ids)
              if (aiModelChoices(widget.settings)
                      .where((choice) => choice.$1 == id)
                      .firstOrNull
                  case final choice?)
                Text(
                  '${aiModelLabel(choice)}\n${choice.$3}',
                  textDirection: TextDirection.ltr,
                ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(label),
          ),
        ],
      ),
    );
    if (yes != true || !mounted || _active != null || !widget.connected) return;
    await _run(ids, extended: extended, retry: retry);
  }

  Future<void> _run(
    List<AiModelKey> ids, {
    required bool extended,
    required bool retry,
  }) async {
    final signal = CancelableSignal();
    setState(() {
      _active = signal;
      _error = null;
    });
    try {
      final response = await widget.request(
        ref.read(aiAgentClientProvider),
        AnalysisModels(
          selectedModels: ids.map(aiModelRef),
          extendedOutput: extended,
        ),
        TimeoutSignal(const Duration(seconds: 35), parent: signal),
      );
      if (!mounted || _active != signal) return;
      setState(() {
        _reply = response;
        // A per-model retry replaces only that result.
        if (!retry) {
          _results.clear();
          _extended.clear();
        }
        if (extended) _extended.addAll(ids);
        for (final result in widget.analyses(response)) {
          _results[aiModelKey(result.selection)] = result;
        }
      });
    } on Object catch (error) {
      if (mounted && _active == signal) setState(() => _error = error);
    } finally {
      if (mounted && _active == signal) setState(() => _active = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final reply = _reply;
    final available = widget.connected && _active == null;
    return SectionCard(
      title: widget.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.sm,
        children: [
          Text(l.aiAgentAnalysisDisclosure, style: AppText.caption),
          Text(l.aiAgentSelectModels),
          AiModelPicker(
            choices: aiModelChoices(widget.settings),
            selected: _selected,
            limit: 3,
            onChanged: available
                ? (value) => setState(() => _selected = value)
                : null,
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton(
              onPressed: available && _selected.isNotEmpty
                  ? () => _confirm(_selected.toList())
                  : null,
              child: Text(
                _selected.length <= 1
                    ? l.aiAgentRunAnalysis
                    : l.aiAgentCompareModels,
              ),
            ),
          ),
          if (_active != null)
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpace.sm,
              children: [
                Semantics(
                  liveRegion: true,
                  child: Text(l.assistantOpportunityLoading),
                ),
                TextButton(
                  onPressed: () {
                    _active?.cancel();
                    setState(() => _active = null);
                  },
                  child: Text(l.assistantOpportunityCancel),
                ),
              ],
            ),
          if (_error case final error?) WarningBanner(errorText(error)),
          if (reply != null) ...[
            widget.evidence(reply),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = (constraints.maxWidth / 285).floor().clamp(
                  1,
                  3,
                );
                final count = _results.length.clamp(1, columns);
                final width =
                    (constraints.maxWidth - AppSpace.sm * (count - 1)) / count;
                return Wrap(
                  spacing: AppSpace.sm,
                  runSpacing: AppSpace.sm,
                  children: [
                    for (final result in _results.values)
                      SizedBox(
                        width: width,
                        child: _ModelResult(
                          result: result,
                          referenceLabel: (ref) =>
                              widget.referenceLabel(l, reply, ref),
                          retry: available
                              ? () => _confirm(
                                  [aiModelKey(result.selection)],
                                  extended:
                                      result.status ==
                                      AnalysisStatus
                                          .ANALYSIS_STATUS_OUTPUT_LIMIT,
                                  retry: true,
                                )
                              : null,
                          allowExtended: !_extended.contains(
                            aiModelKey(result.selection),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _ModelResult extends StatelessWidget {
  const _ModelResult({
    required this.result,
    required this.referenceLabel,
    required this.retry,
    required this.allowExtended,
  });

  final ModelAnalysis result;
  final String Function(String) referenceLabel;
  final VoidCallback? retry;
  final bool allowExtended;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final limit = result.status == AnalysisStatus.ANALYSIS_STATUS_OUTPUT_LIMIT;
    final message = switch (result.status) {
      AnalysisStatus.ANALYSIS_STATUS_SUCCEEDED => null,
      AnalysisStatus.ANALYSIS_STATUS_OUTPUT_LIMIT => l.aiAgentOutputLimit,
      AnalysisStatus.ANALYSIS_STATUS_QUOTA => l.assistantOpportunityQuota,
      AnalysisStatus.ANALYSIS_STATUS_IN_PROGRESS =>
        l.assistantOpportunityInProgress,
      _ => l.assistantOpportunityFailed,
    };
    return SectionCard(
      title: '${result.connectionName} · ${result.modelId}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpace.sm,
        children: [
          if (message != null) ...[
            WarningBanner(message),
            if (!limit || allowExtended)
              TextButton(
                onPressed: retry,
                child: Text(
                  limit ? l.aiAgentExtendedRetry : l.assistantOpportunityRetry,
                ),
              ),
          ],
          for (final point in result.findings)
            _CitedPoint(point: point, referenceLabel: referenceLabel),
          if (result.hasFollowUp()) ...[
            Text(l.aiAgentFollowUp, style: AppText.label),
            _CitedPoint(point: result.followUp, referenceLabel: referenceLabel),
          ],
          if (result.usageUnknown &&
              (result.inputTokens > 0 ||
                  result.outputTokens > 0 ||
                  result.status == AnalysisStatus.ANALYSIS_STATUS_SUCCEEDED ||
                  result.status == AnalysisStatus.ANALYSIS_STATUS_OUTPUT_LIMIT))
            Wrap(
              spacing: AppSpace.sm,
              children: [
                if (result.cached)
                  Text(l.assistantOpportunityCached, style: AppText.caption),
                Text(l.aiAgentUnknownUsage, style: AppText.caption),
              ],
            )
          else if (result.inputTokens > 0 || result.outputTokens > 0)
            AssistantUsage(
              model: '',
              cached: result.cached,
              input: result.inputTokens,
              output: result.outputTokens,
            ),
        ],
      ),
    );
  }
}

class _CitedPoint extends StatelessWidget {
  const _CitedPoint({required this.point, required this.referenceLabel});

  final AnalysisPoint point;
  final String Function(String) referenceLabel;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(point.text),
      Text(
        point.evidenceRefs.map(referenceLabel).join(' · '),
        style: AppText.caption,
      ),
    ],
  );
}
