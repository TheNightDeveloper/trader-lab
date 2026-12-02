import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trading_lab/core/api/engine.dart';
import 'package:trading_lab/features/market/opportunity_assistant.dart';
import 'package:trading_lab/gen/lab/v1/account.pb.dart';
import 'package:trading_lab/gen/lab/v1/assistant.pb.dart';
import 'package:trading_lab/gen/lab/v1/common.pb.dart';
import 'package:trading_lab/gen/lab/v1/paper.pb.dart';
import 'package:trading_lab/gen/lab/v1/workspace.pb.dart';
import 'package:trading_lab/l10n/app_localizations.dart';
import 'package:trading_lab/l10n/lab_localizations.dart';

import 'fake_transport.dart';

void main() {
  testWidgets(
    'opportunity proposal opens an engine preview for separate review',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      final id = Int64(3);
      final account = AccountRef(accountId: 'paper');
      var rejected = true;
      final transport = FakeTransport({
        'ExplainOpportunity': (_) => ExplainOpportunityResponse(
          focus: ExplanationFocus.EXPLANATION_FOCUS_RULE,
          referenceClose: Money(asset: 'USDT', units: '100'),
          paperStop: Money(asset: 'USDT', units: '90'),
          paperTakeProfit: Money(asset: 'USDT', units: '120'),
        ),
        'GetPaperAccount': (_) => GetPaperAccountResponse(
          paperAccount: PaperAccount(
            snapshot: AccountSnapshot(account: account),
          ),
        ),
        'PreviewPaperPlan': (_) => rejected
            ? PreviewPaperPlanResponse(
                restriction: PaperRestriction(detail: 'سقف ریسک پر است'),
              )
            : PreviewPaperPlanResponse(
                plan: PaperPlan(planHash: 'review-hash'),
              ),
      });
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              body: ListView(
                children: [
                  OpportunityAssistant(
                    opportunityId: id,
                    connected: true,
                    current: true,
                  ),
                ],
              ),
            ),
          ),
          GoRoute(
            path: '/paper/plans/:hash',
            builder: (_, state) =>
                Scaffold(body: Text(state.pathParameters['hash']!)),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [transportProvider.overrideWithValue(transport)],
          child: MaterialApp.router(
            locale: const Locale('fa'),
            supportedLocales: L10n.supportedLocales,
            localizationsDelegates: labLocalizationDelegates,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('دریافت توضیح'));
      await tester.pumpAndSettle();
      expect(find.text('پیشنهاد پیش‌نمایش Paper'), findsOneWidget);
      expect(transport.calls['PreviewPaperPlan'], isNull);

      final action = find.text('ساخت پیش‌نمایش Paper');
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text('سقف ریسک پر است'), findsOneWidget);
      final input =
          transport.calls['PreviewPaperPlan']!.single
              as PreviewPaperPlanRequest;
      expect(input.account, account);
      expect(input.opportunityId, id);
      expect(input.useSignalRange, isTrue);
      expect(input.hasStop(), isFalse);
      expect(input.hasTakeProfit(), isFalse);

      rejected = false;
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text('review-hash'), findsOneWidget);
      expect(transport.calls['ConfirmPaperPlan'], isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 18));
    },
  );
}
