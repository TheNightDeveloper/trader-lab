import 'dart:async';

import 'package:connectrpc/connect.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/engine.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../core/widgets/num.dart';
import '../../core/widgets/status.dart';
import '../../gen/lab/v1/shadow.connect.client.dart';
import '../../gen/lab/v1/shadow.pb.dart';
import '../../l10n/app_localizations.dart';

class ShadowUserDecisionCard extends ConsumerStatefulWidget {
  const ShadowUserDecisionCard({
    super.key,
    required this.deploymentId,
    required this.observation,
    required this.remaining,
    required this.connected,
    required this.onRefresh,
  });

  final Int64 deploymentId;
  final ShadowObservation observation;
  final Duration remaining;
  final bool connected;
  final VoidCallback onRefresh;

  @override
  ConsumerState<ShadowUserDecisionCard> createState() =>
      _ShadowUserDecisionCardState();
}

class _ShadowUserDecisionCardState
    extends ConsumerState<ShadowUserDecisionCard> {
  bool _busy = false;
  bool _recorded = false;
  bool _confirming = false;
  Object? _error;
  final _beforeDeadline = ValueNotifier(true);
  Timer? _deadline;

  @override
  void initState() {
    super.initState();
    _scheduleDeadline();
  }

  @override
  void didUpdateWidget(ShadowUserDecisionCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.remaining != oldWidget.remaining) _scheduleDeadline();
  }

  void _scheduleDeadline() {
    _deadline?.cancel();
    if (!_beforeDeadline.value) return;
    _deadline = Timer(widget.remaining, () {
      _beforeDeadline.value = false;
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    if (!_confirming) _disposeDeadline();
    super.dispose();
  }

  void _disposeDeadline() {
    _deadline?.cancel();
    _beforeDeadline.dispose();
  }

  Future<bool> _confirm(bool allow, L10n l) async {
    _confirming = true;
    try {
      return await confirmAction(
        context,
        title: allow ? l.shadowUserAllow : l.shadowUserSkip,
        body: l.shadowUserConfirm,
        canConfirm: _beforeDeadline,
      );
    } finally {
      _confirming = false;
      if (!mounted) _disposeDeadline();
    }
  }

  Future<void> _decide(bool allow) async {
    if (!_beforeDeadline.value || widget.remaining <= Duration.zero) return;
    final l = L10n.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await _confirm(allow, l) ||
          !mounted ||
          !_beforeDeadline.value ||
          widget.remaining <= Duration.zero ||
          !widget.connected) {
        return;
      }
      await ShadowServiceClient(ref.read(transportProvider))
          .setShadowUserDecision(
            SetShadowUserDecisionRequest(
              deploymentId: widget.deploymentId,
              observationId: widget.observation.id,
              allow: allow,
            ),
            signal: TimeoutSignal(const Duration(seconds: 8)),
          );
      if (mounted) {
        setState(() => _recorded = true);
        widget.onRefresh();
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error);
        // Another tab may have saved the decision or the response may have been lost.
        widget.onRefresh();
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final d = widget.observation;
    final expired = !_beforeDeadline.value || widget.remaining <= Duration.zero;
    final enabled = widget.connected && !expired && !_busy && !_recorded;
    return SectionCard(
      title: l.shadowUserDecisionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.shadowUserDecisionHelp),
          Wrap(
            spacing: AppSpace.sm,
            runSpacing: AppSpace.xs,
            children: [
              Text(l.marketOpportunityPrice),
              Num(moneyValue(d.referenceClose), unit: d.referenceClose.asset),
              Text(l.shadowUserDeadline),
              Mono('${fmtDateTime(utcMs(d.decisionAtUnixMs))} UTC'),
            ],
          ),
          if (_error case final error?) WarningBanner(errorText(error)),
          if (_recorded)
            Semantics(liveRegion: true, child: Text(l.shadowUserRecorded))
          else if (expired)
            Semantics(liveRegion: true, child: Text(l.shadowUserUnanswered))
          else
            Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.xs,
              children: [
                FilledButton(
                  onPressed: enabled ? () => _decide(true) : null,
                  child: Text(l.shadowUserAllow),
                ),
                OutlinedButton(
                  onPressed: enabled ? () => _decide(false) : null,
                  child: Text(l.shadowUserSkip),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
