part of 'pnl_screen.dart';

class _PerpCalc extends ConsumerStatefulWidget {
  const _PerpCalc();

  @override
  ConsumerState<_PerpCalc> createState() => _PerpCalcState();
}

class _PerpCalcState extends ConsumerState<_PerpCalc> with _Debounce {
  final _entry = TextEditingController();
  final _exit = TextEditingController();
  final _qty = TextEditingController();
  final _account = TextEditingController();
  final _leverage = TextEditingController();
  final _fee = TextEditingController(text: '0');
  final _funding = TextEditingController(text: '0');
  final _openedOn = TextEditingController();
  final _mark = TextEditingController();
  final _isolatedFunding = TextEditingController(text: '0');
  bool _checkMark = false;
  PerpetualSide _side = PerpetualSide.PERPETUAL_SIDE_LONG;
  CalculatePerpetualResponse? _result;
  Object? _error;
  bool _loading = false;

  int? get _leverageValue {
    final value = int.tryParse(_leverage.text.trim(), radix: 10);
    return value != null && value > 0 && value <= 2147483647 ? value : null;
  }

  bool _isFunding(String text) =>
      _num.hasMatch(text.trim().replaceFirst(RegExp(r'^-'), ''));

  bool _isDate(String text) => parseDate(text) != null;

  bool get _markReady =>
      _checkMark &&
      _isDate(_openedOn.text) &&
      _isPos(_mark.text) &&
      _isFunding(_isolatedFunding.text);

  @override
  void dispose() {
    for (final controller in [
      _entry,
      _exit,
      _qty,
      _account,
      _leverage,
      _fee,
      _funding,
      _openedOn,
      _mark,
      _isolatedFunding,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _changed() {
    setState(() {
      _result = null;
      _error = null;
      _loading = false;
    });
    debounce(_calculate);
  }

  Future<void> _calculate() async {
    final ticket = beginRequest();
    final leverage = _leverageValue;
    if (leverage == null ||
        ![_entry, _exit, _qty, _account].every((field) => _isPos(field.text)) ||
        !_isBps(_fee.text) ||
        !_isFunding(_funding.text)) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    Decimal value(TextEditingController field) =>
        Decimal.parse(field.text.trim());
    try {
      final result = await ref
          .read(pnlClientProvider)
          .calculatePerpetual(
            CalculatePerpetualRequest(
              side: _side,
              entry: usdtOut(value(_entry)),
              exit: usdtOut(value(_exit)),
              qty: decOut(value(_qty), 8),
              accountEquity: usdtOut(value(_account)),
              leverage: leverage,
              fee: bpsOut(value(_fee)),
              funding: usdtOut(value(_funding)),
              markScenario: _markReady
                  ? PerpetualMarkScenario(
                      openedOnUtc: _openedOn.text.trim(),
                      mark: usdtOut(value(_mark)),
                      isolatedFunding: usdtOut(value(_isolatedFunding)),
                    )
                  : null,
            ),
            signal: ticket.signal,
          );
      if (mounted && requests.isCurrent(ticket)) {
        setState(() => _result = result);
      }
    } catch (error) {
      if (mounted && requests.isCurrent(ticket)) setState(() => _error = error);
    } finally {
      if (mounted && requests.isCurrent(ticket)) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final inputs = SectionCard(
      title: l.pnlTradeInputs,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.md,
        children: [
          WarningBanner(l.pnlPerpNote, icon: Icons.info_outline_rounded),
          LabChoiceChips<PerpetualSide>(
            options: [
              (PerpetualSide.PERPETUAL_SIDE_LONG, l.pnlPerpLong),
              (PerpetualSide.PERPETUAL_SIDE_SHORT, l.pnlPerpShort),
            ],
            selected: {_side},
            onChanged: (s) {
              _side = s.first;
              _changed();
            },
          ),
          _CalcField(
            l.pnlEntry,
            _entry,
            _isPos,
            l.errPositive,
            _changed,
            suffix: 'USDT',
          ),
          _CalcField(
            l.pnlExit,
            _exit,
            _isPos,
            l.errPositive,
            _changed,
            suffix: 'USDT',
          ),
          _CalcField(l.pnlPerpQty, _qty, _isPos, l.errPositive, _changed),
          _CalcField(
            l.pnlPerpAccount,
            _account,
            _isPos,
            l.errPositive,
            _changed,
            suffix: 'USDT',
          ),
          _CalcField(
            l.pnlPerpLeverage,
            _leverage,
            (_) => _leverageValue != null,
            l.pnlPerpLeverageError,
            _changed,
            suffix: '×',
          ),
          _CalcField(
            l.newFeeBps,
            _fee,
            _isBps,
            l.errBps,
            _changed,
            suffix: l.bps,
          ),
          _CalcField(
            l.pnlPerpFunding,
            _funding,
            _isFunding,
            l.pnlPerpFundingError,
            _changed,
            suffix: 'USDT',
            help: l.pnlPerpFundingHelp,
          ),
          Material(
            type: MaterialType.transparency,
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.pnlPerpCheckMark),
              value: _checkMark,
              onChanged: (value) {
                _checkMark = value;
                _changed();
              },
            ),
          ),
          if (_checkMark) ...[
            Text(l.pnlPerpMarkScope, style: AppText.caption),
            _CalcField(
              l.pnlPerpOpenedOn,
              _openedOn,
              _isDate,
              l.pnlPerpOpenedOnError,
              _changed,
            ),
            _CalcField(
              l.pnlPerpMark,
              _mark,
              _isPos,
              l.errPositive,
              _changed,
              suffix: 'USDT',
            ),
            _CalcField(
              l.pnlPerpIsolatedFunding,
              _isolatedFunding,
              _isFunding,
              l.pnlPerpFundingError,
              _changed,
              suffix: 'USDT',
            ),
          ],
        ],
      ),
    );
    final r = _result;
    return _CalcLayout(
      inputs: inputs,
      output: _error != null
          ? ErrorBox(error: _error!, onRetry: _calculate)
          : r == null
          ? _CalculationStatus(
              loading: _loading,
              message: _loading ? l.pnlCalculating : l.pnlCheckInputs,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.md,
              children: [
                StatGrid(
                  minWidth: 160,
                  children: [
                    StatCard(
                      label: l.pnlNet,
                      value: moneyNum(r.net, digits: 8),
                    ),
                    StatCard(
                      label: l.pnlPerpNotional,
                      value: moneyNum(
                        r.entryNotional,
                        signed: false,
                        digits: 8,
                      ),
                    ),
                    StatCard(
                      label: l.pnlPerpMargin,
                      value: moneyNum(
                        r.initialMargin,
                        signed: false,
                        digits: 8,
                      ),
                    ),
                    StatCard(
                      label: l.tradeGross,
                      value: moneyNum(r.gross, digits: 8),
                    ),
                    StatCard(
                      label: l.pnlPerpFees,
                      value: moneyNum(r.fees, signed: false, digits: 8),
                    ),
                    StatCard(
                      label: l.pnlPerpFunding,
                      value: moneyNum(r.funding, digits: 8),
                    ),
                    StatCard(
                      label: l.pnlPerpMarginRoi,
                      value: Num(
                        fractionToPct(r.marginRoi),
                        signed: true,
                        fractionDigits: 2,
                        unit: '%',
                      ),
                    ),
                    StatCard(
                      label: l.pnlPerpAccountReturn,
                      value: Num(
                        fractionToPct(r.accountReturn),
                        signed: true,
                        fractionDigits: 2,
                        unit: '%',
                      ),
                    ),
                  ],
                ),
                if (_checkMark)
                  _PerpMarkResult(
                    assessment: r.hasMarkAssessment() ? r.markAssessment : null,
                    ready: _markReady,
                  ),
              ],
            ),
    );
  }
}

class _PerpMarkResult extends StatelessWidget {
  const _PerpMarkResult({required this.assessment, required this.ready});

