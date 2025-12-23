import 'package:flutter/material.dart';
import 'package:flutter_application/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/personalization/presentation/pages/pages.dart';
import 'package:flutter_application/features/personalization/presentation/providers/personalization_flow_provider_.dart';
import 'package:flutter_application/features/personalization/presentation/widget/layout.dart';
import 'package:flutter_application/features/void/presentation/pages/void_page.dart';
import 'package:flutter_application/opening_page.dart';
import 'package:flutter_application/core/ui/wrapper.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/secure_storage.dart';
import '../../features/chat/presentation/pages/chat_page.dart';
import '../../features/connect/presentation/pages/connect_page.dart';
import '../../features/profile/presentation/profile_page.dart';

class AppRouter {
  final SecureStorage _secureStorage;

  AppRouter(this._secureStorage);

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  GoRouter? _router;

  GoRouter get router {
    // Return existing instance if already created
    _router ??= _createRouter();
    return _router!;
  }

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

  GoRouter _createRouter() => GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/welcome',
    redirect: (context, state) async {
      final userData = await _secureStorage.getData();
      final token = userData['token'];
      final isAuthenticated = token != null && token.isNotEmpty;

      final currentPath = state.matchedLocation;
      final isOnWelcome = currentPath == '/welcome';
      final isOnLogin = currentPath == '/login';
      final isOnPersonalization =
          currentPath.startsWith('/personalization') ||
          currentPath == '/your-goals' ||
          currentPath == '/creating-account';

      // If authenticated and on welcome/login, redirect to home
      if (isAuthenticated && (isOnWelcome || isOnLogin)) {
        return '/home';
      }

      // If not authenticated and trying to access protected routes
      if (!isAuthenticated &&
          !isOnWelcome &&
          !isOnLogin &&
          !isOnPersonalization) {
        return '/welcome';
      }

      return null;
    },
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
          GoRoute(
            path: '/creating-account',
            name: 'creating-account',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const CreatingAccountPage(),
            ),
          ),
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
          GoRoute(
            path: '/connect',
            name: 'connect',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ConnectPage(),
            ),
          ),
          GoRoute(
            path: '/chat',
            name: 'chat',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ChatPage()),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfilePage(),
            ),
          ),
        ],
      ),
    ],
  );
}
