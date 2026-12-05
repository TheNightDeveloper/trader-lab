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
    'short scenario keeps exit P&L and optional Mark assessment separate',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      final transport = FakeTransport({
        'CalculatePerpetual': (req) => CalculatePerpetualResponse(
          net: Money(units: '1081000000', scale: 8, asset: 'USDT'),
          markAssessment: (req as CalculatePerpetualRequest).hasMarkScenario()
              ? PerpetualMarkAssessment(
                  triggered: true,
                  triggerMark: Money(
                    units: '14940239044',
                    scale: 8,
                    asset: 'USDT',
                  ),
                )
              : null,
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
      expect(request.hasMarkScenario(), isFalse);
      await tester.ensureVisible(find.text('بازده روی ارزش حساب'));
      expect(find.text('بازده نسبت به مارجین اولیه'), findsOneWidget);
      await tester.ensureVisible(fields.at(4));
      await tester.enterText(fields.at(4), '0');
      await tester.pumpAndSettle();
      expect(find.text('بازده نسبت به مارجین اولیه'), findsNothing);
      expect(transport.calls['CalculatePerpetual'], hasLength(1));

      await tester.enterText(fields.at(4), '2');
      final toggle = find.widgetWithText(
        SwitchListTile,
        'ارزیابی مارجین با Mark',
      );
      await tester.ensureVisible(toggle);
      await tester.tap(toggle);
      await tester.pump();
      for (final (offset, value) in ['2024-01-15', '151.25', '-0.25'].indexed) {
        await tester.ensureVisible(fields.at(7 + offset));
        await tester.enterText(fields.at(7 + offset), value);
      }
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final assessed =
          transport.calls['CalculatePerpetual']!.last
              as CalculatePerpetualRequest;
      expect(assessed.funding.units, '100000000');
      expect(assessed.markScenario.openedOnUtc, '2024-01-15');
      expect(assessed.markScenario.mark.units, '15125000000');
      expect(assessed.markScenario.isolatedFunding.units, '-25000000');
      expect(
        find.text(
          'در Mark واردشده، ارزش خالص موقعیت به مارجین نگهداری رسیده یا از آن کمتر است.',
        ),
        findsOneWidget,
      );
      expect(find.text('149.40239044 USDT'), findsOneWidget);

      await tester.ensureVisible(fields.at(8));
      await tester.enterText(fields.at(8), '0');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final withoutMark =
          transport.calls['CalculatePerpetual']!.last
              as CalculatePerpetualRequest;
      expect(withoutMark.hasMarkScenario(), isFalse);
      expect(find.text('بازده نسبت به مارجین اولیه'), findsOneWidget);
      expect(find.text('149.40239044 USDT'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
