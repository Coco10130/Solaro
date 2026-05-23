import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';

import 'aspect_lines_painter.dart';
import 'axis_labels_painter.dart';
import 'chart_paint_helper.dart';
import 'house_ring_painter.dart';
import 'planets_painter.dart';
import 'zodiac_ring_painter.dart';

class ChartOverviewPainter extends CustomPainter {
  final double ascendantDegree;
  final List<double> houseCusps;
  final List<ChartPlanetEntity> planets;
  final bool isDark;

  ChartOverviewPainter({
    super.repaint,
    required this.ascendantDegree,
    required this.houseCusps,
    required this.planets,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final R = min(size.width, size.height) / 2 * 0.97;
    final fg = isDark ? Colors.white : const Color(0xFF1A1A2E);

    final zodiacOuter = R;
    final zodiacInner = R * 0.78; // = house outer
    final houseInner = R * 0.62;
    final planetRing = R * 0.50;
    final coreCircle = R * 0.36;

    ZodiacRingPainter.draw(
      canvas,
      center,
      zodiacOuter,
      zodiacInner,
      ascendantDegree,
      isDark,
      fg,
    );

    _ring(canvas, center, zodiacInner, fg);

    HouseRingPainter.draw(
      canvas,
      center,
      zodiacInner,
      houseInner,
      ascendantDegree,
      houseCusps,
      fg,
    );

    _ring(canvas, center, houseInner, fg);

    AspectLinesPainter.draw(
      canvas,
      center,
      coreCircle,
      ascendantDegree,
      planets,
      isDark,
    );

    HouseRingPainter.drawCuspLines(
      canvas,
      center,
      houseInner,
      coreCircle,
      ascendantDegree,
      houseCusps,
      fg,
    );

    _ring(canvas, center, coreCircle, fg);

    PlanetsPainter.draw(
      canvas,
      center,
      planetRing,
      houseInner,
      ascendantDegree,
      planets,
      isDark,
    );

    AxisLabelsPainter.draw(
      canvas,
      center,
      houseInner,
      coreCircle,
      ascendantDegree,
      fg,
    );
  }

  void _ring(Canvas canvas, Offset center, double radius, Color fg) {
    canvas.drawCircle(
      center,
      radius,
      ChartPaintHelpers.stroke(fg.withValues(alpha: 0.15), 0.8),
    );
  }

  @override
  bool shouldRepaint(ChartOverviewPainter old) =>
      old.ascendantDegree != ascendantDegree ||
      old.houseCusps != houseCusps ||
      old.planets != planets ||
      old.isDark != isDark;
}
