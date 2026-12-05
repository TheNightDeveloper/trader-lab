part of 'perpetual_archive_card.dart';

class _PerpetualReplay extends ConsumerStatefulWidget {
  const _PerpetualReplay({
    super.key,
    required this.archive,
    required this.evidence,
  });

  final PerpetualArchive archive;
  final PerpetualFundingEvidence evidence;

  @override
  ConsumerState<_PerpetualReplay> createState() => _PerpetualReplayState();
}

class _PerpetualReplayState extends ConsumerState<_PerpetualReplay> {
  late final _from = TextEditingController(text: fmtDateTime(_archiveStart));
  late final _until = TextEditingController(
    text: fmtDateTime(_archiveStart.add(const Duration(days: 1))),
  );
  final _qty = TextEditingController();
  final _account = TextEditingController();
  final _leverage = TextEditingController(text: '2');
  final _fee = TextEditingController(text: '0');
  final _stop = TextEditingController();
  final _reduceAt = TextEditingController();
  final _reduceQty = TextEditingController();
  final _lossBudget = TextEditingController();
  final _stopFill = TextEditingController();
  final _buffer = TextEditingController(text: '100');
  bool _sizeByRisk = false;
  var _side = PerpetualSide.PERPETUAL_SIDE_LONG;
  var _basis = PerpetualStopBasis.PERPETUAL_STOP_BASIS_MARK;
  CancelableSignal? _pending;
  ReplayPerpetualResponse? _result;
  Object? _error;

  DateTime get _archiveStart => utcMs(widget.archive.fromUnixMs);
  DateTime get _archiveEnd => utcMs(widget.archive.untilUnixMs);

  @override
  void dispose() {
    _pending?.cancel();
    for (final field in [
      _from,
      _until,
      _qty,
      _account,
      _leverage,
      _fee,
      _stop,
      _reduceAt,
      _reduceQty,
      _lossBudget,
      _stopFill,
      _buffer,
    ]) {
      field.dispose();
    }
    super.dispose();
  }

  void _edit(VoidCallback change) {
    setState(() {
      change();
      _error = null;
      _result = null;
    });
  }

  ReplayPerpetualRequest? get _input {
    final from = _utcMinute(_from.text);
    final until = _utcMinute(_until.text);
    final qty = _sizeByRisk ? null : _positive(_qty.text);
    final account = _positive(_account.text);
    final stop = _positive(_stop.text);
    final leverage = int.tryParse(_leverage.text.trim());
    final fee = _decimal(_fee.text, 2);
    if (from == null ||
        until == null ||
        from.isBefore(_archiveStart) ||
        until.isAfter(_archiveEnd) ||
        !until.isAfter(from) ||
        (!_sizeByRisk && qty == null) ||
        account == null ||
        stop == null ||
        leverage == null ||
        leverage <= 0 ||
        leverage > 2147483647 ||
        fee == null ||
        fee < Decimal.zero ||
        fee >= Decimal.fromInt(10000)) {
      return null;
    }

    PerpetualRiskLimits? limits;
    if (_sizeByRisk) {
      final loss = _positive(_lossBudget.text);
      final fill = _positive(_stopFill.text);
      final buffer = _decimal(_buffer.text, 2);
      if (loss == null ||
          loss > account ||
          fill == null ||
          buffer == null ||
          buffer <= Decimal.zero ||
          buffer >= Decimal.fromInt(10000)) {
        return null;
      }
      limits = PerpetualRiskLimits(
        lossBudget: usdtOut(loss),
        lastFillAtStop: usdtOut(fill),
        markBuffer: bpsOut(buffer),
      );
    }
    PerpetualReduction? reduction;
    if (_reduceAt.text.trim().isNotEmpty || _reduceQty.text.trim().isNotEmpty) {
      final at = _utcMinute(_reduceAt.text);
      final size = _positive(_reduceQty.text);
      if (at == null ||
          size == null ||
          !at.isAfter(from) ||
          !at.isBefore(until) ||
          (qty != null && size >= qty)) {
        return null;
      }
      reduction = PerpetualReduction(
        atUnixMs: Int64(at.millisecondsSinceEpoch),
        qty: decOut(size, 8),
      );
    }
    return ReplayPerpetualRequest(
      archiveId: widget.archive.id,
      fundingEvidenceId: widget.evidence.id,
      fromUnixMs: Int64(from.millisecondsSinceEpoch),
      untilUnixMs: Int64(until.millisecondsSinceEpoch),
      side: _side,
      qty: qty == null ? null : decOut(qty, 8),
      accountEquity: usdtOut(account),
      leverage: leverage,
      fee: bpsOut(fee),
      stop: usdtOut(stop),
      stopBasis: _basis,
      reduction: reduction,
      riskLimits: limits,
    );
  }

