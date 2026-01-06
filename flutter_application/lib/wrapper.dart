import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/confirmation_exit_app_dialog.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/pages/complete_profile_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'config/di/dependency_injection.dart';
import 'features/auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import 'features/auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import 'features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import 'core/presentation/ui/custom_bottom_nav_bar.dart';

class Wrapper extends StatefulWidget {
  final Widget child;
  const Wrapper({super.key, required this.child});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  bool _isNavBarVisible = true;

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/void')) return 1;
    if (location.startsWith('/connect')) return 2;
    if (location.startsWith('/chat')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onItemTapped(int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/void');
        break;
      case 2:
        context.go('/connect');
        break;
      case 3:
        context.go('/chat');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    // NestedScrollView has multiple scroll depths:
    // depth 0 = outer NestedScrollView (header collapse)
    // depth 1 = inner TabBarView content

    final location = GoRouterState.of(context).uri.path;

    if (location == '/connect-layout') {
      if (!_isNavBarVisible) {
        setState(() => _isNavBarVisible = true);
      }
      return false;
    }

    if (notification.metrics.axis != Axis.vertical) {
      return false;
    }
    if (notification.metrics.maxScrollExtent <= 0) {
      return false;
    }

    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.forward) {
        if (!_isNavBarVisible) {
          setState(() => _isNavBarVisible = true);
        }
      } else if (notification.direction == ScrollDirection.reverse) {
        if (_isNavBarVisible) {
          setState(() => _isNavBarVisible = false);
        }
      }
    }
    return false;
  }

  Future<bool> _onWillPop() async {
    // Check if we can pop (i.e., if we're not at a root route)
    if (GoRouter.of(context).canPop()) {
      return true; // Allow normal back navigation
    }

    // We're at a root route, show exit confirmation
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmationExitAppDialog(),
    );

    if (shouldExit == true) {
      SystemNavigator.pop(); // Exit the app
    }

    return false; // Prevent default pop behavior
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<GetCurrentUserDataBloc>()..add(GetCurrentUserEvent()),
        ),
        BlocProvider(
          create: (context) => getIt<HomeBloc>()
            ..add(FetchNatalSummaryEvent())
            ..add(FetchDailyStatusEvent())
            ..add(FetchCosmicTipsEvent())
            ..add(FetchPlanetaryHoursEvent())
            ..add(FetchDailyComicInsightsEvent())
            ..add(FetchElementalInsightEvent())
            ..add(FetchDailyGuidanceEvent()),
        ),
      ],
      child: BlocBuilder<GetCurrentUserDataBloc, GetCurrentUserDataState>(
        builder: (context, state) {
          return _buildScaffold(context, state);
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, GetCurrentUserDataState state) {
    final selectedIndex = _calculateSelectedIndex(context);
    final userDetails = state.user?.userDetails;
    final location = GoRouterState.of(context).uri.path;

    final shouldShowNavBar =
        userDetails != null && location != '/connect-layout';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _onWillPop();
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: userDetails != null
            ? NotificationListener<ScrollNotification>(
                onNotification: _handleScrollNotification,
                child: widget.child,
              )
            : CompleteProfilePage(state: state),
        extendBody: true,
        bottomNavigationBar: shouldShowNavBar
            ? AnimatedSlide(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                offset: _isNavBarVisible ? Offset.zero : const Offset(0, 1),
                child: CustomBottomNavBar(
                  selectedIndex: selectedIndex,
                  onTabChange: _onItemTapped,
                ),
              )
            : null,
      ),
    );
  }
}
