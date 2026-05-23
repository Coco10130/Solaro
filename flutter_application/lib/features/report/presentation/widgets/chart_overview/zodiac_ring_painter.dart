import 'dart:math';
import 'package:flutter/material.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class ZodiacRingPainter {
  const ZodiacRingPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double outerR,
    double innerR,
    double ascendantDegree,
    bool isDark,
    Color foreground,
  ) {
    const sweep = -30.0 * pi / 180;

    for (int i = 0; i < 12; i++) {
      final startAngle = ChartPaintHelpers.toAngle(i * 30.0, ascendantDegree);
      final color = ChartConstants.elementColors[i];

      // Segment
      final path = Path()
        ..moveTo(
          center.dx + outerR * cos(startAngle),
          center.dy + outerR * sin(startAngle),
        )
        ..arcTo(
          Rect.fromCircle(center: center, radius: outerR),
          startAngle,
          sweep,
          false,
        )
        ..lineTo(
          center.dx + innerR * cos(startAngle + sweep),
          center.dy + innerR * sin(startAngle + sweep),
        )
        ..arcTo(
          Rect.fromCircle(center: center, radius: innerR),
          startAngle + sweep,
          -sweep,
          false,
        )
        ..close();

      canvas.drawPath(
        path,
        ChartPaintHelpers.fill(color.withValues(alpha: isDark ? 0.22 : 0.13)),
      );
      canvas.drawPath(
        path,
        ChartPaintHelpers.stroke(color.withValues(alpha: 0.35), 0.6),
      );

      // Glyph
      final midAngle = startAngle + sweep / 2;
      final midR = (outerR + innerR) / 2;
      ChartPaintHelpers.drawText(
        canvas,
        ChartConstants.zodiacGlyphs[i],
        ChartPaintHelpers.pointAt(center, midR, midAngle),
        color,
        (outerR - innerR) * 0.52,
      );
    }
  }
}
