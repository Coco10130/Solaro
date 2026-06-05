import 'package:flutter/material.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class HouseRingPainter {
  const HouseRingPainter._();

  /// Draws the house number ring between [outerR] and [innerR].
  static void draw(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    List<double> houseCusps,
  ) {
    if (houseCusps.length < 12) return;

    for (int i = 0; i < 12; i++) {
      final startA = ChartPaintHelpers.toAngle(houseCusps[i], ascendantDegree);
      final nextA  = ChartPaintHelpers.toAngle(houseCusps[(i + 1) % 12], ascendantDegree);
      final sweep  = ChartPaintHelpers.normaliseSweep(nextA - startA);

      final isAngular = i % 3 == 0;

      // Cusp spoke
      ChartPaintHelpers.drawSpoke(
        canvas, center, innerR, outerR, startA,
        ChartConstants.accentBase.withValues(alpha: isAngular ? 0.45 : 0.18),
        isAngular ? 1.1 : 0.5,
      );

      // House number label
      final midA  = startA + sweep / 2;
      final midR  = (outerR + innerR) / 2;
      final fs    = (outerR - innerR) * 0.52;
      ChartPaintHelpers.drawText(
        canvas,
        '${i + 1}',
        ChartPaintHelpers.pointAt(center, midR, midA),
        ChartConstants.accentBase.withValues(alpha: 0.42),
        fs,
      );
    }

    // AC / DC labels
    _drawAxisLabels(canvas, center, outerR, innerR, ascendantDegree);
  }

  static void _drawAxisLabels(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double asc,
  ) {
    final axisR = (outerR + innerR) / 2;
    final fs    = (outerR - innerR) * 0.44;
    final color = ChartConstants.accentLight.withValues(alpha: 0.65);

    ChartPaintHelpers.drawText(
      canvas, 'AC',
      ChartPaintHelpers.pointAt(center, axisR, ChartPaintHelpers.toAngle(asc, asc)),
      color, fs, fontWeight: FontWeight.w500,
    );
    ChartPaintHelpers.drawText(
      canvas, 'DC',
      ChartPaintHelpers.pointAt(center, axisR, ChartPaintHelpers.toAngle(asc + 180, asc)),
      color, fs, fontWeight: FontWeight.w500,
    );
  }

  /// Draws cusp lines from the house ring inward to [innerR] (core edge).
  static void drawCuspLines(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    List<double> houseCusps,
  ) {
    for (int i = 0; i < houseCusps.length; i++) {
      final a        = ChartPaintHelpers.toAngle(houseCusps[i], ascendantDegree);
      final isAngular = i % 3 == 0;
      ChartPaintHelpers.drawSpoke(
        canvas, center, innerR, outerR, a,
        ChartConstants.accentBase.withValues(alpha: isAngular ? 0.32 : 0.13),
        isAngular ? 0.9 : 0.4,
      );
    }
  }
}