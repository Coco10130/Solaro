import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';

import 'aspect_lines_painter.dart';
import 'chart_constants.dart';
import 'chart_paint_helper.dart';
import 'constellation_band_painter.dart';
import 'house_ring_painter.dart';
import 'planets_painter.dart';
import 'zodiac_ring_painter.dart';

class ChartOverviewPainter extends CustomPainter {
  final double ascendantDegree;
  final List<double> houseCusps;
  final List<ChartPlanetEntity> planets;
  final String? selectedPlanetName;

  const ChartOverviewPainter({
    super.repaint,
    required this.ascendantDegree,
    required this.houseCusps,
    required this.planets,
    this.selectedPlanetName,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final R = min(size.width, size.height) / 2 * 0.968;

    final rNmOut = R * ChartConstants.kNmOut;
    // final rNmIn  = R * ChartConstants.kNmIn;
    // final rZOut  = R * ChartConstants.kZOut;
    // final rZIn   = R * ChartConstants.kZIn;
    final rCoOut = R * ChartConstants.kCoOut;
    final rCoIn  = R * ChartConstants.kCoIn;
    final rPl    = R * ChartConstants.kPlanet;
    final rHOut  = R * ChartConstants.kHOut;
    final rHIn   = R * ChartConstants.kHIn;
    final rCore  = R * ChartConstants.kCore;
    final rCoreI = R * ChartConstants.kCoreI;

    // 1. Background
    canvas.drawCircle(center, R, ChartPaintHelpers.fill(ChartConstants.chartBg));

    // 2. Grid texture
    _drawGrid(canvas, center, R);

    // 3. Subtle radial gradient overlay (darkCard at edge → transparent at 70%)
    _drawVignette(canvas, center, R);

    // 4. Outer dot rim
    _drawDotRim(canvas, center, R);

    // 5. Outermost ring border
    ChartPaintHelpers.drawRing(
      canvas, center, rNmOut,
      ChartConstants.accentBase.withValues(alpha: 0.55), 1.4,
    );

    // 6. Zodiac bands (name + glyph + date)
    ZodiacRingPainter.draw(canvas, center, R, ascendantDegree);

    // 7. Constellation band
    ConstellationBandPainter.draw(canvas, center, rCoOut, rCoIn, ascendantDegree);

    // 8. Planet symbols
    PlanetsPainter.draw(
      canvas, center, rPl, rCoIn,
      ascendantDegree, planets, selectedPlanetName,
    );

    ChartPaintHelpers.drawRing(
      canvas, center, rHOut,
      ChartConstants.accentBase.withValues(alpha: 0.30), 0.7,
    );

    // 9. House ring
    HouseRingPainter.draw(
      canvas, center, rHOut, rHIn,
      ascendantDegree, houseCusps,
    );

    ChartPaintHelpers.drawRing(
      canvas, center, rHIn,
      ChartConstants.strokeBase.withValues(alpha: 0.50), 0.6,
    );

    // 10. Core (clipped aspect lines + starfield)
    _drawCore(canvas, center, rCore);

    // 11. Cusp lines into core
    HouseRingPainter.drawCuspLines(
      canvas, center, rCore, rHIn,
      ascendantDegree, houseCusps,
    );

    // 12. Core ring borders
    ChartPaintHelpers.drawRing(
      canvas, center, rCore,
      ChartConstants.accentBase.withValues(alpha: 0.38), 0.9,
    );
    ChartPaintHelpers.drawRing(
      canvas, center, rCoreI,
      ChartConstants.accentBase.withValues(alpha: 0.18), 0.5,
    );

    // 13. Centre dot
    canvas.drawCircle(
      center, 4.0,
      ChartPaintHelpers.fill(ChartConstants.accentBase.withValues(alpha: 0.55)),
    );
    canvas.drawCircle(
      center, 2.0,
      ChartPaintHelpers.fill(ChartConstants.accentLight),
    );
  }

  void _drawGrid(Canvas canvas, Offset center, double R) {
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: R)));
    final paint = ChartPaintHelpers.stroke(
      ChartConstants.accentBase.withValues(alpha: 0.04), 0.5,
    );
    const step = 20.0;
    for (double x = center.dx % step; x < center.dx + R; x += step) {
      canvas.drawLine(Offset(x, center.dy - R), Offset(x, center.dy + R), paint);
    }
    for (double y = center.dy % step; y < center.dy + R; y += step) {
      canvas.drawLine(Offset(center.dx - R, y), Offset(center.dx + R, y), paint);
    }
    canvas.restore();
  }

  void _drawVignette(Canvas canvas, Offset center, double R) {
    // Subtle inner-edge darkening using concentric rings with increasing opacity
    for (int i = 0; i < 4; i++) {
      final t = i / 3.0; // 0 → 1
      final r = R * (0.72 + t * 0.28); // 0.72R → R
      canvas.drawCircle(
        center, r,
        Paint()
          ..color = ChartConstants.chartBg.withValues(alpha: t * 0.30)
          ..style = PaintingStyle.stroke
          ..strokeWidth = R * 0.07,
      );
    }
  }

  void _drawDotRim(Canvas canvas, Offset center, double R) {
    final rimR = R * 0.976;
    for (int i = 0; i < 120; i++) {
      final a   = (i / 120) * 2 * pi;
      final big = i % 10 == 0;
      final med = i % 5 == 0;
      canvas.drawCircle(
        ChartPaintHelpers.pointAt(center, rimR * (big ? 0.992 : 0.996), a),
        big ? 1.8 : med ? 1.1 : 0.65,
        ChartPaintHelpers.fill(
          ChartConstants.accentBase.withValues(
            alpha: big ? 0.75 : med ? 0.42 : 0.18,
          ),
        ),
      );
    }
  }

  void _drawCore(Canvas canvas, Offset center, double rCore) {
    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: rCore)),
    );

    // darkCard fill inside core for depth
    canvas.drawCircle(
      center, rCore,
      ChartPaintHelpers.fill(ChartConstants.chartCard.withValues(alpha: 0.60)),
    );

    // Aspect lines
    AspectLinesPainter.draw(canvas, center, rCore, ascendantDegree, planets);

    // Starfield
    for (int i = 0; i < 28; i++) {
      final a = (i / 28) * 2 * pi + (i % 3) * 0.4;
      final r = rCore * (0.14 + (i % 5) * 0.15);
      final big = i % 7 == 0;
      final med = i % 3 == 0;
      canvas.drawCircle(
        ChartPaintHelpers.pointAt(center, r, a),
        big ? 1.5 : med ? 1.0 : 0.55,
        ChartPaintHelpers.fill(
          ChartConstants.labelPrimary.withValues(
            alpha: big ? 0.50 : med ? 0.28 : 0.12,
          ),
        ),
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(ChartOverviewPainter old) =>
      old.ascendantDegree != ascendantDegree ||
      old.houseCusps != houseCusps ||
      old.planets != planets ||
      old.selectedPlanetName != selectedPlanetName;
}