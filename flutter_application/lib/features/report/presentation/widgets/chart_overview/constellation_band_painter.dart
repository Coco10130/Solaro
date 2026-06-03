import 'dart:math';
import 'package:flutter/material.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class ConstellationBandPainter {
  const ConstellationBandPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
  ) {
    final bandR = (outerR + innerR) / 2;
    final scale = (outerR - innerR) * 0.030;

    for (int i = 0; i < 12; i++) {
      final midA   = ChartPaintHelpers.toAngle(i * 30.0 + 15.0, ascendantDegree);
      final origin = ChartPaintHelpers.pointAt(center, bandR, midA);
      final dots   = ChartConstants.constellationDots[i];
      final color  = ChartConstants.elementColors[i];

      double minX = dots[0][0], maxX = dots[0][0];
      double minY = dots[0][1], maxY = dots[0][1];
      for (final d in dots) {
        if (d[0] < minX) minX = d[0];
        if (d[0] > maxX) maxX = d[0];
        if (d[1] < minY) minY = d[1];
        if (d[1] > maxY) maxY = d[1];
      }
      final bbx = (minX + maxX) / 2;
      final bby = (minY + maxY) / 2;

      canvas.save();
      canvas.translate(origin.dx, origin.dy);
      canvas.rotate(midA + pi / 2);

      // Connector lines — element color at low opacity
      final linePaint = ChartPaintHelpers.stroke(
        color.withValues(alpha: 0.25), 0.7,
      );
      for (int d = 1; d < dots.length; d++) {
        canvas.drawLine(
          Offset((dots[d - 1][0] - bbx) * scale, (dots[d - 1][1] - bby) * scale),
          Offset((dots[d][0] - bbx) * scale, (dots[d][1] - bby) * scale),
          linePaint,
        );
      }

      // Star dots — element color, brightest for lead star
      for (int d = 0; d < dots.length; d++) {
        final dx     = (dots[d][0] - bbx) * scale;
        final dy     = (dots[d][1] - bby) * scale;
        final radius = d == 0 ? 2.0 : d < 3 ? 1.3 : 0.9;
        final alpha  = d == 0 ? 0.90 : d < 3 ? 0.60 : 0.35;
        canvas.drawCircle(
          Offset(dx, dy),
          radius,
          ChartPaintHelpers.fill(color.withValues(alpha: alpha)),
        );
      }

      canvas.restore();

      // Sector divider
      ChartPaintHelpers.drawSpoke(
        canvas, center, innerR, outerR,
        ChartPaintHelpers.toAngle(i * 30.0, ascendantDegree),
        ChartConstants.accentBase.withValues(alpha: 0.20), 0.45,
      );
    }

    ChartPaintHelpers.drawRing(canvas, center, outerR,
      ChartConstants.accentBase.withValues(alpha: 0.22), 0.55);
    ChartPaintHelpers.drawRing(canvas, center, innerR,
      ChartConstants.accentBase.withValues(alpha: 0.20), 0.50);
  }
}