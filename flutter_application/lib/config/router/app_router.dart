import 'package:flutter/material.dart';
import 'package:flutter_application/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/creating_account_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/your_goals_page.dart';
import 'package:flutter_application/features/personalization/presentation/widget/layout.dart';
import 'package:flutter_application/opening_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static CustomTransitionPage _buildPageWithFadeTransition({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static final GoRouter router = GoRouter(
    initialLocation: '/welcome',
    routes: [
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: OpeningPage(),
        ),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: LoginPage(),
        ),
      ),
      GoRoute(
        path: '/personalization',
        name: 'personalization',
        pageBuilder: (context, state) =>
            _buildPageWithFadeTransition(key: state.pageKey, child: Layout()),
      ),
      GoRoute(
        path: '/your-goals',
        name: 'your-goals',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: YourGoalsPage(),
        ),
      ),
      GoRoute(
        path: '/creating-account',
        name: 'creating-account',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: CreatingAccountPage(),
        ),
      ),
    ],
  );
}
