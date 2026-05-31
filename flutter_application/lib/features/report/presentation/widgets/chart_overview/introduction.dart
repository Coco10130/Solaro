import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/custom_shimmer.dart';

import '../../../../../config/theme/app_text_styles.dart';
import '../../bloc/chart_planets/chart_planet_state.dart';
import '../report_section_title.dart';
import 'chart_overview_widget.dart';

class Introduction extends StatelessWidget {
  final ChartPlanetState state;

  const Introduction({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: ReportSectionTitle(title: 'Introduction to Your Birth Chart'),
        ),
        const SizedBox(height: 16),
        FadeInLeft(
          delay: const Duration(milliseconds: 200),
          child: Text(
            "This report provides a detailed analysis of the sky at the exact moment of your birth. Your natal chart is a blueprint of your soul, mapping the position of the planets, the sign of the zodiac they were in, and the relationships they formed with one another.",
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
          ),
        ),
        const SizedBox(height: 16),
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return switch (state.status) {
      ChartPlanetStateStatus.loading => _buildLoading(context),
      ChartPlanetStateStatus.failure => _buildError(context),
      ChartPlanetStateStatus.success => _buildChartOverview(context),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildLoading(BuildContext context) {
    return Center(child: CustomShimmer(width: 200, height: 200, radius: 500));
  }

  Widget _buildError(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.width * 0.5,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.onSecondary,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              'Unable to load chart',
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartOverview(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Center(
        child: ChartOverviewWidget(
          size: MediaQuery.of(context).size.width,
          ascendantDegree: 15.0,
          houseCusps: [15, 45, 75, 105, 135, 165, 195, 225, 255, 285, 315, 345],
          planets: state.entity ?? [],
        ),
      ),
    );
  }
}
