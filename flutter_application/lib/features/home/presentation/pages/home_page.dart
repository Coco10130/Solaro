import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';
import 'package:flutter_application/core/ui/section_title.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_data.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_card.dart';
import 'package:flutter_application/features/home/presentation/widget/daily_insights.dart';
import 'package:flutter_application/features/home/presentation/widget/elemental_balance_container.dart';
import 'package:flutter_application/features/home/presentation/widget/friends_card.dart';
import 'package:flutter_application/features/home/presentation/widget/header.dart';
import 'package:flutter_application/features/home/presentation/widget/planetary_hours_card.dart';
import 'package:flutter_application/features/home/presentation/widget/status_card.dart';
import 'package:flutter_application/core/ui/app_background.dart';
import 'package:flutter_application/features/home/presentation/widget/todays_guidance.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeBloc>()
        ..add(FetchNatalSummaryEvent())
        ..add(FetchPlanetaryHoursEvent()),
      child: Scaffold(
        body: AppBackground(
          type: AppBackgroundType.home,
          botPad: 0,
          child: CustomScrollView(
            slivers: [
              _friendsSection(),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),

              /// 🔥 Birth Chart (Natal Summary)
              _birthChartSection(),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              _statusSection(),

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
              const SliverToBoxAdapter(child: TodaysGuidance()),

              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),
        ),
      ),
    );
  }

  // ========================= SECTIONS =========================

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

  static SliverToBoxAdapter _birthChartSection() {
    return SliverToBoxAdapter(
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return BirthChartCard(natalSummary: state.natalSummary);
        },
      ),
    );
  }

  static SliverToBoxAdapter _statusSection() {
    return const SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(
            child: StatusCard(
              icon: Icons.calendar_today,
              title: 'Lunar Day',
              heading: 'Day 7',
              description: 'Perfect for decision making',
              type: StatusCardType.type1,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: StatusCard(
              icon: Icons.star,
              title: 'Next Event',
              heading: 'Full Moon',
              description: 'in 8 days • Gemini',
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
