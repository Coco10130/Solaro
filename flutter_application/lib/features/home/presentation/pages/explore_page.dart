import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_bloc.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_application/features/home/presentation/widgets/cosmic_tips_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_cosmic_insights_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_guidance_section.dart';
import 'package:flutter_application/features/home/presentation/widgets/daily_status_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/elemental_balance_section.dart';
import 'package:flutter_application/features/home/presentation/widgets/natal_summary_card.dart';
import 'package:flutter_application/features/home/presentation/widgets/planetary_hours_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExplorePage extends StatelessWidget {
  final HomeState state;
  const ExplorePage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(FetchDailyStatusEvent());
        context.read<HomeBloc>().add(FetchNatalSummaryEvent());
        context.read<HomeBloc>().add(FetchCosmicTipsEvent());
        context.read<HomeBloc>().add(FetchPlanetaryHoursEvent());
        context.read<HomeBloc>().add(FetchDailyComicInsightsEvent());
        context.read<HomeBloc>().add(FetchDailyGuidanceEvent());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            NatalSummaryCard(natalSummaryEntity: state.natalSummaryEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            DailyStatusCard(dailyStatusEntity: state.dailyStatusEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            CosmicTipsCard(cosmicTipsEntity: state.cosmicTipsEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: SectionTitle(
                title: 'Planetary Hours',
                showSeeAll: true,
                onTap: () {
                  final tabController = DefaultTabController.of(context);
                  tabController.animateTo(1);
                },
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 16)),
            PlanetaryHoursList(hours: state.planetaryHoursEntity, count: 2),
            SliverToBoxAdapter(child: SizedBox(height: 8)),
            DailyCosmicInsightsCard(data: state.dailyCosmicInsightEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            ElementalBalanceSection(data: state.elementalInsightEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            DailyGuidanceSection(data: state.dailyGuidanceEntity),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
