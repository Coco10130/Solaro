import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/pages/not_found_page.dart';
import 'package:flutter_application/core/presentation/pages/wrapper.dart';
import 'package:flutter_application/features/auth/presentation/pages/auth_layout.dart';
import 'package:flutter_application/features/auth/presentation/pages/forgot_password.dart';
import 'package:flutter_application/core/presentation/pages/welcome_page.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_layout.dart';
import 'package:flutter_application/features/settings/presentation/pages/settings_page.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/secure_storage.dart';
import '../../features/explore/presentation/pages/explore_page.dart';
import '../../features/forecast/presentation/pages/forecast_page.dart';
import '../../features/match/presentation/pages/match_page.dart';
import '../../features/personalization/domain/entity/user_details_entity.dart';
import '../../features/personalization/presentation/pages/create_user_details.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/report/presentation/pages/report_page.dart';

class AppRouter {
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  final SecureStorage _secureStorage = SecureStorage();
  bool _hasInitializedAuth = false;

  late final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/welcome',
    redirect: _handleRedirect,
    routes: _buildRoutes(),
    errorPageBuilder: _buildErrorPage,
  );

  // Add logout method
  void logout() {
    router.go('/welcome');
  }

  Future<String?> _handleRedirect(
    BuildContext context,
    GoRouterState state,
  ) async {
    if (_hasInitializedAuth && state.matchedLocation == state.uri.toString()) {
      return null;
    }

    final isAuthenticated = await _checkAuthentication();
    final isGoingToAuth = _isAuthRoute(state.matchedLocation);
    final isGoingToPersonalization =
        state.matchedLocation == '/personalization';

    _hasInitializedAuth = true;

    // If not authenticated and not going to auth pages, redirect to welcome
    if (!isAuthenticated && !isGoingToAuth) return '/welcome';

    // If authenticated, check for user details
    if (isAuthenticated) {
      final hasUserDetails = await _checkUserDetails();

      // If no user details and not already going to personalization, redirect there
      if (!hasUserDetails && !isGoingToPersonalization) {
        return '/personalization';
      }

      // If has user details but going to auth pages, redirect to home
      if (hasUserDetails && isGoingToAuth) {
        return '/home';
      }
    }

    return null;
  }

  Future<bool> _checkAuthentication() async {
    final tokenData = await _secureStorage.getTokenData();
    return tokenData?.accessToken?.isNotEmpty ?? false;
  }

  Future<bool> _checkUserDetails() async {
    // TODO: Implement your logic to check if user has completed personalization
    // This could be checking for user profile data, birth details, etc.
    // Example:
    // final userData = await _secureStorage.getUserData();
    // return userData?.name?.isNotEmpty ?? false;

    // For now, returning true - replace with your actual check
    return true;
  }

  bool _isAuthRoute(String location) {
    return location == '/welcome' ||
        location == '/auth-layout' ||
        location == '/forgot-password';
  }

  List<RouteBase> _buildRoutes() {
    return [
      GoRoute(
        path: '/auth-layout',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: AuthLayout(),
          );
        },
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: ForgotPassword(),
          );
        },
      ),
      GoRoute(
        path: '/welcome',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: WelcomePage(),
          );
        },
      ),

      // Add personalization route outside of ShellRoute
      GoRoute(
        path: '/personalization',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: PersonalizationLayout(),
          );
        },
      ),

      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => Wrapper(child: child),
        routes: [
          GoRoute(
            path: '/home',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: HomePage(),
              );
            },
          ),
          GoRoute(
            path: '/forecast',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: ForecastPage(),
              );
            },
          ),
          GoRoute(
            path: '/report',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: ReportPage(),
              );
            },
          ),
          GoRoute(
            path: '/match',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: MatchPage(),
              );
            },
          ),
          GoRoute(
            path: '/explore',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: ExplorePage(),
              );
            },
          ),
        ],
      ),

      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: ProfilePage(),
          );
        },
      ),

      GoRoute(
        path: '/create-user-details',
        pageBuilder: (context, state) {
          final userDetails = state.extra as UserDetailsEntity;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CreateUserDetails(userDetails: userDetails),
          );
        },
      ),

      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) {
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: SettingsPage(),
          );
        },
      ),
    ];
  }

  static Page _buildErrorPage(BuildContext context, GoRouterState state) {
    return _buildPageWithSlideTransition(
      key: state.pageKey,
      child: const NotFoundPage(),
    );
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

  static CustomTransitionPage _buildPageWithSlideTransition({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }
}
