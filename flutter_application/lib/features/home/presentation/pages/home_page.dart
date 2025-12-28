import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/features/home/presentation/widgets/home_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/presentation/ui/background.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_bloc.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_event.dart';
import '../../../auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';
import '../widgets/sticky_tab_bar_delegate.dart';
import 'elemental_balance_page.dart';
import 'explore_page.dart';
import 'planetary_hours_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<GetCurrentUserDataBloc>()..add(GetCurrentUserEvent()),
      child: BlocConsumer<GetCurrentUserDataBloc, GetCurrentUserDataState>(
        listener: (context, state) {
          if (state.status == GetCurrentUserDataStateStatus.failure) {
            log('Error fetching user data: ${state.errorMessage}');
          }
        },
        builder: (context, state) {
          return Background(
            type: BackgroundType.main,
            child: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, GetCurrentUserDataState state) {
    switch (state.status) {
      case GetCurrentUserDataStateStatus.loading:
        return _buildContentLoading();
      case GetCurrentUserDataStateStatus.failure:
        return _buildContentError();
      case GetCurrentUserDataStateStatus.success:
        return _buildContentSuccess(state);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildContentLoading() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContentError() {
    return const Center(child: Text('An error occurred'));
  }

  Widget _buildContentSuccess(GetCurrentUserDataState state) {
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
                    child: HomeHeader(state: state),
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
            body: const TabBarView(
              physics: BouncingScrollPhysics(),
              children: [
                ExplorePage(),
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
