import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trading_lab/core/api/engine.dart';
import 'package:trading_lab/core/widgets/charts.dart';
import 'package:trading_lab/features/data/perpetual_archive_card.dart';
import 'package:trading_lab/gen/lab/v1/common.pb.dart';
import 'package:trading_lab/gen/lab/v1/data.pb.dart';
import 'package:trading_lab/l10n/app_localizations.dart';
import 'package:trading_lab/l10n/lab_localizations.dart';

import 'fake_transport.dart';

void main() {
  testWidgets('loads a closed UTC month and displays separate prices', (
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
    final transport = FakeTransport({
      'GetPerpetualMonth': (_) =>
          imported ? archive : GetPerpetualMonthResponse(),
      'ImportPerpetualMonth': (_) {
        imported = true;
        return ImportPerpetualMonthResponse(archive: archive.archive);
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
    final submit = find.widgetWithText(FilledButton, 'واردسازی آرشیو ماه');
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
    await tester.pump(const Duration(minutes: 4));
    expect(tester.takeException(), isNull);
  });
}
