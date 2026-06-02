import 'dart:math';
import 'package:flutter/material.dart';
import 'chart_paint_helper.dart';

class HouseRingPainter {
  const HouseRingPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    List<double> houseCusps,
    Color foreground,
  ) {
    if (houseCusps.length < 12) return;

    for (int i = 0; i < 12; i++) {
      final startAngle = ChartPaintHelpers.toAngle(
        houseCusps[i],
        ascendantDegree,
      );
      final nextAngle = ChartPaintHelpers.toAngle(
        houseCusps[(i + 1) % 12],
        ascendantDegree,
      );

      // Normalise sweep to [-2π, 0] (counter-clockwise)
      var sweep = nextAngle - startAngle;
      while (sweep > 0) {
        sweep -= 2 * pi;
      }
      while (sweep < -2 * pi) {
        sweep += 2 * pi;
      }

      // Cusp divider
      final isAngular = i % 3 == 0;
      canvas.drawLine(
        ChartPaintHelpers.pointAt(center, innerR, startAngle),
        ChartPaintHelpers.pointAt(center, outerR, startAngle),
        ChartPaintHelpers.stroke(
          foreground.withValues(alpha: isAngular ? 0.45 : 0.2),
          isAngular ? 1.2 : 0.6,
        ),
      );

      // House number
      final midAngle = startAngle + sweep / 2;
      final midR = (outerR + innerR) / 2;
      ChartPaintHelpers.drawText(
        canvas,
        '${i + 1}',
        ChartPaintHelpers.pointAt(center, midR, midAngle),
        foreground.withValues(alpha: 0.45),
        (outerR - innerR) * 0.52,
      );
    }
  }

  /// Draws cusp lines from house ring down into the core circle.
  static void drawCuspLines(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    List<double> houseCusps,
    Color foreground,
  ) {
    for (int i = 0; i < houseCusps.length; i++) {
      final angle = ChartPaintHelpers.toAngle(houseCusps[i], ascendantDegree);
      final isAngular = i % 3 == 0;
      canvas.drawLine(
        ChartPaintHelpers.pointAt(center, innerR, angle),
        ChartPaintHelpers.pointAt(center, outerR, angle),
        ChartPaintHelpers.stroke(
          foreground.withValues(alpha: isAngular ? 0.35 : 0.15),
          isAngular ? 1.0 : 0.5,
        ),
      );
    }
  }
}
