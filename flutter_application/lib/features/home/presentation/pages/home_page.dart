import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_state.dart';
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
      create: (context) => getIt<HomeBloc>()..add(GetNatalSummaryEvent()),
      child: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state.status == HomeStateStatus.failed) {
            log(
              'The error in fetching natal summary is: ${state.errorMessage}',
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: AppBackground(
              type: AppBackgroundType.home,
              botPad: 0,
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeBloc>().add(GetNatalSummaryEvent());
                },
                child: body(context, state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget body(BuildContext context, HomeState state) {
    return CustomScrollView(
      slivers: [
        friends(),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: BirthChartCard(natalSummaryEntity: state.natalSummaryEntity),
        ),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        status(),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        SliverToBoxAdapter(child: SectionTitle(title: 'Planetary Hours')),
        SliverToBoxAdapter(child: const SizedBox(height: 16)),
        planetaryHours(),
        SliverToBoxAdapter(child: const SizedBox(height: 8)),
        SliverToBoxAdapter(child: DailyInsights()),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        SliverToBoxAdapter(
          child: SectionTitle(title: 'Your Elemental Balance'),
        ),
        SliverToBoxAdapter(child: const SizedBox(height: 16)),
        SliverToBoxAdapter(child: ElementalBalanceContainer()),
        SliverToBoxAdapter(child: const SizedBox(height: 24)),
        SliverToBoxAdapter(child: SectionTitle(title: "Today's Guidance")),
        SliverToBoxAdapter(child: const SizedBox(height: 16)),
        SliverToBoxAdapter(child: TodaysGuidance()),
        SliverToBoxAdapter(child: const SizedBox(height: 120)),
      ],
    );
  }

  Widget friends() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Header(),
          const SizedBox(height: 24),
          SectionTitle(title: ''),
          const SizedBox(height: 16),
          FriendsCard(friendsList: userDataEntitiesList),
        ],
      ),
    );
  }

  Widget status() {
    return SliverToBoxAdapter(
      child: SizedBox(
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
            const SizedBox(width: 16),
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
      ),
    );
  }

  Widget planetaryHours() {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final planetaryHours = planetaryHoursList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PlanetaryHoursCard(planetaryHoursData: planetaryHours),
        );
      }, childCount: planetaryHoursList.length),
    );
  }

  Widget todaysGuidance() {
    return Container();
  }
}
