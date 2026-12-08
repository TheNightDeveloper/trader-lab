import 'package:fixnum/fixnum.dart';
import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/tokens.dart';
import '../features/assistant/ai_agent_screen.dart';
import '../features/chart/chart_screen.dart';
import '../features/data/data_screen.dart';
import '../features/experiments/builder_screen.dart';
import '../features/home/home_screen.dart';
import '../features/experiments/queue_screen.dart';
import '../features/learning/learning_screen.dart';
import '../features/library/library_screen.dart';
import '../features/library/rule_library_screen.dart';
import '../features/market/market_screen.dart';
import '../features/paper/paper_entries.dart';
import '../features/paper/paper_journal.dart';
import '../features/paper/paper_replay.dart';
import '../features/paper/paper_screen.dart';
import '../features/pnl/pnl_screen.dart';
import '../features/reports/compare_screen.dart';
import '../features/reports/report_screen.dart';
import '../features/reports/reports_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shadow/shadow_screen.dart';
import '../features/daily_review/daily_review_screen.dart';
import '../shell/app_shell.dart';
import 'nav.dart';

/// Material fade-through between screens; instant when reduced motion is on.
Page<void> _page(BuildContext context, GoRouterState state, Widget child) => CustomTransitionPage(
  key: state.pageKey,
  transitionDuration: AppMotion.of(context, AppMotion.slow),
  reverseTransitionDuration: AppMotion.of(context, AppMotion.normal),
  transitionsBuilder: (context, animation, secondary, child) =>
      FadeThroughTransition(animation: animation, secondaryAnimation: secondary, fillColor: AppColors.bg, child: child),
  child: child,
);

GoRouter buildRouter({String initialLocation = '/'}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(path: Dest.home.path, pageBuilder: (context, state) => _page(context, state, const HomeScreen())),
        GoRoute(path: Dest.library.path, pageBuilder: (context, state) => _page(context, state, const LibraryScreen())),
        GoRoute(
          path: '/library/rules',
          pageBuilder: (context, state) =>
              _page(context, state, const RuleLibraryScreen()),
        ),
        GoRoute(
          path: '/library/rules/:id',
          redirect: (context, state) {
            final id = Int64.tryParseInt(state.pathParameters['id'] ?? '');
            return id == null || id <= Int64.ZERO ? '/library/rules' : null;
          },
          pageBuilder: (context, state) => _page(
            context,
            state,
            RuleDetailsScreen(id: Int64.parseInt(state.pathParameters['id']!)),
          ),
        ),
        GoRoute(
          path: Dest.builder.path,
          pageBuilder: (context, state) =>
              _page(context, state, BuilderScreen(algo: state.uri.queryParameters['algo'])),
        ),
        GoRoute(path: Dest.queue.path, pageBuilder: (context, state) => _page(context, state, const QueueListScreen())),
        GoRoute(
          path: '/experiments/:id/queue',
          pageBuilder: (context, state) =>
              _page(context, state, ExperimentQueueScreen(id: state.pathParameters['id']!)),
        ),
        GoRoute(path: Dest.reports.path, pageBuilder: (context, state) => _page(context, state, const ReportsScreen())),
        GoRoute(
          path: '/reports/:id',
          pageBuilder: (context, state) => _page(context, state, ReportScreen(id: state.pathParameters['id']!)),
        ),
        GoRoute(
          path: Dest.compare.path,
          pageBuilder: (context, state) => _page(
            context,
            state,
            CompareScreen(
              ids: (state.uri.queryParameters['ids'] ?? '').split(',').where((s) => s.isNotEmpty).toList(),
              composition: state.uri.queryParameters['composition'] == '1',
            ),
          ),
        ),
        GoRoute(
          path: Dest.pnl.path,
          pageBuilder: (context, state) =>
              _page(context, state, PnlScreen(reportId: state.uri.queryParameters['report'])),
        ),
        GoRoute(
          path: Dest.learning.path,
          pageBuilder: (context, state) => _page(context, state, const LearningScreen()),
        ),
        GoRoute(path: Dest.shadow.path, pageBuilder: (context, state) => _page(context, state, const ShadowScreen())),
        GoRoute(
          path: '/shadow/:id',
          redirect: (context, state) {
            final id = Int64.tryParseInt(state.pathParameters['id'] ?? '');
            return id == null || id <= Int64.ZERO ? Dest.shadow.path : null;
          },
          pageBuilder: (context, state) => _page(context, state, ShadowScreen(id: Int64.parseInt(state.pathParameters['id']!))),
        ),
        GoRoute(
          path: Dest.chart.path,
          pageBuilder: (context, state) =>
              _page(context, state, ChartScreen(report: state.uri.queryParameters['report'])),
        ),
        GoRoute(path: Dest.data.path, pageBuilder: (context, state) => _page(context, state, const DataScreen())),
        GoRoute(
          path: Dest.dailyReview.path,
          pageBuilder: (context, state) => _page(context, state, const DailyReviewScreen()),
        ),
        GoRoute(
          path: Dest.market.path,
          pageBuilder: (context, state) => _page(
            context,
            state,
            MarketScreen(ruleId: Int64.tryParseInt(state.uri.queryParameters['rule'] ?? '')),
          ),
        ),
        GoRoute(
          path: Dest.paper.path,
          pageBuilder: (context, state) => _page(
            context,
            state,
            PaperScreen(opportunityId: Int64.tryParseInt(state.uri.queryParameters['opportunity'] ?? '')),
          ),
        ),
        GoRoute(
          path: '/paper/journal',
          pageBuilder: (context, state) => _page(
            context,
            state,
            PaperJournalScreen(before: Int64.tryParseInt(state.uri.queryParameters['before'] ?? '') ?? Int64.ZERO),
          ),
        ),
        GoRoute(
          path: '/paper/plans/:hash',
          pageBuilder: (context, state) => _page(context, state, PaperPlanScreen(hash: state.pathParameters['hash']!)),
        ),
        GoRoute(
          path: '/paper/receipts/:id/replay',
          redirect: (context, state) {
            final id = Int64.tryParseInt(state.pathParameters['id'] ?? '');
            return id == null || id <= Int64.ZERO ? '/paper/journal' : null;
          },
          pageBuilder: (context, state) => _page(
            context,
            state,
            PaperReplayScreen(
              id: Int64.parseInt(state.pathParameters['id']!),
              cursor: Int64.tryParseInt(state.uri.queryParameters['cursor'] ?? '') ?? Int64.ZERO,
            ),
          ),
        ),
        GoRoute(
          path: '/paper/receipts/:id',
          redirect: (context, state) {
            final id = Int64.tryParseInt(state.pathParameters['id'] ?? '');
            return id == null || id <= Int64.ZERO ? Dest.paper.path : null;
          },
          pageBuilder: (context, state) => _page(context, state, PaperReceiptScreen(id: Int64.parseInt(state.pathParameters['id']!))),
        ),
        GoRoute(
          path: Dest.settings.path,
          pageBuilder: (context, state) => _page(context, state, const SettingsScreen()),
        ),
        GoRoute(
          path: Dest.aiAgent.path,
          pageBuilder: (context, state) => _page(context, state, const AiAgentScreen()),
        ),
      ],
    ),
  ],
);
