import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:trading_lab/core/api/engine.dart';
import 'package:trading_lab/features/pnl/pnl_screen.dart';
import 'package:trading_lab/gen/lab/v1/common.pb.dart';
import 'package:trading_lab/gen/lab/v1/pnl.pb.dart';
import 'package:trading_lab/l10n/app_localizations.dart';
import 'package:trading_lab/l10n/lab_localizations.dart';
import 'package:trading_lab/main.dart' show breakpoints;

import 'fake_transport.dart';

void main() {
  testWidgets(
    'short scenario sends exact inputs and clears results on invalid edits',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      final transport = FakeTransport({
        'CalculatePerpetual': (_) => CalculatePerpetualResponse(
          net: Money(units: '1081000000', scale: 8, asset: 'USDT'),
        ),
      });
      await tester.pumpWidget(
        ProviderScope(
          overrides: [transportProvider.overrideWithValue(transport)],
          child: MaterialApp(
            localizationsDelegates: labLocalizationDelegates,
            supportedLocales: L10n.supportedLocales,
            locale: const Locale('fa'),
            builder: (context, child) => ResponsiveBreakpoints.builder(
              child: child!,
              breakpoints: breakpoints,
            ),
            home: const Scaffold(body: PnlScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('قرارداد دائمی'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('فروش (Short)'));
      final fields = find.byType(TextField);
      for (final (index, value) in [
        '100',
        '90',
        '1.00000001',
        '500',
        '2',
        '10',
        '1',
      ].indexed) {
        await tester.ensureVisible(fields.at(index));
        await tester.enterText(fields.at(index), value);
      }
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final request =
          transport.calls['CalculatePerpetual']!.single
              as CalculatePerpetualRequest;
      expect(request.side, PerpetualSide.PERPETUAL_SIDE_SHORT);
      expect(request.qty.units, '100000001');
      expect(request.leverage, 2);
      expect(request.funding.units, '100000000');
      await tester.ensureVisible(find.text('بازده روی ارزش حساب'));
      expect(find.text('بازده روی مارجین'), findsOneWidget);
      await tester.ensureVisible(fields.at(4));
      await tester.enterText(fields.at(4), '0');
      await tester.pumpAndSettle();
      expect(find.text('بازده روی مارجین'), findsNothing);
      expect(transport.calls['CalculatePerpetual'], hasLength(1));
      expect(tester.takeException(), isNull);
    },
  );
}
