import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';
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
  ) {
    if (planets.length < 2) return;

    for (int i = 0; i < planets.length; i++) {
      for (int j = i + 1; j < planets.length; j++) {
        var diff = (planets[i].longitude - planets[j].longitude).abs() % 360;
        if (diff > 180) diff = 360 - diff;

        for (final entry in ChartConstants.aspectColors.entries) {
          if ((diff - entry.key).abs() <= ChartConstants.aspectOrb) {
            final a1 = ChartPaintHelpers.toAngle(planets[i].longitude, ascendantDegree);
            final a2 = ChartPaintHelpers.toAngle(planets[j].longitude, ascendantDegree);

            final paint = Paint()
              ..color = entry.value.withValues(alpha: 0.45)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 0.75
              ..strokeCap = StrokeCap.round;

            // Dashed lines via path effect workaround: draw segmented
            final dashes = ChartConstants.aspectDashes[entry.key] ?? [];
            if (dashes.isEmpty) {
              canvas.drawLine(
                ChartPaintHelpers.pointAt(center, coreR * 0.97, a1),
                ChartPaintHelpers.pointAt(center, coreR * 0.97, a2),
                paint,
              );
            } else {
              _drawDashedLine(
                canvas,
                ChartPaintHelpers.pointAt(center, coreR * 0.97, a1),
                ChartPaintHelpers.pointAt(center, coreR * 0.97, a2),
                paint,
                dashes[0],
                dashes[1],
              );
            }
            break;
          }
        }
      }
    }
  }

  static void _drawDashedLine(
    Canvas canvas,
    Offset p1,
    Offset p2,
    Paint paint,
    double dashLen,
    double gapLen,
  ) {
    final total = (p2 - p1).distance;
    final dir   = (p2 - p1) / total;
    double traveled = 0;
    bool drawing = true;

    while (traveled < total) {
      final seg = drawing ? dashLen : gapLen;
      final end = (traveled + seg).clamp(0.0, total);
      if (drawing) {
        canvas.drawLine(p1 + dir * traveled, p1 + dir * end, paint);
      }
      traveled = end;
      drawing = !drawing;
    }
  }
}