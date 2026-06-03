import 'dart:math';
import 'package:flutter/material.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class ZodiacRingPainter {
  const ZodiacRingPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double R,
    double ascendantDegree,
  ) {
    _drawNameBand(canvas, center,
      R * ChartConstants.kNmOut, R * ChartConstants.kNmIn, ascendantDegree);
    _drawGlyphRing(canvas, center,
      R * ChartConstants.kZOut,  R * ChartConstants.kZIn,  ascendantDegree);
    _drawDateBand(canvas, center,
      R * ChartConstants.kDtOut, R * ChartConstants.kDtIn, ascendantDegree);
  }

  // ── Name band ─────────────────────────────────────────────────────────────

  static void _drawNameBand(
    Canvas canvas, Offset center,
    double outer, double inner, double asc,
  ) {
    // Degree tick marks
    for (int i = 0; i < 72; i++) {
      final a      = ChartPaintHelpers.toAngle(i * 5.0, asc);
      final isMain = i % 6 == 0;
      ChartPaintHelpers.drawSpoke(
        canvas, center,
        inner, inner - (isMain ? 6.0 : 3.5), a,
        ChartConstants.accentBase.withValues(alpha: isMain ? 0.35 : 0.15),
        0.5,
      );
    }

    for (int i = 0; i < 12; i++) {
      final startA = ChartPaintHelpers.toAngle(i * 30.0, asc);
      final midA   = ChartPaintHelpers.toAngle(i * 30.0 + 15.0, asc);
      final bandR  = (outer + inner) / 2;

      // Sector divider
      ChartPaintHelpers.drawSpoke(
        canvas, center, inner, outer, startA,
        ChartConstants.accentBase.withValues(alpha: 0.30), 0.6,
      );

      // Rotated name label
      final pos   = ChartPaintHelpers.pointAt(center, bandR, midA);
      double deg  = midA * 180 / pi + 90;
      final normA = ((midA % (2 * pi)) + 2 * pi) % (2 * pi);
      if (normA > pi / 2 && normA < 3 * pi / 2) deg += 180;

      ChartPaintHelpers.drawRotatedText(
        canvas,
        ChartConstants.zodiacNames[i],
        pos, deg,
        ChartConstants.labelSecondary.withValues(alpha: 0.80),
        7.0,
        fontWeight: FontWeight.w600,
      );
    }

    ChartPaintHelpers.drawRing(
      canvas, center, inner,
      ChartConstants.accentBase.withValues(alpha: 0.30), 0.7,
    );
  }

  // ── Glyph ring ────────────────────────────────────────────────────────────

  static void _drawGlyphRing(
    Canvas canvas, Offset center,
    double outer, double inner, double asc,
  ) {
    for (int i = 0; i < 12; i++) {
      final startA = ChartPaintHelpers.toAngle(i * 30.0, asc);
      final sweep  = ChartPaintHelpers.normaliseSweep(
        ChartPaintHelpers.toAngle((i + 1) * 30.0, asc) - startA,
      );
      final midA  = startA + sweep / 2;
      final color = ChartConstants.elementColors[i];

      // Sector fill
      final path = Path()
        ..moveTo(center.dx + outer * cos(startA), center.dy + outer * sin(startA))
        ..arcTo(Rect.fromCircle(center: center, radius: outer), startA, sweep, false)
        ..lineTo(center.dx + inner * cos(startA + sweep), center.dy + inner * sin(startA + sweep))
        ..arcTo(Rect.fromCircle(center: center, radius: inner), startA + sweep, -sweep, false)
        ..close();

      canvas.drawPath(path, ChartPaintHelpers.fill(color.withValues(alpha: 0.14)));
      canvas.drawPath(path, ChartPaintHelpers.stroke(color.withValues(alpha: 0.30), 0.5));

      // Sector divider
      ChartPaintHelpers.drawSpoke(
        canvas, center, inner, outer, startA,
        ChartConstants.accentBase.withValues(alpha: 0.28), 0.6,
      );

      // Glyph — colored per element
      ChartPaintHelpers.drawText(
        canvas,
        ChartConstants.zodiacGlyphs[i],
        ChartPaintHelpers.pointAt(center, (outer + inner) / 2, midA),
        color.withValues(alpha: 0.90),
        (outer - inner) * 0.58,
      );
    }

    ChartPaintHelpers.drawRing(
      canvas, center, inner,
      ChartConstants.accentBase.withValues(alpha: 0.28), 0.7,
    );
  }

  // ── Date band ─────────────────────────────────────────────────────────────

  static void _drawDateBand(
    Canvas canvas, Offset center,
    double outer, double inner, double asc,
  ) {
    for (int i = 0; i < 36; i++) {
      ChartPaintHelpers.drawSpoke(
        canvas, center,
        outer, outer - 3.0,
        ChartPaintHelpers.toAngle(i * 10.0, asc),
        ChartConstants.accentBase.withValues(alpha: 0.15), 0.45,
      );
    }

    for (int i = 0; i < 12; i++) {
      final startA = ChartPaintHelpers.toAngle(i * 30.0, asc);
      final midA   = ChartPaintHelpers.toAngle(i * 30.0 + 15.0, asc);
      final dateR  = (outer + inner) / 2;

      ChartPaintHelpers.drawSpoke(
        canvas, center, inner, outer, startA,
        ChartConstants.accentBase.withValues(alpha: 0.18), 0.45,
      );

      final pos   = ChartPaintHelpers.pointAt(center, dateR, midA);
      double deg  = midA * 180 / pi + 90;
      final normA = ((midA % (2 * pi)) + 2 * pi) % (2 * pi);
      if (normA > pi / 2 && normA < 3 * pi / 2) deg += 180;

      ChartPaintHelpers.drawRotatedText(
        canvas,
        ChartConstants.zodiacDates[i],
        pos, deg,
        ChartConstants.labelSecondary.withValues(alpha: 0.35),
        5.5,
      );
    }

    ChartPaintHelpers.drawRing(canvas, center, outer,
      ChartConstants.accentBase.withValues(alpha: 0.22), 0.6);
    ChartPaintHelpers.drawRing(canvas, center, inner,
      ChartConstants.accentBase.withValues(alpha: 0.18), 0.5);
  }
}