import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/ui/section_title.dart';
import '../../../shared/domain/entities/user_entities.dart';
import '../../domain/entities/lunar_info_entity.dart';
import '../../domain/entities/planetary_hours_entity.dart';
import '../bloc/home_bloc.dart';
import '../widget/birth_chart_card.dart';
import '../widget/daily_insights.dart';
import '../widget/elemental_balance_container.dart';
import '../widget/friends_card.dart';
import '../widget/planetary_hours_card.dart';
import '../widget/status_card.dart';
import '../widget/todays_guidance.dart';

class ExplorePage extends StatelessWidget {
  final HomeState state;
  final TabController tabController;
  const ExplorePage({
    super.key,
    required this.state,
    required this.tabController,
  });

  Future<void> animateThroughTabs(
    TabController controller,
    int targetIndex,
  ) async {
    int currentIndex = controller.index;
    int step = targetIndex > currentIndex ? 1 : -1;

    while (currentIndex != targetIndex) {
      currentIndex += step;

      final completer = Completer<void>();

      void listener() {
        if ((step > 0 && controller.index >= currentIndex) ||
            (step < 0 && controller.index <= currentIndex)) {
          controller.animation?.removeListener(listener);
          completer.complete();
        }
      }

      controller.animation?.addListener(listener);
      controller.animateTo(
        currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      await completer.future;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: CustomScrollView(
        slivers: [
          // const SliverToBoxAdapter(child: SizedBox(height: 24)),
          // _friendsSection(),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          _birthChartSection(state),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          _statusSection(state),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: SectionTitle(
              title: 'Planetary Hours',
              showSeeAll: true,
              onTap: () {
                animateThroughTabs(tabController, 1);
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          _planetaryHoursSection(),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          const SliverToBoxAdapter(child: DailyInsights()),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: SectionTitle(
              title: 'Your Elemental Balance',
              showSeeAll: true,
              onTap: () {
                animateThroughTabs(tabController, 2);
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const SliverToBoxAdapter(child: ElementalBalanceContainer()),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(
            child: SectionTitle(title: "Today's Guidance"),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const SliverToBoxAdapter(child: TodaysGuidance()),
          const SliverToBoxAdapter(child: SizedBox(height: 18)),
        ],
      ),
    );
  }

  static SliverToBoxAdapter _friendsSection() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          const SectionTitle(title: '', showSeeAll: true),
          const SizedBox(height: 16),
          FriendsCard(friendsList: userDataEntitiesList),
        ],
      ),
    );
  }

  static SliverToBoxAdapter _birthChartSection(HomeState state) {
    return SliverToBoxAdapter(
      child: BirthChartCard(natalSummary: state.natalSummary),
    );
  }

  static SliverToBoxAdapter _statusSection(HomeState state) {
    final lunarInfo = state.lunarInfo ?? LunarInfoEntity.fallback();
    final isLoading = state.lunarInfoStatus == HomeStatus.loading;
    return SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(
            child: StatusCard(
              icon: Icons.calendar_today,
              title: 'Lunar Day',
              heading: isLoading ? "..." : "Day ${lunarInfo.lunarDay.day}",
              description: isLoading
                  ? "Loading..."
                  : lunarInfo.lunarDay.description,
              type: StatusCardType.type1,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: StatusCard(
              icon: Icons.star,
              title: 'Next Event',
              heading: isLoading ? "..." : lunarInfo.nextLunarEvent.name,
              description: isLoading
                  ? "Loading..."
                  : "${lunarInfo.nextLunarEvent.daysUntilText} • ${lunarInfo.nextLunarEvent.moonSign}",
              type: StatusCardType.type2,
            ),
          ),
        ],
      ),
    );
  }

  static SliverList _planetaryHoursSection() {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            final hours = state.planetaryHours ?? [];

            if (hours.isEmpty) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: PlanetaryHoursCard(
                  data: PlanetaryHoursEntity.fallback(),
                ),
              );
            }

            final visibleHours = hours.take(4).toList();

            if (index >= visibleHours.length) {
              return const SizedBox.shrink();
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: PlanetaryHoursCard(data: visibleHours[index]),
            );
          },
        );
      }, childCount: 4),
    );
  }
}
