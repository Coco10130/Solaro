import 'package:flutter/material.dart';

import 'chart_paint_helper.dart';

class AxisLabelsPainter {
  const AxisLabelsPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    Color foreground,
  ) {
    final ascAngle = ChartPaintHelpers.toAngle(
      ascendantDegree,
      ascendantDegree,
    );
    final dscAngle = ChartPaintHelpers.toAngle(
      ascendantDegree + 180,
      ascendantDegree,
    );
    final midR = (outerR + innerR) / 2;
    final fontSize = (outerR - innerR) * 0.45;

    ChartPaintHelpers.drawText(
      canvas,
      'AC',
      ChartPaintHelpers.pointAt(center, midR, ascAngle),
      foreground.withValues(alpha: 0.6),
      fontSize,
    );

    ChartPaintHelpers.drawText(
      canvas,
      'DC',
      ChartPaintHelpers.pointAt(center, midR, dscAngle),
      foreground.withValues(alpha: 0.6),
      fontSize,
    );
  }
}
