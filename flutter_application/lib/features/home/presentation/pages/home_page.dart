import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../bloc/home_bloc.dart';
import '../widget/header.dart';
import 'elemental_balance_page.dart';
import 'explore_page.dart';
import 'planetary_hours_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: BlocProvider(
        create: (context) => getIt<HomeBloc>()
          ..add(FetchUserEvent())
          ..add(FetchNatalSummaryEvent())
          ..add(FetchDailyGuidanceEvent())
          ..add(FetchCosmicTipsEvent())
          ..add(FetchPlanetaryHoursEvent())
          ..add(FetchLunarInfoEvent())
          ..add(FetchCosmicInsightEvent())
          // ..add(LoadHomeUserEvent())
          ..add(FetchElementalInsightEvent()),
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state.dailyGuidanceStatus == HomeStatus.loading) {
              log("DAILY GUIDANCE: Loading");
            }
            if (state.dailyGuidanceStatus == HomeStatus.success) {
              log("DAILY GUIDANCE: Success");
              log("DAILY GUIDANCE DATA: ${state.dailyGuidance}");
            }
            if (state.cosmicTipsStatus == HomeStatus.error) {
              log("COSMIC TIPS: Failed: ${state.errorMessage}");
            }
          },
          buildWhen: (prev, curr) =>
              prev.user != curr.user ||
              prev.elementalInsight != curr.elementalInsight ||
              prev.elementalStatus != curr.elementalStatus ||
              prev.lunarInfo != curr.lunarInfo ||
              prev.cosmicInsight != curr.cosmicInsight ||
              prev.cosmicInsightStatus != curr.cosmicInsightStatus ||
              prev.planetaryHours != curr.planetaryHours ||
              prev.dailyGuidance != curr.dailyGuidance ||
              prev.cosmicTipsStatus != curr.cosmicTipsStatus ||
              prev.cosmicTips != curr.cosmicTips,
          builder: (context, state) {
            final hours = state.planetaryHours ?? [];
            return body(state, hours);
          },
        ),
      ),
    );
  }

  Widget body(HomeState state, List<PlanetaryHoursEntity> hours) {
    return DefaultTabController(
      length: 3,
      child: Builder(
        builder: (context) {
          final tabController = DefaultTabController.of(context);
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
                    child: Header(state: state),
                  ),
                ),
                SliverToBoxAdapter(child: const SizedBox(height: 24)),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _StickyTabBarDelegate(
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
              physics: const BouncingScrollPhysics(),
              children: [
                ExplorePage(
                  state: state,
                  tabController: tabController,
                  hours: hours,
                ),
                PlanetaryHoursPage(hours: hours),
                ElementalBalancePage(state: state),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _StickyTabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: AppColors.background, child: tabBar);
  }

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}
