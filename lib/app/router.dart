import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/context_extensions.dart';
import '../core/widgets/lab_scaffold.dart';
import '../core/widgets/state_views.dart';
import '../features/home/home_screen.dart';
import '../features/lab2_login/lab2_screen.dart';
import '../features/lab2_login/lab2_success_screen.dart';
import '../features/lab2_login/study/lab2_study_screen.dart';
import '../features/lab3_fragments/lab3_screen.dart';
import '../features/lab3_fragments/study/lab3_study_screen.dart';
import '../features/lab4_intent/lab4_arguments.dart';
import '../features/lab4_intent/lab4_screen1.dart';
import '../features/lab4_intent/lab4_screen2.dart';
import '../features/lab4_intent/lab4_screen3.dart';
import '../features/lab4_intent/study/lab4_study_screen.dart';
import '../features/lab5_files_prefs/lab5_screen.dart';
import '../features/lab5_files_prefs/study/lab5_study_screen.dart';
import '../features/lab6_sqlite/lab6_screen.dart';
import '../features/lab6_sqlite/study/lab6_study_screen.dart';
import '../features/settings/settings_screen.dart';

/// Shared page transition: a short fade + a 4dp slide.
///
/// Android counterpart: the default Activity enter/exit animation.
CustomTransitionPage<void> _fadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    transitionsBuilder: (BuildContext context, Animation<double> animation,
        Animation<double> secondary, Widget child) {
      final CurvedAnimation curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.035),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Route table - the Flutter counterpart of the `<activity>` entries in
/// `AndroidManifest.xml`.
GoRouter buildRouter() => GoRouter(
      initialLocation: Routes.home,
      routes: <RouteBase>[
        GoRoute(
          path: Routes.home,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const HomeScreen()),
        ),
        GoRoute(
          path: Routes.settings,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const SettingsScreen()),
        ),

        // --- Lab 2 ---------------------------------------------------------
        GoRoute(
          path: Routes.lab2,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab2Screen()),
        ),
        GoRoute(
          path: Routes.lab2Success,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab2SuccessScreen()),
        ),
        GoRoute(
          path: Routes.lab2Study,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab2StudyScreen()),
        ),

        // --- Lab 3 ---------------------------------------------------------
        GoRoute(
          path: Routes.lab3,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab3Screen()),
        ),
        GoRoute(
          path: Routes.lab3Study,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab3StudyScreen()),
        ),

        // --- Lab 4 ---------------------------------------------------------
        GoRoute(
          path: Routes.lab4,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab4Screen1()),
        ),
        GoRoute(
          path: Routes.lab4Screen2,
          pageBuilder: (BuildContext c, GoRouterState s) => _fadePage(
            state: s,
            child: Lab4Screen2(
              arguments: s.extra is Lab4Arguments
                  ? s.extra! as Lab4Arguments
                  : null,
            ),
          ),
        ),
        GoRoute(
          path: Routes.lab4Screen3,
          pageBuilder: (BuildContext c, GoRouterState s) => _fadePage(
            state: s,
            child: Lab4Screen3(
              arguments: s.extra is Lab4Arguments
                  ? s.extra! as Lab4Arguments
                  : null,
            ),
          ),
        ),
        GoRoute(
          path: Routes.lab4Study,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab4StudyScreen()),
        ),

        // --- Lab 5 ---------------------------------------------------------
        GoRoute(
          path: Routes.lab5,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab5Screen()),
        ),
        GoRoute(
          path: Routes.lab5Study,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab5StudyScreen()),
        ),

        // --- Lab 6 ---------------------------------------------------------
        GoRoute(
          path: Routes.lab6,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab6Screen()),
        ),
        GoRoute(
          path: Routes.lab6Study,
          pageBuilder: (BuildContext c, GoRouterState s) =>
              _fadePage(state: s, child: const Lab6StudyScreen()),
        ),
      ],
      errorBuilder: (BuildContext context, GoRouterState state) => LabScaffold(
        title: state.uri.toString(),
        subtitle: '',
        icon: Icons.link_off,
        body: ErrorStateView(
          message: context.l10n.errorGeneric(state.uri.toString()),
          onRetry: () => context.go(Routes.home),
        ),
      ),
    );
