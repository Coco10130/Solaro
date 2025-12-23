import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/background.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/dependency_injection.dart';
import '../../../../core/ui/section_title.dart';
import '../../../shared/domain/entities/user_entities.dart';
import '../../domain/entities/planetary_hours_entity.dart';
import '../bloc/home_bloc.dart';
import '../widget/daily_insights.dart';
import '../widget/elemental_balance_container.dart';
import '../widget/friends_card.dart';
import '../widget/header.dart';
import '../widget/planetary_hours_card.dart';
import '../widget/status_card.dart';
import '../widget/todays_guidance.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Background(
      type: BackgroundType.main,
      child: BlocProvider(
        create: (context) => getIt<HomeBloc>(),
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
              child: CustomScrollView(
                slivers: [
                  _friendsSection(),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  _birthChartSection(state),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  _statusSection(state),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  const SliverToBoxAdapter(
                    child: SectionTitle(title: 'Planetary Hours'),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  _planetaryHoursSection(),
                  const SliverToBoxAdapter(child: SizedBox(height: 8)),
                  const SliverToBoxAdapter(child: DailyInsights()),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  const SliverToBoxAdapter(
                    child: SectionTitle(title: 'Your Elemental Balance'),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  const SliverToBoxAdapter(child: ElementalBalanceContainer()),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  const SliverToBoxAdapter(
                    child: SectionTitle(title: "Today's Guidance"),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(child: TodaysGuidance()),
                  const SliverToBoxAdapter(child: SizedBox(height: 18)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  static SliverToBoxAdapter _friendsSection() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          const Header(),
          const SizedBox(height: 24),
          const SectionTitle(title: ''),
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
