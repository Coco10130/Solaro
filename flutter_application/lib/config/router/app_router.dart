import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/pages/not_found_page.dart';
import 'package:flutter_application/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/check_compatibility_loading_page.dart';
import 'package:flutter_application/features/connect/presentation/pages/compatibility_result_page.dart';
import 'package:flutter_application/features/connect/presentation/widgets/connect_layout.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/home/presentation/pages/planetary_hours_info_page.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/personalization/presentation/pages/pages.dart';
import 'package:flutter_application/features/personalization/presentation/widget/personalization_layout.dart';
import 'package:flutter_application/opening_page.dart';
import 'package:flutter_application/core/ui/wrapper.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/secure_storage.dart';
import '../../features/chat/presentation/pages/chat_page.dart';
import '../../features/connect/presentation/pages/connect_page.dart';
import '../../features/profile/presentation/profile_page.dart';
import '../../features/void/presentation/pages/void_page.dart';

class AppRouter {
  final SecureStorage _secureStorage;

  AppRouter(this._secureStorage);

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  GoRouter? _router;

  GoRouter get router {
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
      final userData = await _secureStorage.getAuthData();
      final token = userData?['token'] as String?;
      final isAuthenticated = token?.isNotEmpty == true;

      final path = state.matchedLocation;

      final publicRoutes = {'/welcome', '/login'};
      final isPublicRoute =
          publicRoutes.contains(path) ||
          path.startsWith('/personalization') ||
          path == '/your-goals' ||
          path == '/creating-account';

      if (!isAuthenticated) {
        return isPublicRoute ? null : '/welcome';
      }

      if (publicRoutes.contains(path)) {
        return '/home';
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
      GoRoute(
        path: '/personalization',
        name: 'personalization',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: const PersonalizationLayout(),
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
        pageBuilder: (context, state) {
          final data = state.extra as CreateAccountRequestEntity;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CreatingAccountPage(data: data),
          );
        },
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
      GoRoute(
        path: '/planetary-hours-info',
        name: 'planetary-hours-info',
        pageBuilder: (context, state) {
          final String planet = state.extra as String;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: PlanetaryHoursInfoPage(planet: planet),
          );
        },
      ),
      GoRoute(
        name: 'connect-layout',
        path: '/connect-layout',
        pageBuilder: (context, state) {
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: ConnectLayout(),
          );
        },
      ),
      GoRoute(
        name: 'check-compatibility-loading',
        path: '/check-compatibility-loading',
        pageBuilder: (context, state) {
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CheckCompatibilityLoadingPage(),
          );
        },
      ),
      GoRoute(
        name: 'compatibility-result',
        path: '/compatibility-result',
        pageBuilder: (context, state) {
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CompatibilityResultPage(),
          );
        },
      ),
    ],
    errorPageBuilder: (context, state) {
      return _buildPageWithFadeTransition(
        key: state.pageKey,
        child: NotFoundPage(),
      );
    },
  );
}
