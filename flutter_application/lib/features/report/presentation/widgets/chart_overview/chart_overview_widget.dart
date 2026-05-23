import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/chart_overview/chart_overview_painter.dart';

class ChartOverviewWidget extends StatelessWidget {
  final double ascendantDegree;
  final List<double> houseCusps; // 12 cusp degrees in ecliptic longitude
  final List<ChartPlanetEntity> planets;
  final double size;

  const ChartOverviewWidget({
    super.key,
    required this.ascendantDegree,
    required this.houseCusps,
    required this.planets,
    this.size = 280,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: ChartOverviewPainter(
          ascendantDegree: ascendantDegree,
          houseCusps: houseCusps,
          planets: planets,
          isDark: isDark,
        ),
      ),
    );
  }
}
