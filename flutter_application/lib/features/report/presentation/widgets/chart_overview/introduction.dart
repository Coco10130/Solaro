import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/loading/custom_shimmer.dart';

import '../../../../../config/theme/app_text_styles.dart';
import '../../bloc/ascendant/ascendant_state.dart';
import '../../bloc/natal_chart/natal_chart_state.dart';
import '../report_section_title.dart';
import 'chart_overview_widget.dart';

class Introduction extends StatelessWidget {
  final AscendantState ascendantState;
  final NatalChartState state;
  final bool isReport;

  const Introduction({
    super.key,
    required this.state,
    required this.ascendantState,
    this.isReport = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isReport
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ReportSectionTitle(
                  title: 'Introduction to Your Birth Chart',
                ),
              )
            : const SizedBox.shrink(),
        SizedBox(height: isReport ? 16 : 0),
        isReport
            ? FadeInLeft(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  "This report provides a detailed analysis of the sky at the exact moment of your birth. Your natal chart is a blueprint of your soul, mapping the position of the planets, the sign of the zodiac they were in, and the relationships they formed with one another.",
                  style: AppTextStyles.bodyRegular(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              )
            : const SizedBox.shrink(),
        SizedBox(height: isReport ? 16 : 0),
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return switch (state.status) {
      NatalChartStateStatus.loading => _buildLoading(context),
      NatalChartStateStatus.failure => _buildError(context),
      NatalChartStateStatus.success => _buildChartOverview(context),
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
    final houseCuspLongitudes =
        state.entity?.houseCusp.map((e) => e.longitude).toList() ?? [];
    final degreeString =
        ascendantState.ascendantResponseEntity?.ascendant.ascendantDegree ?? '';
    final ascendantDegree =
        double.tryParse(degreeString.replaceAll('°', '')) ?? 0.0;
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Center(
        child: ChartOverviewWidget(
          size: MediaQuery.of(context).size.width,
          ascendantDegree: ascendantDegree,
          houseCusps: houseCuspLongitudes,
          planets: state.entity?.chartPlanet ?? [],
        ),
      ),
    );
  }
}
