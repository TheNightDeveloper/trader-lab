import 'dart:async';

import 'package:connectrpc/connect.dart';
import 'package:decimal/decimal.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/api/engine.dart';
import '../../core/format.dart';
import '../../core/metric.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/charts.dart';
import '../../core/widgets/data.dart';
import '../../core/widgets/layout.dart';
import '../../core/widgets/num.dart';
import '../../gen/lab/v1/data.pb.dart';
import '../../gen/lab/v1/pnl.pb.dart';
import '../../l10n/app_localizations.dart';
import 'data_providers.dart';

part 'perpetual_replay.dart';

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
  CancelableSignal? _pending;
  bool _verifying = false;
  ({Object error, String? archiveId})? _failure;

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
    _pending?.cancel();
    _month.dispose();
    super.dispose();
  }

  Future<void> _load(String month, {String? archiveId}) async {
    if (_pending != null) return;
    final signal = CancelableSignal();
    setState(() {
      _pending = signal;
      _verifying = archiveId != null;
      _failure = null;
    });
    try {
      final client = ref.read(dataClientProvider);
      if (archiveId == null) {
        await _request(
          signal,
          const Duration(minutes: 3, seconds: 5),
          () => client.importPerpetualMonth(
            ImportPerpetualMonthRequest(month: month),
            signal: signal,
          ),
        );
      } else {
        await _request(
          signal,
          const Duration(seconds: 50),
          () => client.verifyPerpetualFunding(
            VerifyPerpetualFundingRequest(archiveId: archiveId),
            signal: signal,
          ),
        );
      }
      if (mounted) ref.invalidate(_perpetualMonth(month));
    } catch (error) {
      if (mounted)
        setState(() => _failure = (error: error, archiveId: archiveId));
    } finally {
      if (mounted) setState(() => _pending = null);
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
    final busy = _pending != null;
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
                  onChanged: (_) => setState(() => _failure = null),
                ),
              ),
              FilledButton(
                onPressed: valid && !busy ? () => _load(month) : null,
                child: Text(l.perpArchiveImport),
              ),
            ],
          ),
          if (busy) ...[
            const LinearProgressIndicator(),
            Semantics(
              liveRegion: true,
              child: Text(
                _verifying ? l.perpFundingVerifying : l.perpArchiveImporting,
              ),
            ),
          ],
          if (_failure case final failure?)
            ErrorBox(
              error: failure.error,
              onRetry: () => _load(month, archiveId: failure.archiveId),
            ),
          if (valid)
            AsyncSection(
              value: ref.watch(_perpetualMonth(month)),
              skeleton: Text(l.perpArchiveLoading),
              onRetry: () => ref.invalidate(_perpetualMonth(month)),
              builder: (reply) => reply.hasArchive()
                  ? _Coverage(
                      reply,
                      onVerify: busy
                          ? null
                          : () => _load(month, archiveId: reply.archive.id),
                    )
                  : EmptyState(l.perpArchiveEmpty),
            ),
        ],
      ),
    );
  }
}

class _Coverage extends StatelessWidget {
  const _Coverage(this.reply, {required this.onVerify});

  final GetPerpetualMonthResponse reply;
  final VoidCallback? onVerify;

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
              if (reply.hasFundingEvidence())
                StatCard(
                  label: l.perpFundingVerifiedCount,
                  value: Mono('${reply.fundingEvidence.settlementCount}'),
                ),
            ],
          ),
        ),
        if (reply.replayRestriction.isNotEmpty)
          WarningBanner(reply.replayRestriction),
        if (reply.hasMarginSchedule())
          _MarginScheduleTable(reply.marginSchedule),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton(
            onPressed: onVerify,
            child: Text(l.perpFundingVerify),
          ),
        ),
        if (reply.hasFundingEvidence() &&
            reply.hasMarginSchedule() &&
            reply.replayRestriction.isEmpty)
          _PerpetualReplay(
            key: ValueKey((archive.id, reply.fundingEvidence.id)),
            archive: archive,
            evidence: reply.fundingEvidence,
          ),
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

class _MarginScheduleTable extends StatelessWidget {
  const _MarginScheduleTable(this.schedule);

  final PerpetualMarginSchedule schedule;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final from = fmtDate(utcMs(schedule.fromUnixMs));
    final through = fmtDate(
      utcMs(schedule.untilUnixMs).subtract(const Duration(milliseconds: 1)),
    );
    return Material(
      key: ValueKey(schedule.revision),
      type: MaterialType.transparency,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Text(l.perpMarginSchedule),
        subtitle: Mono('$from → $through UTC'),
        children: [
          DataTableBox(
            minWidth: 540,
            columns: [
              l.perpMarginNotionalCap,
              l.perpMarginMaxLeverage,
              l.perpMarginMaintenanceRate,
              l.perpMarginMaintenanceAtCap,
            ],
            rows: [
              for (final tier in schedule.tiers)
                [
                  Num(
                    moneyValue(tier.notionalCap),
                    unit: tier.notionalCap.asset,
                  ),
                  Mono('${tier.maxInitialLeverage}×'),
                  Num(fractionToPct(tier.maintenanceRate), unit: '%'),
                  Num(
                    moneyValue(tier.marginAtCap),
                    unit: tier.marginAtCap.asset,
                  ),
                ],
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tooltip(
              message: schedule.revision,
              child: Mono(shortHash(schedule.revision, prefix: '')),
            ),
          ),
        ],
      ),
    );
  }
}
