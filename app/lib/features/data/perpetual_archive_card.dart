import 'dart:async';

import 'package:connectrpc/connect.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/engine.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/charts.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../core/widgets/num.dart';
import '../../gen/lab/v1/data.pb.dart';
import '../../l10n/app_localizations.dart';
import 'data_providers.dart';

final _perpetualMonth = FutureProvider.autoDispose
    .family<GetPerpetualMonthResponse, String>((ref, month) {
      final signal = CancelableSignal();
      ref.onDispose(signal.cancel);
      final client = ref.watch(dataClientProvider);
      return _request(
        signal,
        const Duration(seconds: 8),
        () => client.getPerpetualMonth(
          GetPerpetualMonthRequest(month: month),
          signal: signal,
        ),
      );
    }, retry: apiRetry);

Future<T> _request<T>(
  CancelableSignal signal,
  Duration timeout,
  Future<T> Function() call,
) async {
  final timer = Timer(timeout, () {
    signal.cancel(
      ConnectException(Code.deadlineExceeded, 'operation timed out'),
    );
  });
  unawaited(signal.future.then((_) => timer.cancel()));
  try {
    return await call();
  } finally {
    timer.cancel();
  }
}

class PerpetualArchiveCard extends ConsumerStatefulWidget {
  const PerpetualArchiveCard({super.key, this.today});

  final DateTime? today;

  @override
  ConsumerState<PerpetualArchiveCard> createState() =>
      _PerpetualArchiveCardState();
}

class _PerpetualArchiveCardState extends ConsumerState<PerpetualArchiveCard> {
  late final TextEditingController _month;
  CancelableSignal? _import;
  Object? _error;

  DateTime get _now => (widget.today ?? DateTime.now()).toUtc();

  @override
  void initState() {
    super.initState();
    final now = _now;
    final previous = DateTime.utc(now.year, now.month - 1);
    _month = TextEditingController(
      text: '${previous.year}-${two(previous.month)}',
    );
  }

  @override
  void dispose() {
    _import?.cancel();
    _month.dispose();
    super.dispose();
  }

  Future<void> _download(String month) async {
    if (_import != null) return;
    final signal = CancelableSignal();
    setState(() {
      _import = signal;
      _error = null;
    });
    try {
      final client = ref.read(dataClientProvider);
      await _request(
        signal,
        const Duration(minutes: 3, seconds: 5),
        () => client.importPerpetualMonth(
          ImportPerpetualMonthRequest(month: month),
          signal: signal,
        ),
      );
      if (mounted) ref.invalidate(_perpetualMonth(month));
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _import = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final month = _month.text.trim();
    final date = parseDate('$month-01');
    final now = _now;
    final valid =
        date != null && date.isBefore(DateTime.utc(now.year, now.month));
    final busy = _import != null;
    return SectionCard(
      title: l.perpArchiveTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.md,
        children: [
          const Mono('Binance USDⓈ-M · BTCUSDT'),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: AppSpace.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 215,
                child: TextField(
                  controller: _month,
                  enabled: !busy,
                  style: AppText.mono,
                  textDirection: TextDirection.ltr,
                  keyboardType: TextInputType.datetime,
                  decoration: InputDecoration(
                    labelText: l.perpArchiveMonth,
                    hintText: 'YYYY-MM',
                    errorText: valid || month.isEmpty
                        ? null
                        : l.perpArchiveMonthError,
                  ),
                  onChanged: (_) => setState(() => _error = null),
                ),
              ),
              FilledButton(
                onPressed: valid && !busy ? () => _download(month) : null,
                child: Text(l.perpArchiveImport),
              ),
            ],
          ),
          if (busy) ...[
            const LinearProgressIndicator(),
            Semantics(liveRegion: true, child: Text(l.perpArchiveImporting)),
          ],
          if (_error case final error?)
            ErrorBox(error: error, onRetry: () => _download(month)),
          if (valid)
            AsyncSection(
              value: ref.watch(_perpetualMonth(month)),
              skeleton: Text(l.perpArchiveLoading),
              onRetry: () => ref.invalidate(_perpetualMonth(month)),
              builder: (reply) => reply.hasArchive()
                  ? _Coverage(reply)
                  : EmptyState(l.perpArchiveEmpty),
            ),
        ],
      ),
    );
  }
}

class _Coverage extends StatelessWidget {
  const _Coverage(this.reply);

  final GetPerpetualMonthResponse reply;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final archive = reply.archive;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        Semantics(
          liveRegion: true,
          child: StatGrid(
            minWidth: 160,
            children: [
              StatCard(
                label: l.perpArchiveMinutes,
                value: Mono('${archive.minutesPerSeries}'),
              ),
              StatCard(
                label: l.perpArchiveFundingRates,
                value: Mono('${archive.fundingRates}'),
              ),
            ],
          ),
        ),
        if (reply.replayRestriction.isNotEmpty)
          WarningBanner(reply.replayRestriction),
        if (reply.dailyCloses.isNotEmpty) ...[
          Text(l.perpArchiveDailyCloses, style: AppText.sectionTitle),
          EquityChart(
            key: ValueKey(archive.id),
            height: 190,
            series: [
              ChartSeries(
                label: l.perpArchiveLast,
                points: [
                  for (final day in reply.dailyCloses)
                    (
                      utcMs(day.closedAtUnixMs),
                      moneyValue(day.last).toDouble(),
                    ),
                ],
                color: AppColors.accent,
              ),
              ChartSeries(
                label: l.perpArchiveMark,
                points: [
                  for (final day in reply.dailyCloses)
                    (
                      utcMs(day.closedAtUnixMs),
                      moneyValue(day.mark).toDouble(),
                    ),
                ],
                color: AppColors.positive,
                dashed: true,
              ),
            ],
          ),
        ],
      ],
    );
  }
}
