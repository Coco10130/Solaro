import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';

class PlanetsPainter {
  const PlanetsPainter._();

  static void draw(
    Canvas canvas,
    Offset center,
    double ringR,
    double constInnerR,
    double ascendantDegree,
    List<ChartPlanetEntity> planets,
    String? selectedPlanetName,
  ) {
    if (planets.isEmpty) return;

    final sorted = [...planets]..sort((a, b) => a.longitude.compareTo(b.longitude));
    final angles = sorted
        .map((p) => ChartPaintHelpers.toAngle(p.longitude, ascendantDegree))
        .toList();

    // Spread overlapping symbols — fixed: guard against zero-diff infinite loop
    for (int i = 1; i < angles.length; i++) {
      var diff = angles[i] - angles[i - 1];
      // Normalise to [-2π, 0]
      int guard = 0;
      while (diff > 1e-9 && guard++ < 100) {
        diff -= 2 * pi;
      }
      if (diff.abs() < ChartConstants.minPlanetGap) {
        angles[i] = angles[i - 1] - ChartConstants.minPlanetGap;
      }
    }

    for (int i = 0; i < sorted.length; i++) {
      final planet     = sorted[i];
      final trueAngle  = ChartPaintHelpers.toAngle(planet.longitude, ascendantDegree);
      final displayAngle = angles[i];
      final pos        = ChartPaintHelpers.pointAt(center, ringR, displayAngle);
      final isSel      = planet.name == selectedPlanetName;

      // Tick line: true longitude edge → near planet symbol
      canvas.drawLine(
        ChartPaintHelpers.pointAt(center, constInnerR * 0.99, trueAngle),
        ChartPaintHelpers.pointAt(center, ringR + 10, trueAngle),
        ChartPaintHelpers.stroke(ChartConstants.accentBase.withValues(alpha: 0.25), 0.6),
      );

      if (isSel) {
        // Outer glow ring
        canvas.drawCircle(
          pos, 13,
          ChartPaintHelpers.stroke(planet.color.withValues(alpha: 0.55), 1.5),
        );
        canvas.drawCircle(
          pos, 13,
          ChartPaintHelpers.fill(planet.color.withValues(alpha: 0.12)),
        );
        // Inner warm fill
        canvas.drawCircle(
          pos, 9,
          ChartPaintHelpers.fill(planet.color.withValues(alpha: 0.22)),
        );
      } else {
        canvas.drawCircle(
          pos, 9,
          ChartPaintHelpers.fill(ChartConstants.accentBase.withValues(alpha: 0.07)),
        );
      }

      // Symbol
      ChartPaintHelpers.drawText(
        canvas,
        planet.symbol,
        pos,
        isSel ? planet.color : ChartConstants.accentBase.withValues(alpha: 0.72),
        isSel ? 15.0 : 13.0,
      );
    }
  }
}