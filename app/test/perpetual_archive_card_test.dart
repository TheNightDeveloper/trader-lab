import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trading_lab/core/api/engine.dart';
import 'package:trading_lab/core/widgets/charts.dart';
import 'package:trading_lab/features/data/perpetual_archive_card.dart';
import 'package:trading_lab/gen/lab/v1/common.pb.dart';
import 'package:trading_lab/gen/lab/v1/data.pb.dart';
import 'package:trading_lab/gen/lab/v1/pnl.pb.dart';
import 'package:trading_lab/l10n/app_localizations.dart';
import 'package:trading_lab/l10n/lab_localizations.dart';

import 'fake_transport.dart';

void main() {
  testWidgets('loads a closed UTC month and verifies its settlement coverage', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final archive = GetPerpetualMonthResponse(
      archive: PerpetualArchive(
        id: 'archive',
        minutesPerSeries: 41760,
        fundingRates: 87,
      ),
      dailyCloses: [
        PerpetualDailyClose(
          closedAtUnixMs: Int64(
            DateTime.utc(2024, 2, 2).millisecondsSinceEpoch,
          ),
          last: Money(units: '10000000000', asset: 'USDT', scale: 8),
          mark: Money(units: '9900000000', asset: 'USDT', scale: 8),
        ),
      ],
      replayRestriction: 'سابقهٔ مارجین لازم است',
    );
    var imported = false;
    var verificationAttempts = 0;
    final funding = PerpetualFundingEvidence(
      id: 'settlements',
      settlementCount: 87,
    );
    final transport = FakeTransport({
      'GetPerpetualMonth': (input) {
        if ((input as GetPerpetualMonthRequest).month == '2024-01') {
          return GetPerpetualMonthResponse(
            archive: PerpetualArchive(id: 'january', minutesPerSeries: 44640),
            marginSchedule: PerpetualMarginSchedule(
              revision: 'historical-margin-revision',
              fromUnixMs: Int64(DateTime.utc(2024, 1).millisecondsSinceEpoch),
              untilUnixMs: Int64(DateTime.utc(2024, 2).millisecondsSinceEpoch),
              tiers: [
                PerpetualMarginTier(
                  notionalCap: Money(
                    units: '5000000000000',
                    asset: 'USDT',
                    scale: 8,
                  ),
                  maxInitialLeverage: 125,
                  maintenanceRate: Decimal(units: '4000', scale: 6),
                  marginAtCap: Money(
                    units: '20000000000',
                    asset: 'USDT',
                    scale: 8,
                  ),
                ),
              ],
            ),
          );
        }
        if (!imported) return GetPerpetualMonthResponse();
        if (verificationAttempts == 2) archive.fundingEvidence = funding;
        return archive;
      },
      'ImportPerpetualMonth': (_) {
        imported = true;
        return ImportPerpetualMonthResponse(archive: archive.archive);
      },
      'VerifyPerpetualFunding': (_) {
        if (++verificationAttempts == 1) {
          throw Exception('تاریخچه در دسترس نیست');
        }
        return VerifyPerpetualFundingResponse(fundingEvidence: funding);
      },
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [transportProvider.overrideWithValue(transport)],
        child: MaterialApp(
          localizationsDelegates: labLocalizationDelegates,
          supportedLocales: L10n.supportedLocales,
          locale: const Locale('fa'),
          home: Scaffold(
            body: SingleChildScrollView(
              child: PerpetualArchiveCard(today: DateTime.utc(2024, 3, 10)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final month = find.byType(TextField);
    final submit = find.widgetWithText(FilledButton, 'وارد کردن آرشیو');
    expect(find.text('آرشیوی برای این ماه ذخیره نشده است.'), findsOneWidget);
    expect(
      (transport.calls['GetPerpetualMonth']!.single as GetPerpetualMonthRequest)
          .month,
      '2024-02',
    );

    await tester.enterText(month, '2024-03');
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    expect(transport.calls['GetPerpetualMonth'], hasLength(1));

    await tester.enterText(month, '2024-02');
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(
      (transport.calls['ImportPerpetualMonth']!.single
              as ImportPerpetualMonthRequest)
          .month,
      '2024-02',
    );
    expect(find.text('سابقهٔ مارجین لازم است'), findsOneWidget);
    expect(find.text('41760'), findsOneWidget);
    expect(find.text('87'), findsOneWidget);
    final chart = tester.widget<EquityChart>(find.byType(EquityChart));
    expect(chart.series.map((s) => s.label), ['Last', 'Mark']);
    expect(chart.series.map((s) => s.points.single.$2), [100, 99]);
    expect(chart.series[1].dashed, isTrue);

    final verify = find.widgetWithText(
      OutlinedButton,
      'تأیید داده‌های تسویهٔ Funding',
    );
    await tester.ensureVisible(verify);
    await tester.tap(verify);
    await tester.pumpAndSettle();
    expect(find.textContaining('تاریخچه در دسترس نیست'), findsOneWidget);
    expect(find.text('تسویه‌های Funding تأییدشده'), findsNothing);
    expect(find.byType(EquityChart), findsOneWidget);

    final retry = find.text('تلاش دوباره');
    await tester.ensureVisible(retry);
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(find.text('تسویه‌های Funding تأییدشده'), findsOneWidget);
    expect(transport.calls['VerifyPerpetualFunding'], hasLength(2));
    expect(
      transport.calls['VerifyPerpetualFunding']!
          .cast<VerifyPerpetualFundingRequest>()
          .map((req) => req.archiveId),
      everyElement(archive.archive.id),
    );
    final margin = find.text('طبقات مارجین تاریخی');
    expect(margin, findsNothing);
    await tester.ensureVisible(month);
    await tester.enterText(month, '2024-01');
    await tester.pumpAndSettle();
    await tester.ensureVisible(margin);
    await tester.tap(margin);
    await tester.pumpAndSettle();
    expect(find.text('2024-01-01 → 2024-01-31 UTC'), findsOneWidget);
    expect(find.text('125×'), findsOneWidget);
    expect(find.text('0.4 %'), findsOneWidget);
    expect(find.text('200 USDT'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('replays pinned inputs and presents liquidation as an estimate', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final start = Int64(DateTime.utc(2024, 1).millisecondsSinceEpoch);
    final end = Int64(DateTime.utc(2024, 2).millisecondsSinceEpoch);
    final transport = FakeTransport({
      'GetPerpetualMonth': (_) => GetPerpetualMonthResponse(
        archive: PerpetualArchive(
          id: 'btc-january-archive',
          fromUnixMs: start,
          untilUnixMs: end,
        ),
        fundingEvidence: PerpetualFundingEvidence(
          id: 'btc-january-settlement-marks',
          settlementCount: 93,
        ),
        marginSchedule: PerpetualMarginSchedule(
          revision: 'margin-revision',
          fromUnixMs: start,
          untilUnixMs: end,
        ),
      ),
      'ReplayPerpetual': (input) => ReplayPerpetualResponse(
        scheduleRevision: 'margin-revision',
        policy: 'binance-usdm-isolated-minute/v1',
        finalBalance: Money(asset: 'USDT', units: '85000000000', scale: 8),
        riskSize: (input as ReplayPerpetualRequest).hasRiskLimits()
            ? PerpetualRiskSize(
                qty: Decimal(units: '20000000', scale: 8),
                modeledLoss: Money(
                  asset: 'USDT',
                  units: '1800000000',
                  scale: 8,
                ),
                bufferMark: Money(
                  asset: 'USDT',
                  units: '3900000000000',
                  scale: 8,
                ),
              )
            : null,
        events: [
          PerpetualReplayEvent(
            kind: 'liquidation',
            atUnixMs: start,
            stopAlsoTouched: true,
          ),
        ],
      ),
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [transportProvider.overrideWithValue(transport)],
        child: MaterialApp(
          localizationsDelegates: labLocalizationDelegates,
          supportedLocales: L10n.supportedLocales,
          locale: const Locale('fa'),
          home: Scaffold(
            body: SingleChildScrollView(
              child: PerpetualArchiveCard(today: DateTime.utc(2024, 2, 2)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final replay = find.text('بازپخش موقعیت مشتقه');
    await tester.ensureVisible(replay);
    await tester.tap(replay);
    await tester.pumpAndSettle();
    final submit = find.widgetWithText(FilledButton, 'اجرای بازپخش');
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);

    Future<void> enter(String label, String value) async {
      final field = find.widgetWithText(TextField, label);
      await tester.ensureVisible(field);
      await tester.enterText(field, value);
      await tester.pumpAndSettle();
    }

    await enter('اندازهٔ موقعیت · BTC', '0.2');
    await enter('موجودی حساب · USDT', '1000');
    await enter('حد ضرر · USDT', '40000');
    await enter('زمان خروج جزئی (اختیاری) · UTC', '2024-01-01 01:00');
    await enter('مقدار خروج · BTC', '0.3');
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    await enter('مقدار خروج · BTC', '0.1');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    final req =
        transport.calls['ReplayPerpetual']!.single as ReplayPerpetualRequest;
    expect(req.archiveId, 'btc-january-archive');
    expect(req.fundingEvidenceId, 'btc-january-settlement-marks');
    expect(req.fromUnixMs, start);
    expect(req.stopBasis, PerpetualStopBasis.PERPETUAL_STOP_BASIS_MARK);
    expect(req.reduction.qty.units, '10000000');
    expect(find.text('850 USDT'), findsOneWidget);
    expect(find.text('لیکوئیدیشن مدل‌شده'), findsOneWidget);
    expect(find.textContaining('قاعدهٔ لیکوئیدیشن بسته شد'), findsOneWidget);

    await enter('حد ضرر · USDT', '39000');
    expect(find.text('لیکوئیدیشن مدل‌شده'), findsNothing);
    expect(transport.calls['ReplayPerpetual'], hasLength(1));

    final sizing = find.text('محاسبهٔ اندازهٔ موقعیت از بودجهٔ زیان');
    await tester.ensureVisible(sizing);
    await tester.tap(sizing);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(submit).onPressed, isNull);
    await enter('بودجهٔ زیان · USDT', '20');
    await enter('خروج فرضی Last · USDT', '38800');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    final sized =
        transport.calls['ReplayPerpetual']!.last as ReplayPerpetualRequest;
    expect(sized.hasQty(), isFalse);
    expect(sized.stopBasis, PerpetualStopBasis.PERPETUAL_STOP_BASIS_MARK);
    expect(sized.riskLimits.lossBudget.units, '2000000000');
    expect(sized.riskLimits.markBuffer.units, '10000');
    expect(find.text('زیان با خروج فرضی'), findsOneWidget);
    expect(find.text('0.2 BTC'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
