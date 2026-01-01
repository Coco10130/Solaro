import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/pages/error_screen.dart';
import 'package:flutter_application/core/presentation/pages/loading_screen.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_application/features/home/presentation/widgets/home_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/background.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import '../widgets/sticky_tab_bar_delegate.dart';
import 'elemental_balance_page.dart';
import 'explore_page.dart';
import 'planetary_hours_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, homeState) {
        if (homeState.dailyStatusStatus == HomeStateStatus.failed) {
          log('Error fetching data home page: ${homeState.errorMessage}');
        }
      },
      builder: (context, homeState) {
        return BlocConsumer<GetCurrentUserDataBloc, GetCurrentUserDataState>(
          listener: (context, getCurrentUserDataState) {
            if (getCurrentUserDataState.status ==
                GetCurrentUserDataStateStatus.failure) {
              log(
                'Error fetching user data: ${getCurrentUserDataState.errorMessage}',
              );
            }
          },
          builder: (context, getCurrentUserDataState) {
            return Background(
              type: BackgroundType.main,
              child: _buildBody(context, getCurrentUserDataState, homeState),
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    GetCurrentUserDataState getCurrentUserDataState,
    HomeState homeState,
  ) {
    switch (getCurrentUserDataState.status) {
      case GetCurrentUserDataStateStatus.loading:
        return _buildContentLoading();
      case GetCurrentUserDataStateStatus.failure:
        return _buildContentError();
      case GetCurrentUserDataStateStatus.success:
        return _buildContentSuccess(getCurrentUserDataState, homeState);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildContentLoading() {
    return LoadingScreen();
  }

  Widget _buildContentError() {
    return ErrorScreen(errorMessage: "Something went wrong");
  }

  Widget _buildContentSuccess(
    GetCurrentUserDataState getCurrentUserDataState,
    HomeState homeState,
  ) {
    return DefaultTabController(
      length: 3,
      child: Builder(
        builder: (context) {
          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 24,
                      left: 16,
                      right: 16,
                    ),
                    child: HomeHeader(state: getCurrentUserDataState),
                  ),
                ),
                SliverToBoxAdapter(child: const SizedBox(height: 24)),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: StickyTabBarDelegate(
                    TabBar(
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          width: 2,
                          color: AppColors.textSecondary,
                        ),
                        borderRadius: BorderRadius.circular(4),
                        insets: EdgeInsets.zero,
                      ),
                      dividerHeight: 2,
                      dividerColor: AppColors.surface,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelStyle: TextStyle(fontFamily: 'Poppins'),
                      labelColor: AppColors.textPrimary,
                      unselectedLabelColor: AppColors.textSecondary,
                      tabs: const [
                        Tab(text: "Explore"),
                        Tab(text: 'Planetary'),
                        Tab(text: "Elements"),
                      ],
                    ),
                  ),
                ),
              ];
            },
            body: TabBarView(
              physics: BouncingScrollPhysics(),
              children: [
                ExplorePage(state: homeState),
                PlanetaryHoursPage(),
                ElementalBalancePage(),
              ],
            ),
          );
        },
      ),
    );
  }
}