  Future<void> _run(ReplayPerpetualRequest request) async {
    if (_pending != null) return;
    final signal = CancelableSignal();
    setState(() {
      _pending = signal;
      _error = null;
      _result = null;
    });
    try {
      final client = ref.read(pnlClientProvider);
      final result = await _request(
        signal,
        const Duration(seconds: 20),
        () => client.replayPerpetual(request, signal: signal),
      );
      if (mounted) setState(() => _result = result);
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final input = _input;
    final busy = _pending != null;
    Widget field(
      TextEditingController controller,
      String label, {
      bool time = false,
    }) => SizedBox(
      width: time ? 225 : 155,
      child: TextField(
        controller: controller,
        enabled: !busy,
        style: AppText.mono,
        textDirection: TextDirection.ltr,
        keyboardType: time
            ? TextInputType.datetime
            : const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          hintText: time ? 'YYYY-MM-DD HH:mm' : null,
        ),
        onChanged: (_) => _edit(() {}),
      ),
    );

    return Material(
      type: MaterialType.transparency,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Text(l.perpReplayTitle),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpace.md,
            children: [
              WarningBanner(l.perpReplayEstimate),
              Mono(
                '${fmtDateTime(_archiveStart)} → ${fmtDateTime(_archiveEnd)} UTC',
              ),
              Wrap(
                spacing: AppSpace.md,
                runSpacing: AppSpace.sm,
                children: [
                  field(_from, l.perpReplayFrom, time: true),
                  field(_until, l.perpReplayUntil, time: true),
                ],
              ),
              SegmentedButton<PerpetualSide>(
                segments: [
                  ButtonSegment(
                    value: PerpetualSide.PERPETUAL_SIDE_LONG,
                    label: Text(l.pnlPerpLong),
                  ),
                  ButtonSegment(
                    value: PerpetualSide.PERPETUAL_SIDE_SHORT,
                    label: Text(l.pnlPerpShort),
                  ),
                ],
                selected: {_side},
                onSelectionChanged: busy
                    ? null
                    : (v) => _edit(() => _side = v.first),
              ),
              Wrap(
                spacing: AppSpace.md,
                runSpacing: AppSpace.sm,
                children: [
                  if (!_sizeByRisk) field(_qty, l.perpReplayQuantity),
                  field(_account, l.perpReplayAccount),
                  field(_leverage, l.perpReplayLeverage),
                  field(_fee, l.perpReplayFee),
                  field(_stop, l.perpReplayStop),
                ],
              ),
              SwitchListTile(
                title: Text(l.perpRiskSize),
                contentPadding: EdgeInsets.zero,
                value: _sizeByRisk,
                onChanged: busy
                    ? null
                    : (enabled) => _edit(() {
                        _sizeByRisk = enabled;
                        if (enabled) {
                          _basis = PerpetualStopBasis.PERPETUAL_STOP_BASIS_MARK;
                        }
                      }),
              ),
              if (_sizeByRisk) ...[
                Text(l.perpRiskHelp),
                Wrap(
                  spacing: AppSpace.md,
                  runSpacing: AppSpace.sm,
                  children: [
                    field(_lossBudget, l.perpRiskBudget),
                    field(_stopFill, l.perpRiskFill),
                    field(_buffer, l.perpRiskBuffer),
                  ],
                ),
              ],
              Text(l.perpReplayBasis),
              SegmentedButton<PerpetualStopBasis>(
                segments: const [
                  ButtonSegment(
                    value: PerpetualStopBasis.PERPETUAL_STOP_BASIS_MARK,
                    label: Text('Mark'),
                  ),
                  ButtonSegment(
                    value: PerpetualStopBasis.PERPETUAL_STOP_BASIS_LAST,
                    label: Text('Last'),
                  ),
                ],
                selected: {_basis},
                onSelectionChanged: busy || _sizeByRisk
                    ? null
                    : (v) => _edit(() => _basis = v.first),
              ),
              Wrap(
                spacing: AppSpace.md,
                runSpacing: AppSpace.sm,
                children: [
                  field(_reduceAt, l.perpReplayReduceAt, time: true),
                  field(_reduceQty, l.perpReplayReduceQty),
                ],
              ),
              if (input == null) Text(l.perpReplayInputHint),
              FilledButton(
                onPressed: input == null || busy ? null : () => _run(input),
                child: Text(l.perpReplayRun),
              ),
              if (busy)
                Semantics(
                  label: l.perpReplayRunning,
                  liveRegion: true,
                  child: const LinearProgressIndicator(),
                ),
              if (_error case final error? when input != null && !busy)
                ErrorBox(error: error, onRetry: () => _run(input)),
              if (_result case final result?) _ReplayResult(result),
            ],
          ),
        ],
      ),
    );
  }

  static DateTime? _utcMinute(String value) {
    final text = value.trim();
    final parsed = DateTime.tryParse('${text}Z');
    return parsed != null && fmtDateTime(parsed) == text ? parsed : null;
  }

  static final _decimalPattern = RegExp(r'^\d{1,19}(\.\d{1,8})?$');

  static Decimal? _decimal(String value, int scale) {
    final text = value.trim();
    if (!_decimalPattern.hasMatch(text)) return null;
    final number = Decimal.parse(text);
    return number.scale <= scale ? number : null;
  }

  static Decimal? _positive(String value) {
    final number = _decimal(value, 8);
    return number != null && number > Decimal.zero ? number : null;
  }
}

