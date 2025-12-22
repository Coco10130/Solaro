// lib/config/routes/app_router.dart

import 'package:flutter/material.dart';
import 'package:flutter_application/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_application/features/chat/presentation/pages/chat_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/connect_page.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/pages.dart';
import 'package:flutter_application/features/personalization/presentation/providers/personalization_flow_provider_.dart';
import 'package:flutter_application/features/personalization/presentation/widget/layout.dart';
import 'package:flutter_application/features/profile/presentation/profile_page.dart';
import 'package:flutter_application/features/void/presentation/void_page.dart';
import 'package:flutter_application/opening_page.dart';
import 'package:flutter_application/core/ui/wrapper.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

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
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/welcome',
    routes: [
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: const OpeningPage(),
        ),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: const LoginPage(),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            PersonalizationFlowProvider(totalPages: 11, child: child),
        routes: [
          GoRoute(
            path: '/personalization',
            name: 'personalization',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const Layout(),
            ),
          ),
          GoRoute(
            path: '/your-goals',
            name: 'your-goals',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const YourGoalsPage(),
            ),
          ),
          // GoRoute(
          //   path: '/creating-account',
          //   name: 'creating-account',
          //   pageBuilder: (context, state) => _buildPageWithFadeTransition(
          //     key: state.pageKey,
          //     child: const CreatingAccountPage(),
          //   ),
          // ),
        ],
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => Wrapper(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const HomePage()),
          ),
          GoRoute(
            path: '/void',
            name: 'void',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const VoidPage()),
          ),
          // GoRoute(
          //   path: '/connect',
          //   name: 'connect',
          //   pageBuilder: (context, state) => NoTransitionPage(
          //     key: state.pageKey,
          //     child: const ConnectPage(),
          //   ),
          // ),
          // GoRoute(
          //   path: '/chat',
          //   name: 'chat',
          //   pageBuilder: (context, state) =>
          //       NoTransitionPage(key: state.pageKey, child: const ChatPage()),
          // ),
          // GoRoute(
          //   path: '/profile',
          //   name: 'profile',
          //   pageBuilder: (context, state) => NoTransitionPage(
          //     key: state.pageKey,
          //     child: const ProfilePage(),
          //   ),
          // ),
        ],
      ),
    ],
  );
}
