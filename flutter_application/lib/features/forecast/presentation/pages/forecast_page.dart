import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/features/forecast/domain/entity/metrics_entity.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/metrics/metrics_event.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/challenge.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/compatibility.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/growth_opportunity.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/main_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/header.dart';
import '../bloc/challenge/challenge_bloc.dart';
import '../bloc/challenge/challenge_state.dart';
import '../bloc/growth_opportunity/growth_opportunity_bloc.dart';
import '../bloc/growth_opportunity/growth_opportunity_state.dart';
import '../bloc/main_theme/main_theme_bloc.dart';
import '../bloc/main_theme/main_theme_state.dart';
import '../bloc/metrics/metrics_bloc.dart';
import '../bloc/metrics/metrics_state.dart';
import '../widgets/metrics.dart';

class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChallengeBloc, ChallengeState>(
      listener: (context, challengeState) {},
      builder: (context, challengeState) {
        return BlocConsumer<GrowthOpportunityBloc, GrowthOpportunityState>(
          listener: (context, growthOpportunityState) {},
          builder: (context, growthOpportunityState) {
            return BlocConsumer<MetricsBloc, MetricsState>(
              listener: (context, metricsState) {
                log("Metrics State: ${metricsState.metricsEntity}");
              },
              builder: (context, metricsState) {
                return BlocConsumer<MainThemeBloc, MainThemeState>(
                  listener: (context, mainThemeState) {},
                  builder: (context, mainThemeState) {
                    return _buildBody(
                      context,
                      metricsState.metricsEntity,
                      mainThemeState,
                      growthOpportunityState,
                      challengeState,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    MetricsEntity? items,
    MainThemeState mainThemeState,
    GrowthOpportunityState growthOpportunityState,
    ChallengeState challengeState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<MetricsBloc>().add(GetMetricsEvent());
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: const Header(title: 'Daily Reading')),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: Metrics(item: items)),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: MainTheme(state: mainThemeState)),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: GrowthOpportunity(state: growthOpportunityState),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: Challenge(state: challengeState)),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: const Compatibility()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
