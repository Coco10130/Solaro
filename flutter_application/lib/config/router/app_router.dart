import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/profile/presentation/pages/saved_matches_info_card_page.dart';
import 'package:flutter_application/features/profile/presentation/pages/saved_matches_page.dart';
import 'package:flutter_application/features/settings/presentation/pages/settings_page.dart';

import 'router_imports.dart';

class AppRouter {
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  final SecureStorage _secureStorage = SecureStorage();
  bool _hasInitializedAuth = false;

  late final GoRouter router = GoRouter(
    initialLocation: '/welcome',
    redirect: _handleRedirect,
    routes: _buildRoutes(),
    errorPageBuilder: _buildErrorPage,
  );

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

    if (isAuthenticated && isGoingToAuth) return '/home';
    if (!isAuthenticated && !isGoingToAuth) return '/welcome';

    return null;
  }

  Future<bool> _checkAuthentication() async {
    final tokenData = await _secureStorage.getTokenData();
    return tokenData?.accessToken?.isNotEmpty ?? false;
  }

  bool _isAuthRoute(String location) {
    return location == '/welcome' || location == '/login';
  }

  List<RouteBase> _buildRoutes() {
    return [
      GoRoute(
        name: 'welcome',
        path: '/welcome',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          key: state.pageKey,
          child: const WelcomePage(),
        ),
      ),
      GoRoute(
        name: 'login',
        path: '/login',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          key: state.pageKey,
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        name: 'personalization',
        path: '/personalization',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          key: state.pageKey,
          child: const PersonalizationLayout(),
        ),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => Wrapper(child: child),
        routes: [
          GoRoute(
            name: 'home',
            path: '/home',
            pageBuilder: (context, state) {
              return _buildPageWithFadeTransition(
                key: state.pageKey,
                child: const HomePage(),
              );
            },
          ),
          GoRoute(
            name: 'void',
            path: '/void',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const VoidPage(),
            ),
          ),
          ShellRoute(
            builder: (context, state, child) {
              return MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => ConnectNavigationBloc()),
                  BlocProvider(create: (context) => ImagePickerBloc()),
                ],
                child: child,
              );
            },
            routes: [
              GoRoute(
                name: 'connect',
                path: '/connect',
                pageBuilder: (context, state) {
                  return _buildPageWithFadeTransition(
                    key: state.pageKey,
                    child: ConnectPage(),
                  );
                },
              ),
              GoRoute(
                name: 'connect-layout',
                path: '/connect-layout',
                pageBuilder: (context, state) {
                  final person = state.extra as String;
                  return _buildPageWithFadeTransition(
                    key: state.pageKey,
                    child: ConnectLayout(person: person),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            name: 'profile',
            path: '/profile',
            pageBuilder: (context, state) => _buildPageWithFadeTransition(
              key: state.pageKey,
              child: const ProfilePage(),
            ),
          ),
        ],
      ),
      GoRoute(
        name: 'create-user-info',
        path: '/create-user-info',
        pageBuilder: (context, state) {
          final request = state.extra as PersonalizationEntity;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CreatingUserInfoPage(request: request),
          );
        },
      ),
      GoRoute(
        name: 'planetary-hours-info',
        path: '/planetary-hours-info',
        pageBuilder: (context, state) {
          final String planet = state.extra as String;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: PlanetaryHoursInfoPage(planet: planet),
          );
        },
      ),
      GoRoute(
        name: 'check-compatibility-loading',
        path: '/check-compatibility-loading',
        pageBuilder: (context, state) {
          final entity = state.extra as CheckCompatibilityEntity;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CheckCompatibilityLoadingPage(entity: entity),
          );
        },
      ),
      GoRoute(
        name: 'compatibility-result',
        path: '/compatibility-result',
        pageBuilder: (context, state) {
          final response = state.extra as CheckCompatibilityResponseEntity;
          return _buildPageWithFadeTransition(
            key: state.pageKey,
            child: CompatibilityResultPage(response: response),
          );
        },
      ),
      GoRoute(
        name: 'saved-matches',
        path: '/saved-matches',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: SavedMatchesPage(),
          );
        },
      ),
      GoRoute(
        name: 'saved-matches-info-card',
        path: '/saved-matches-info-card',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: SavedMatchesInfoCardPage(),
          );
        },
      ),
       GoRoute(
        name: 'settings',
        path: '/settings',
        pageBuilder: (context, state) {
          return _buildPageWithSlideTransition(
            key: state.pageKey,
            child: SettingsPage(),
          );
        },
      ),
    ];
  }

  Page _buildErrorPage(BuildContext context, GoRouterState state) {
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
