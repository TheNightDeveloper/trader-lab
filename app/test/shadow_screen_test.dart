import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:trading_lab/core/api/engine.dart';
import 'package:trading_lab/features/shadow/shadow_screen.dart';
import 'package:trading_lab/gen/lab/v1/shadow.pb.dart';
import 'package:trading_lab/l10n/app_localizations.dart';
import 'package:trading_lab/l10n/lab_localizations.dart';
import 'package:trading_lab/main.dart' show breakpoints;

import 'fake_transport.dart';

Future<void> mountShadow(
  WidgetTester tester,
  FakeTransport transport, {
  Int64? id,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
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
        home: Scaffold(body: ShadowScreen(id: id)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a settled deployment fetches again only when refreshed', (
    tester,
  ) async {
    final deployment = ShadowDeployment(
      id: Int64(1),
      state: ShadowState.SHADOW_STATE_COMPLETE,
    );
    final transport = FakeTransport({
      'GetShadowSnapshot': (_) => GetShadowSnapshotResponse(
        selected: deployment,
        deployments: [deployment],
        sampledHours: 168,
        resultsUnavailable: 'نسخهٔ ثبت‌شدهٔ موتور لازم است',
      ),
    });
    await mountShadow(tester, transport, id: deployment.id);
    expect(find.text('نسخهٔ ثبت‌شدهٔ موتور لازم است'), findsOneWidget);
    await tester.pump(const Duration(seconds: 25));
    expect(transport.calls['GetShadowSnapshot'], hasLength(1));
    await tester.tap(find.byIcon(Icons.refresh_rounded));
    await tester.pumpAndSettle();
    expect(transport.calls['GetShadowSnapshot'], hasLength(2));
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('a Shadow confirmation expires while the dialog is open', (
    tester,
  ) async {
    final time = Int64(1780000000000);
    final deployment = ShadowDeployment(
      id: Int64(1),
      state: ShadowState.SHADOW_STATE_ACTIVE,
    );
    final transport = FakeTransport({
      'GetShadowSnapshot': (_) => GetShadowSnapshotResponse(
        selected: deployment,
        deployments: [deployment],
        serverTimeUnixMs: time,
        observations: [
          ShadowObservation(
            id: Int64(2),
            decisionAtUnixMs: time + Int64(5000),
            userDecision: ShadowUserDecision.SHADOW_USER_DECISION_OPEN,
          ),
        ],
      ),
    });
    await mountShadow(tester, transport, id: deployment.id);
    final allow = find.widgetWithText(
      FilledButton,
      'اجازهٔ ورود در مسیر کاربر',
    );
    await tester.ensureVisible(allow);
    await tester.tap(allow);
    await tester.pumpAndSettle();
    final confirm = find.widgetWithText(FilledButton, 'تأیید');
    expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
    await tester.pump(const Duration(seconds: 5));
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    expect(transport.calls['SetShadowUserDecision'], isNull);
    await tester.tap(find.widgetWithText(TextButton, 'انصراف'));
    await tester.pumpAndSettle();
    expect(find.text('مهلت بسته شد؛ بدون تصمیم'), findsOneWidget);

    await tester.pump(const Duration(seconds: 12));
    await tester.pump();
    expect(transport.calls['GetShadowSnapshot']!.length, greaterThan(1));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 12));
  });
}
