import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/report/presentation/widgets/chart_overview/chart_overview_widget.dart';
import 'package:flutter_application/features/report/presentation/widgets/report_section_title.dart';

import '../../../domain/entity/chart_planet_entity.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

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
        _buildChartOverview(context),
      ],
    );
  }

  Widget _buildChartOverview(BuildContext context) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Center(
        child: ChartOverviewWidget(
          size: MediaQuery.of(context).size.width,
          ascendantDegree: 15.0, // from AscendantBloc
          houseCusps: [
            15,
            45,
            75,
            105,
            135,
            165,
            195,
            225,
            255,
            285,
            315,
            345,
          ], // from AscendantBloc
          planets: [
            ChartPlanetEntity(
              symbol: '☉',
              name: 'Sun',
              longitude: 125.0,
              color: Color(0xFFFDD835),
            ),
            ChartPlanetEntity(
              symbol: '☽',
              name: 'Moon',
              longitude: 210.0,
              color: Color(0xFFB0BEC5),
            ),
            ChartPlanetEntity(
              symbol: '☿',
              name: 'Mercury',
              longitude: 110.0,
              color: Color(0xFFFFB74D),
            ),
            ChartPlanetEntity(
              symbol: '♀',
              name: 'Venus',
              longitude: 80.0,
              color: Color(0xFFE91E63),
            ),
            ChartPlanetEntity(
              symbol: '♂',
              name: 'Mars',
              longitude: 300.0,
              color: Color(0xFFEF5350),
            ),
            ChartPlanetEntity(
              symbol: '♃',
              name: 'Jupiter',
              longitude: 55.0,
              color: Color(0xFFFF8A65),
            ),
            ChartPlanetEntity(
              symbol: '♄',
              name: 'Saturn',
              longitude: 240.0,
              color: Color(0xFF78909C),
            ),
          ],
        ),
      ),
    );
  }
}