  final PerpetualMarkAssessment? assessment;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final value = assessment;
    return SectionCard(
      title: l.pnlPerpMarkResult,
      child: value == null
          ? Text(ready ? l.pnlPerpMarkUnavailable : l.pnlPerpMarkInputs)
          : value.unavailableReason.isNotEmpty
          ? WarningBanner(value.unavailableReason)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.md,
              children: [
                if (value.triggered)
                  WarningBanner(l.pnlPerpMarkTriggered)
                else
                  Text(l.pnlPerpMarkWithinMargin),
                StatGrid(
                  minWidth: 160,
                  children: [
                    StatCard(
                      label: l.pnlPerpTriggerMark,
                      value: value.hasTriggerMark()
                          ? moneyNum(
                              value.triggerMark,
                              signed: false,
                              digits: 8,
                            )
                          : Text(l.pnlPerpNoTriggerMark),
                    ),
                    StatCard(
                      label: l.pnlPerpMarkCollateral,
                      value: moneyNum(value.collateral, digits: 8),
                    ),
                    StatCard(
                      label: l.pnlPerpMarkEquity,
                      value: moneyNum(value.equityAtMark, digits: 8),
                    ),
                    StatCard(
                      label: l.perpMarginMaintenanceAtMark,
                      value: moneyNum(
                        value.maintenanceMargin,
                        signed: false,
                        digits: 8,
                      ),
                    ),
                    StatCard(
                      label: l.pnlPerpFreeAfterOpen,
                      value: moneyNum(
                        value.freeAfterOpen,
                        signed: false,
                        digits: 8,
                      ),
                    ),
                  ],
                ),
                Tooltip(
                  message: '${value.policy}\n${value.scheduleRevision}',
                  child: Mono(shortHash(value.scheduleRevision, prefix: '')),
                ),
              ],
            ),
    );
  }
}
