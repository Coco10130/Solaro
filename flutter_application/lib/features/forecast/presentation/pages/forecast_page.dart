import 'package:flutter/material.dart';
import 'package:flutter_application/features/forecast/domain/entity/metrics_entity.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/growth_opportunity/growth_opportunity_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/main_theme/main_theme_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/metrics/metrics_event.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/challenge.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/compatibility.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/growth_opportunity.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/main_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/pages/error_screen.dart';
import '../../../../core/presentation/pages/loading_screen.dart';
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
    return BlocBuilder<ChallengeBloc, ChallengeState>(
      builder: (context, challengeState) {
        return BlocBuilder<GrowthOpportunityBloc, GrowthOpportunityState>(
          builder: (context, growthOpportunityState) {
            return BlocBuilder<MetricsBloc, MetricsState>(
              builder: (context, metricsState) {
                return BlocBuilder<MainThemeBloc, MainThemeState>(
                  builder: (context, mainThemeState) {
                    return _buildContent(
                      context,
                      metricsState,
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

  Widget _buildContent(
    BuildContext context,
    MetricsState metricsState,
    MainThemeState mainThemeState,
    GrowthOpportunityState growthOpportunityState,
    ChallengeState challengeState,
  ) {
    // Determine overall status
    final isLoading =
        metricsState.status == MetricsStateStatus.loading ||
        mainThemeState.status == MainThemeStateStatus.loading ||
        growthOpportunityState.status == GrowthOpportunityStateStatus.loading ||
        challengeState.status == ChallengeStateStatus.loading;

    final isError =
        metricsState.status == MetricsStateStatus.failure ||
        mainThemeState.status == MainThemeStateStatus.error ||
        growthOpportunityState.status == GrowthOpportunityStateStatus.error ||
        challengeState.status == ChallengeStateStatus.error;

    final isSuccess =
        metricsState.status == MetricsStateStatus.success &&
        mainThemeState.status == MainThemeStateStatus.success &&
        growthOpportunityState.status == GrowthOpportunityStateStatus.success &&
        challengeState.status == ChallengeStateStatus.success;

    if (isLoading) {
      return const LoadingScreen();
    }

    if (isError) {
      return const ErrorScreen(
        errorMessage:
            "An error occurred while loading your forecast. Please try again.",
      );
    }

    if (!isSuccess) return const SizedBox.shrink();

    return _buildBody(
      context,
      metricsState.metricsEntity,
      mainThemeState,
      growthOpportunityState,
      challengeState,
    );
  }

  Widget _buildBody(
    BuildContext context,
    MetricsEntity? metrics,
    MainThemeState mainThemeState,
    GrowthOpportunityState growthOpportunityState,
    ChallengeState challengeState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<MetricsBloc>().add(GetMetricsEvent());
          context.read<GrowthOpportunityBloc>().add(
            GetGrowthOpportunityEvent(),
          );
          context.read<ChallengeBloc>().add(GetChallengeEvent());
          context.read<MainThemeBloc>().add(GetMainThemeEvent());
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            const SliverToBoxAdapter(child: Header(title: 'Daily Reading')),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: Metrics(item: metrics)),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: MainTheme(state: mainThemeState)),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: GrowthOpportunity(state: growthOpportunityState),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: Challenge(state: challengeState)),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            const SliverToBoxAdapter(child: Compatibility()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
