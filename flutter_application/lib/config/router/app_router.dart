import 'package:flutter_application/features/home/presentation/pages/planetary_hours_info_page.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';
import 'package:flutter_application/features/personalization/presentation/pages/creating_user_info_page.dart';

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
