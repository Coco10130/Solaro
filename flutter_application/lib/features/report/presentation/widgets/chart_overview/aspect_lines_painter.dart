import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class AspectLinesPainter {
  const AspectLinesPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double coreR,
    double ascendantDegree,
    List<ChartPlanetEntity> planets,
    bool isDark,
  ) {
    if (planets.length < 2) return;

    for (int i = 0; i < planets.length; i++) {
      for (int j = i + 1; j < planets.length; j++) {
        var diff = (planets[i].longitude - planets[j].longitude).abs() % 360;
        if (diff > 180) diff = 360 - diff;

        for (final entry in ChartConstants.aspectColors.entries) {
          if ((diff - entry.key).abs() <= ChartConstants.aspectOrb) {
            final a1 = ChartPaintHelpers.toAngle(
              planets[i].longitude,
              ascendantDegree,
            );
            final a2 = ChartPaintHelpers.toAngle(
              planets[j].longitude,
              ascendantDegree,
            );
            canvas.drawLine(
              ChartPaintHelpers.pointAt(center, coreR * 0.98, a1),
              ChartPaintHelpers.pointAt(center, coreR * 0.98, a2),
              ChartPaintHelpers.stroke(
                entry.value.withValues(alpha: isDark ? 0.5 : 0.35),
                0.8,
              ),
            );
            break;
          }
        }
      }
    }
  }
}
