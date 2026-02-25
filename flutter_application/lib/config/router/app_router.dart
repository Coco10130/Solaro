import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/presentation/pages/not_found_page.dart';
import 'package:flutter_application/core/presentation/pages/wrapper.dart';
import 'package:flutter_application/core/utils/navigation_utils.dart';
import 'package:flutter_application/features/auth/presentation/pages/auth_layout.dart';
import 'package:flutter_application/features/auth/presentation/pages/forgot_password.dart';
import 'package:flutter_application/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_layout.dart';
import 'package:flutter_application/features/settings/presentation/pages/display_page.dart';
import 'package:flutter_application/features/settings/presentation/pages/settings_page.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/secure_storage.dart';
import '../../features/auth/domain/usecases/get_current_user_use_case.dart';
import '../../features/explore/presentation/pages/explore_page.dart';
import '../../features/forecast/presentation/pages/forecast_page.dart';
import '../../features/match/domain/entity/match_entity.dart';
import '../../features/match/domain/entity/match_response_entity.dart';
import '../../features/match/presentation/pages/match_loading_page.dart';
import '../../features/match/presentation/pages/match_page.dart';
import '../../features/match/presentation/pages/match_result_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_layout.dart';
import '../../features/personalization/domain/entity/user_details_entity.dart';
import '../../features/personalization/presentation/pages/create_user_details.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/report/domain/entity/ascendant_response_entity.dart';
import '../../features/report/domain/entity/saved_matches_response_entity.dart';
import '../../features/report/presentation/pages/all_houses_page.dart';
import '../../features/report/presentation/pages/report_page.dart';
import '../../features/report/presentation/pages/saved_match_detail_page.dart';

class AppRouter {
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  final SecureStorage _secureStorage = SecureStorage();
  bool _hasInitializedAuth = false;

  late final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/onboarding',
    redirect: _handleRedirect,
    routes: _buildRoutes(),
    errorPageBuilder: _buildErrorPage,
  );

  // Add logout method
  void logout() {
    router.go('/onboarding');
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

    _hasInitializedAuth = true;

    if (isAuthenticated && isGoingToAuth) {
      final hasUserData = await _checkUserData();
      if (!hasUserData) {
        return '/personalization';
      }
      return '/home';
    }

    if (!isAuthenticated && !isGoingToAuth) {
      return '/onboarding';
    }
    return null;
  }

  Future<bool> _checkUserData() async {
    final result = await getIt<GetCurrentUserUseCase>().call();
    return result.fold(
      (failure) {
        return false;
      },
      (userEntity) {
        return userEntity.userDetails != null;
      },
    );
  }

  Future<bool> _checkAuthentication() async {
    final tokenData = await _secureStorage.getTokenData();
    return tokenData?.accessToken?.isNotEmpty ?? false;
  }

  bool _isAuthRoute(String location) {
    return location == '/onboarding' ||
        location == '/auth-layout' ||
        location == '/forgot-password';
  }

  List<RouteBase> _buildRoutes() {
    return [
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithFadeTransition(
            key: state.pageKey,
            child: const OnboardingLayout(),
          );
        },
      ),

      GoRoute(
        path: '/auth-layout',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: AuthLayout(),
          );
        },
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: ForgotPassword(),
          );
        },
      ),
      GoRoute(
        path: '/welcome',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: WelcomePage(),
          );
        },
      ),

      // Add personalization route outside of ShellRoute
      GoRoute(
        path: '/personalization',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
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
              return NavigationUtils.buildPageWithFadeTransition(
                key: state.pageKey,
                child: HomePage(),
              );
            },
          ),
          GoRoute(
            path: '/forecast',
            pageBuilder: (context, state) {
              return NavigationUtils.buildPageWithFadeTransition(
                key: state.pageKey,
                child: ForecastPage(),
              );
            },
          ),
          GoRoute(
            path: '/report',
            pageBuilder: (context, state) {
              return NavigationUtils.buildPageWithFadeTransition(
                key: state.pageKey,
                child: ReportPage(),
              );
            },
          ),
          GoRoute(
            path: '/match',
            pageBuilder: (context, state) {
              return NavigationUtils.buildPageWithFadeTransition(
                key: state.pageKey,
                child: MatchPage(),
              );
            },
          ),
          GoRoute(
            path: '/explore',
            pageBuilder: (context, state) {
              return NavigationUtils.buildPageWithFadeTransition(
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
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: ProfilePage(),
          );
        },
      ),

      GoRoute(
        path: '/create-user-details',
        pageBuilder: (context, state) {
          final userDetails = state.extra as UserDetailsEntity;
          return NavigationUtils.buildPageWithFadeTransition(
            key: state.pageKey,
            child: CreateUserDetails(userDetails: userDetails),
          );
        },
      ),

      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithFadeTransition(
            key: state.pageKey,
            child: SettingsPage(),
          );
        },
      ),

      GoRoute(
        path: '/all-house',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: AllHousesPage(item: state.extra as AscendantResponseEntity),
          );
        },
      ),

      GoRoute(
        path: '/match-loading',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: MatchLoadingPage(matchEntity: state.extra as MatchEntity),
          );
        },
      ),

      GoRoute(
        path: '/match-result',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithFadeTransition(
            key: state.pageKey,
            child: MatchResultPage(
              matchResponseEntity: state.extra as MatchResponseEntity,
            ),
          );
        },
      ),

      GoRoute(
        path: '/display',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: DisplayPage(),
          );
        },
      ),

      GoRoute(
        path: '/saved-match-detail',
        pageBuilder: (context, state) {
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: SavedMatchDetailPage(
              match: state.extra as SavedMatchesResponseEntity,
            ),
          );
        },
      ),
    ];
  }

  static Page _buildErrorPage(BuildContext context, GoRouterState state) {
    return NavigationUtils.buildPageWithSlideTransition(
      key: state.pageKey,
      child: const NotFoundPage(),
    );
  }
}
