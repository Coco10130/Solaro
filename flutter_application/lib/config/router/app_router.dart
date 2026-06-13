import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/pages/not_found_page.dart';
import 'package:flutter_application/core/presentation/pages/splash_page.dart';
import 'package:flutter_application/core/presentation/pages/wrapper.dart';
import 'package:flutter_application/core/utils/navigation_utils.dart';
import 'package:flutter_application/features/auth/presentation/pages/auth_layout.dart';
import 'package:flutter_application/features/auth/presentation/pages/email_otp_page.dart';
import 'package:flutter_application/features/auth/presentation/pages/forgot_password.dart';
import 'package:flutter_application/core/presentation/pages/welcome_page.dart';
import 'package:flutter_application/features/explore/presentation/pages/deep_dives_page.dart';
import 'package:flutter_application/features/explore/presentation/pages/premium_report_page.dart';
import 'package:flutter_application/features/explore/presentation/widgets/processing_page.dart';
import 'package:flutter_application/features/home/presentation/pages/home_page.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_layout.dart';
import 'package:flutter_application/features/report/presentation/pages/all_saved_matches.dart';
import 'package:flutter_application/features/settings/presentation/pages/display_page.dart';
import 'package:flutter_application/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/register_user/register_user_bloc.dart';
import '../../features/explore/domain/entity/deep_dives_entity.dart';
import '../../features/explore/presentation/pages/explore_page.dart';
import '../../features/forecast/presentation/pages/forecast_page.dart';
import '../../features/ask_the_stars/presentation/pages/ask_the_stars_page.dart';
import '../../features/home/domain/entity/transit_entity.dart';
import '../../features/home/presentation/pages/transit_page.dart';
import '../../features/match/domain/entity/match_entity.dart';
import '../../features/match/domain/entity/match_response_entity.dart';
import '../../features/match/presentation/pages/match_loading_page.dart';
import '../../features/match/presentation/pages/match_page.dart';
import '../../features/match/presentation/pages/match_result_page.dart';
import '../../features/auth/presentation/pages/onboarding_layout.dart';
import '../../features/notification/presentation/pages/notification_page.dart';
import '../../features/personalization/domain/entity/user_details_entity.dart';
import '../../features/personalization/presentation/pages/create_user_details.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/report/domain/entity/ascendant_response_entity.dart';
import '../../features/report/domain/entity/compatibility_data_entity.dart';
import '../../features/report/domain/entity/saved_matches_response_entity.dart';
import '../../features/report/presentation/pages/all_houses_page.dart';
import '../../features/report/presentation/pages/report_page.dart';
import '../../features/report/presentation/pages/saved_match_detail_page.dart';
import '../../features/settings/presentation/pages/manage_subscription_page.dart';
import '../../features/settings/presentation/pages/matches_history_page.dart';

class AppRouter {
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  late final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: _buildRoutes(),
    errorPageBuilder: _buildErrorPage,
  );

  void logout() => router.go('/onboarding');

  List<RouteBase> _buildRoutes() {
    return [
      // ─── Auth ──────────────────────────────────────────────────────────────
      _fade('/splash', const SplashPage()),
      _fade('/onboarding', const OnboardingLayout()),
      _slide('/auth-layout', const AuthLayout()),
      _slide('/forgot-password', const ForgotPassword()),
      _slide('/welcome', const WelcomePage()),
      _slide('/personalization', const PersonalizationLayout()),

      // ─── Shell (bottom nav) ────────────────────────────────────────────────
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => Wrapper(child: child),
        routes: [
          _fade('/home', const HomePage()),
          _fade('/forecast', const ForecastPage()),
          _fade('/report', const ReportPage()),
          _fade('/match', const MatchPage()),
          _fade('/explore', const ExplorePage()),
        ],
      ),

      // ─── Profile & Settings ────────────────────────────────────────────────
      _slide('/profile', const ProfilePage()),
      _fade('/settings', const SettingsPage()),
      _slide('/display', const DisplayPage()),

      _fade('/ask-the-stars', AskTheStarsPage()),

      _fade('/premium-report', const PremiumReportPage()),
      _slide('/processing', const ProcessingPage()),

      _slide('/notification', const NotificationPage()),
      _slide('/manage-subscription', const ManageSubscriptionPage()),
      _slide('/matches-history', const MatchesHistoryPage()),

      // ─── Extra (with params) ───────────────────────────────────────────────
      GoRoute(
        path: '/create-user-details',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithFadeTransition(
              key: state.pageKey,
              child: CreateUserDetails(
                userDetails: state.extra as UserDetailsEntity,
              ),
            ),
      ),
      GoRoute(
        path: '/all-house',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithSlideTransition(
              key: state.pageKey,
              child: AllHousesPage(
                item: state.extra as AscendantResponseEntity,
              ),
            ),
      ),
      GoRoute(
        path: '/match-loading',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithSlideTransition(
              key: state.pageKey,
              child: MatchLoadingPage(matchEntity: state.extra as MatchEntity),
            ),
      ),
      GoRoute(
        path: '/match-result',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithFadeTransition(
              key: state.pageKey,
              child: MatchResultPage(
                matchResponseEntity: state.extra as MatchResponseEntity,
              ),
            ),
      ),
      GoRoute(
        path: '/saved-match-detail',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: SavedMatchDetailPage(
              summary: extra['summary'] as SummaryEntity,
              keyInsights: extra['keyInsights'] as KeyInsightsEntity,
              cosmicTips: extra['cosmicTips'] as CosmicTipsEntity,
            ),
          );
        },
      ),
      GoRoute(
        path: '/all-saved-matches',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithSlideTransition(
              key: state.pageKey,
              child: AllSavedMatches(
                item: state.extra as List<SavedMatchesResponseEntity>,
              ),
            ),
      ),
      GoRoute(
        path: '/email-otp',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return NavigationUtils.buildPageWithSlideTransition(
            key: state.pageKey,
            child: BlocProvider.value(
              value: extra['registerUserBloc'] as RegisterUserBloc,
              child: EmailOtpPage(hash: extra['hash'], email: extra['email']),
            ),
          );
        },
      ),
      GoRoute(
        path: '/deep-dives',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithSlideTransition(
              key: state.pageKey,
              child: DeepDivesPage(item: state.extra as DeepDivesEntity),
            ),
      ),
      GoRoute(
        path: '/transit',
        pageBuilder: (context, state) =>
            NavigationUtils.buildPageWithSlideTransition(
              key: state.pageKey,
              child: TransitPage(transit: state.extra as List<TransitEntity>?),
            ),
      ),
    ];
  }

  static Page _buildErrorPage(BuildContext context, GoRouterState state) {
    return NavigationUtils.buildPageWithSlideTransition(
      key: state.pageKey,
      child: const NotFoundPage(),
    );
  }

  GoRoute _fade(String path, Widget child) => GoRoute(
    path: path,
    pageBuilder: (context, state) =>
        NavigationUtils.buildPageWithFadeTransition(
          key: state.pageKey,
          child: child,
        ),
  );

  GoRoute _slide(String path, Widget child) => GoRoute(
    path: path,
    pageBuilder: (context, state) =>
        NavigationUtils.buildPageWithSlideTransition(
          key: state.pageKey,
          child: child,
        ),
  );
}