class _ReplayResult extends StatefulWidget {
  const _ReplayResult(this.result);
  final ReplayPerpetualResponse result;

  @override
  State<_ReplayResult> createState() => _ReplayResultState();
}

class _ReplayResultState extends State<_ReplayResult> {
  int _visible = 25;

  @override
  Widget build(BuildContext context) {
    final result = widget.result;
    final l = L10n.of(context);
    String kind(String value) => switch (value) {
      'entry' => l.perpReplayEntry,
      'funding' => l.perpReplayNetFunding,
      'reduction' => l.perpReplayReduction,
      'stop' => l.perpReplayStopped,
      'liquidation' => l.perpReplayLiquidation,
      'horizon' => l.perpReplayHorizon,
      _ => value,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpace.md,
      children: [
        StatGrid(
          minWidth: 155,
          children: [
            for (final (label, amount) in [
              (l.perpReplayNotional, result.entryNotional),
              (l.perpReplayInitialMargin, result.initialMargin),
              (l.perpReplayBalance, result.finalBalance),
              (l.perpReplayGross, result.gross),
              (l.perpReplayFees, result.fees),
              (l.perpReplayNetFunding, result.funding),
              if (moneyValue(result.deficit) > Decimal.zero)
                (l.perpReplayDeficit, result.deficit),
            ])
              StatCard(
                label: label,
                value: Num(moneyValue(amount), unit: 'USDT'),
              ),
          ],
        ),
        if (result.hasRiskSize())
          StatGrid(
            minWidth: 155,
            children: [
              StatCard(
                label: l.perpReplayQuantity,
                value: Num(decValue(result.riskSize.qty), unit: 'BTC'),
              ),
              StatCard(
                label: l.perpRiskModeledLoss,
                value: Num(
                  moneyValue(result.riskSize.modeledLoss),
                  unit: 'USDT',
                ),
              ),
              StatCard(
                label: l.perpRiskBufferMark,
                value: Num(
                  moneyValue(result.riskSize.bufferMark),
                  unit: 'USDT',
                ),
              ),
            ],
          ),
        if (result.events.any((e) => e.stopAlsoTouched))
          WarningBanner(l.perpReplayBothTouched),
        Tooltip(
          message: result.scheduleRevision,
          child: Mono(
            '${result.policy} · ${shortHash(result.scheduleRevision, prefix: '')}',
          ),
        ),
        DataTableBox(
          minWidth: 710,
          columns: [
            'UTC',
            l.perpReplayEvent,
            l.perpReplayQuantity,
            l.perpReplayEventPrice,
            l.perpReplayGross,
            l.perpReplayFees,
            l.perpReplayNetFunding,
          ],
          rows: [
            for (final event in result.events.take(_visible))
              [
                Mono(fmtDateTime(utcMs(event.atUnixMs))),
                Text(kind(event.kind)),
                Num(decValue(event.qty)),
                Num(moneyValue(event.price)),
                Num(moneyValue(event.gross)),
                Num(moneyValue(event.fee)),
                Num(moneyValue(event.funding)),
              ],
          ],
        ),
        if (result.events.length > _visible)
          TextButton(
            onPressed: () => setState(() => _visible += 25),
            child: Text(l.perpReplayMore),
          ),
      ],
    );
  }
}
