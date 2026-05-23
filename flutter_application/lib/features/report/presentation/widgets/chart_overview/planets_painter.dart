import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/chart_overview/chart_paint_helper.dart';
import 'chart_constants.dart';

class PlanetsPainter {
  const PlanetsPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double ringR,
    double houseInnerR,
    double ascendantDegree,
    List<ChartPlanetEntity> planets,
    bool isDark,
  ) {
    if (planets.isEmpty) return;

    final sorted = [...planets]
      ..sort((a, b) => a.longitude.compareTo(b.longitude));
    final angles = sorted
        .map((p) => ChartPaintHelpers.toAngle(p.longitude, ascendantDegree))
        .toList();

    // Spread overlapping symbols
    for (int i = 1; i < angles.length; i++) {
      var diff = angles[i] - angles[i - 1];
      while (diff > 0) {
        diff -= 2 * 3.141592653589793;
      }
      while (diff < -2 * 3.141592653589793) {
        diff += 2 * 3.141592653589793;
      }
      if (diff.abs() < ChartConstants.minPlanetGap) {
        angles[i] = angles[i - 1] - ChartConstants.minPlanetGap;
      }
    }

    for (int i = 0; i < sorted.length; i++) {
      final planet = sorted[i];
      final trueAngle = ChartPaintHelpers.toAngle(
        planet.longitude,
        ascendantDegree,
      );
      final displayAngle = angles[i];
      final pos = ChartPaintHelpers.pointAt(center, ringR, displayAngle);

      // Tick line: true longitude → planet symbol
      canvas.drawLine(
        ChartPaintHelpers.pointAt(center, houseInnerR * 1.01, trueAngle),
        ChartPaintHelpers.pointAt(center, ringR + 6, trueAngle),
        ChartPaintHelpers.stroke(planet.color.withValues(alpha: 0.4), 0.7),
      );

      // Glow
      canvas.drawCircle(
        pos,
        9.0,
        ChartPaintHelpers.fill(
          planet.color.withValues(alpha: isDark ? 0.18 : 0.10),
        ),
      );

      // Symbol
      ChartPaintHelpers.drawText(
        canvas,
        planet.symbol,
        pos,
        planet.color,
        13.0,
      );
    }
  }
}
