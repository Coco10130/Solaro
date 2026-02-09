import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/animated_item.dart';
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
import '../bloc/compatibility_insights/compatibility_insights_bloc.dart';
import '../bloc/compatibility_insights/compatibility_insights_event.dart';
import '../bloc/compatibility_insights/compatibility_insights_state.dart';
import '../bloc/growth_opportunity/growth_opportunity_bloc.dart';
import '../bloc/growth_opportunity/growth_opportunity_state.dart';
import '../bloc/main_theme/main_theme_bloc.dart';
import '../bloc/main_theme/main_theme_state.dart';
import '../bloc/metrics/metrics_bloc.dart';
import '../bloc/metrics/metrics_state.dart';
import '../widgets/metrics.dart';

class ForecastPage extends StatefulWidget {
  const ForecastPage({super.key});

  @override
  State<ForecastPage> createState() => _ForecastPageState();
}

class _ForecastPageState extends State<ForecastPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompatibilityInsightsBloc, CompatibilityInsightsState>(
      listener: (context, compatibilityInsightsState) {
        if (compatibilityInsightsState.status ==
            CompatibilityInsightsStateStatus.failure) {
          log(
            "Compatibility Insights Error: ${compatibilityInsightsState.errorMessage}",
          );
        }
      },
      builder: (context, compatibilityInsightsState) {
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
                          compatibilityInsightsState,
                        );
                      },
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
    CompatibilityInsightsState compatibilityInsightsState,
  ) {
    final isLoading =
        metricsState.status == MetricsStateStatus.loading ||
        mainThemeState.status == MainThemeStateStatus.loading ||
        growthOpportunityState.status == GrowthOpportunityStateStatus.loading ||
        challengeState.status == ChallengeStateStatus.loading ||
        compatibilityInsightsState.status ==
            CompatibilityInsightsStateStatus.loading;

    final isError =
        metricsState.status == MetricsStateStatus.failure ||
        mainThemeState.status == MainThemeStateStatus.error ||
        growthOpportunityState.status == GrowthOpportunityStateStatus.error ||
        challengeState.status == ChallengeStateStatus.error ||
        compatibilityInsightsState.status ==
            CompatibilityInsightsStateStatus.failure;

    final isSuccess =
        metricsState.status == MetricsStateStatus.success &&
        mainThemeState.status == MainThemeStateStatus.success &&
        growthOpportunityState.status == GrowthOpportunityStateStatus.success &&
        challengeState.status == ChallengeStateStatus.success &&
        compatibilityInsightsState.status ==
            CompatibilityInsightsStateStatus.success;

    if (isLoading) {
      return const LoadingScreen();
    }

    if (isError) {
      return ErrorScreen(
        errorMessage:
            "An error occurred while loading your forecast. Please try again.",
        onTap: () {
          context.read<MetricsBloc>().add(GetMetricsEvent());
          context.read<GrowthOpportunityBloc>().add(
            GetGrowthOpportunityEvent(),
          );
          context.read<ChallengeBloc>().add(GetChallengeEvent());
          context.read<MainThemeBloc>().add(GetMainThemeEvent());
          context.read<CompatibilityInsightsBloc>().add(
            GetCompatibilityInsightsEvent(),
          );
        },
      );
    }

    if (!isSuccess) return const SizedBox.shrink();

    // Trigger animation when content is ready
    _animationController.forward(from: 0);

    return _buildBody(
      context,
      metricsState.metricsEntity,
      mainThemeState,
      growthOpportunityState,
      challengeState,
      compatibilityInsightsState,
    );
  }

  Widget _buildBody(
    BuildContext context,
    MetricsEntity? metrics,
    MainThemeState mainThemeState,
    GrowthOpportunityState growthOpportunityState,
    ChallengeState challengeState,
    CompatibilityInsightsState compatibilityInsightsState,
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
          context.read<CompatibilityInsightsBloc>().add(
            GetCompatibilityInsightsEvent(),
          );
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 0,
                child: const Header(title: 'Daily Reading'),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 100,
                child: Metrics(item: metrics),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 200,
                child: MainTheme(state: mainThemeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 300,
                child: GrowthOpportunity(state: growthOpportunityState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 400,
                child: Challenge(state: challengeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: AnimatedItem(
                animation: _animationController,
                delay: 500,
                child: Compatibility(state: compatibilityInsightsState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
