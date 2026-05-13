import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/scroll_animated_item.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/challenge/challenge_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/growth_opportunity/growth_opportunity_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/main_theme/main_theme_event.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/metrics/metrics_event.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/challenge.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/compatibility.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/growth_opportunity.dart';
import 'package:flutter_application/features/forecast/presentation/widgets/main_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/ui/header.dart';
import '../bloc/challenge/challenge_bloc.dart';
import '../bloc/compatibility_insights/compatibility_insights_bloc.dart';
import '../bloc/compatibility_insights/compatibility_insights_event.dart';
import '../bloc/growth_opportunity/growth_opportunity_bloc.dart';
import '../bloc/main_theme/main_theme_bloc.dart';
import '../bloc/metrics/metrics_bloc.dart';
import '../widgets/metrics.dart';

class ForecastPage extends StatefulWidget {
  const ForecastPage({super.key});

  @override
  State<ForecastPage> createState() => _ForecastPageState();
}

class _ForecastPageState extends State<ForecastPage> {
  @override
  Widget build(BuildContext context) {
    final metricsState = context.watch<MetricsBloc>().state;
    final mainThemeState = context.watch<MainThemeBloc>().state;
    final growthOpportunityState = context.watch<GrowthOpportunityBloc>().state;
    final challengeState = context.watch<ChallengeBloc>().state;
    final compatibilityInsightsState = context
        .watch<CompatibilityInsightsBloc>()
        .state;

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
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_header',
                animationType: ScrollAnimationType.fadeInDown,
                child: const Header(title: 'Daily Reading'),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_metrics',
                child: Metrics(state: metricsState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_main_theme',
                animationType: ScrollAnimationType.fadeInLeft,
                child: MainTheme(state: mainThemeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_growth_opportunity',
                animationType: ScrollAnimationType.fadeInRight,
                child: GrowthOpportunity(state: growthOpportunityState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_challenge',
                animationType: ScrollAnimationType.zoomIn,
                child: Challenge(state: challengeState),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: ScrollAnimatedItem(
                uniqueKey: 'forecast_compatibility',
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
