import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class SpaceChartPainter extends CustomPainter {
  final Animation<double> animation;

  SpaceChartPainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    _drawStars(canvas, size);
    _drawOuterRing(canvas, center, radius);
    _drawConcentricCircles(canvas, center, radius);
    _drawRadialLines(canvas, center, radius);
    _drawZodiacSymbols(canvas, center, radius);
    _drawAspectLines(canvas, center, radius);
    _drawPlanets(canvas, center, radius);
    _drawCenterGlow(canvas, center);
  }

  // ─── Stars ─────────────────────────────────────────────────────────────────

  void _drawStars(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final rng = Random(42);

    for (int i = 0; i < 80; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final starRadius = rng.nextDouble() * 1.2 + 0.3;
      final opacity = rng.nextDouble() * 0.6 + 0.2;

      // Subtle twinkle
      final twinkle = 0.5 + 0.5 * sin(animation.value * 2 * pi * (i % 5 + 1));
      paint.color = Colors.white.withValues(alpha: opacity * twinkle);
      canvas.drawCircle(Offset(x, y), starRadius, paint);
    }
  }

  // ─── Outer ring ────────────────────────────────────────────────────────────

  void _drawOuterRing(Canvas canvas, Offset center, double radius) {
    // Outer glow ring
    final glowPaint = Paint()
      ..color = const Color(0xFF9B59B6).withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(center, radius, glowPaint);

    // Solid outer ring
    final ringPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, radius, ringPaint);

    // Degree tick marks
    final tickPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..strokeWidth = 0.8;

    for (int i = 0; i < 72; i++) {
      final angle = i * 5 * pi / 180;
      final isMajor = i % 6 == 0;
      final innerR = radius - (isMajor ? 8 : 4);
      final p1 = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );
      final p2 = Offset(
        center.dx + innerR * cos(angle),
        center.dy + innerR * sin(angle),
      );
      tickPaint.color = Colors.white.withValues(alpha: isMajor ? 0.5 : 0.2);
      tickPaint.strokeWidth = isMajor ? 1.2 : 0.6;
      canvas.drawLine(p1, p2, tickPaint);
    }
  }

  // ─── Concentric circles ────────────────────────────────────────────────────

  void _drawConcentricCircles(Canvas canvas, Offset center, double radius) {
    final ratios = [0.35, 0.6, 0.82];
    final opacities = [0.25, 0.2, 0.15];

    for (int i = 0; i < ratios.length; i++) {
      // Glow
      final glowPaint = Paint()
        ..color = const Color(0xFF8E44AD).withValues(alpha: 0.08)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawCircle(center, radius * ratios[i], glowPaint);

      // Line
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: opacities[i])
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8;
      canvas.drawCircle(center, radius * ratios[i], paint);
    }
  }

  // ─── Radial lines ──────────────────────────────────────────────────────────

  void _drawRadialLines(Canvas canvas, Offset center, double radius) {
    for (int i = 0; i < 12; i++) {
      final angle = i * 30 * pi / 180;
      final isMajor = i % 3 == 0;

      final paint = Paint()
        ..color = Colors.white.withValues(alpha: isMajor ? 0.2 : 0.08)
        ..strokeWidth = isMajor ? 0.8 : 0.4;

      canvas.drawLine(
        Offset(
          center.dx + radius * 0.35 * cos(angle),
          center.dy + radius * 0.35 * sin(angle),
        ),
        Offset(
          center.dx + radius * cos(angle),
          center.dy + radius * sin(angle),
        ),
        paint,
      );
    }
  }

  // ─── Zodiac symbols ────────────────────────────────────────────────────────

  void _drawZodiacSymbols(Canvas canvas, Offset center, double radius) {
    const symbols = [
      '♈',
      '♉',
      '♊',
      '♋',
      '♌',
      '♍',
      '♎',
      '♏',
      '♐',
      '♑',
      '♒',
      '♓',
    ];
    for (int i = 0; i < 12; i++) {
      final angle = (i * 30 - 75) * pi / 180;
      final pos = Offset(
        center.dx + radius * 0.91 * cos(angle),
        center.dy + radius * 0.91 * sin(angle),
      );
      _drawText(
        canvas,
        pos,
        symbols[i],
        Colors.white.withValues(alpha: 0.45),
        fontSize: 10,
      );
    }
  }

  // ─── Aspect lines ──────────────────────────────────────────────────────────

  void _drawAspectLines(Canvas canvas, Offset center, double radius) {
    final aspectConfigs = [
      (
        angles: [0.0, 120.0, 240.0],
        color: const Color(0xFF3498DB),
        opacity: 0.35,
      ),
      (
        angles: [45.0, 135.0, 225.0, 315.0],
        color: const Color(0xFFE74C3C),
        opacity: 0.25,
      ),
      (
        angles: [60.0, 180.0, 300.0],
        color: const Color(0xFF2ECC71),
        opacity: 0.20,
      ),
    ];

    for (final config in aspectConfigs) {
      final points = config.angles
          .map((a) => _getPointOnCircle(center, radius * 0.6, a))
          .toList();

      for (int i = 0; i < points.length; i++) {
        final p1 = points[i];
        final p2 = points[(i + 1) % points.length];

        final shader = ui.Gradient.linear(p1, p2, [
          config.color.withValues(alpha: config.opacity),
          config.color.withValues(alpha: config.opacity * 0.3),
        ]);

        canvas.drawLine(
          p1,
          p2,
          Paint()
            ..shader = shader
            ..strokeWidth = 1
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1),
        );
      }
    }
  }

  // ─── Planets ───────────────────────────────────────────────────────────────

  void _drawPlanets(Canvas canvas, Offset center, double radius) {
    final t = animation.value * 2 * pi;

    final planets = [
      (radius * 0.15, t * 1.0, '☉', const Color(0xFFFFD700), 12.0), // Sun
      (radius * 0.55, 30 + t * 0.8, '☽', const Color(0xFFE8E8E8), 11.0), // Moon
      (radius * 0.72, 80 + t * 0.5, '♂', const Color(0xFFE74C3C), 10.0), // Mars
      (
        radius * 0.65,
        200 + t * 0.3,
        '♀',
        const Color(0xFF2ECC71),
        10.0,
      ), // Venus
      (
        radius * 0.78,
        310 + t * 0.2,
        '♄',
        const Color(0xFFE67E22),
        10.0,
      ), // Saturn
    ];

    for (final planet in planets) {
      final r = planet.$1;
      final angle = planet.$2;
      final symbol = planet.$3;
      final color = planet.$4;
      final size = planet.$5;

      final pos = _getPointOnCircle(center, r, angle);
      _drawPlanetDot(canvas, pos, color, size / 2.5);
      _drawPlanetIcon(canvas, pos, symbol, color, fontSize: size);
    }

    // Ascendant marker
    final ascPos = _getPointOnCircle(
      center,
      radius * 0.94,
      180 + animation.value * 360 * 0.01,
    );
    _drawText(
      canvas,
      ascPos,
      'ASC',
      Colors.white.withValues(alpha: 0.7),
      fontSize: 9,
    );
  }

  void _drawPlanetDot(Canvas canvas, Offset pos, Color color, double radius) {
    // Glow
    canvas.drawCircle(
      pos,
      radius * 2.5,
      Paint()
        ..color = color.withValues(alpha: 0.2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    // Core dot
    canvas.drawCircle(
      pos,
      radius,
      Paint()..color = color.withValues(alpha: 0.9),
    );
  }

  // ─── Center glow ───────────────────────────────────────────────────────────

  void _drawCenterGlow(Canvas canvas, Offset center) {
    final pulse = 0.7 + 0.3 * sin(animation.value * 2 * pi);

    canvas.drawCircle(
      center,
      20 * pulse,
      Paint()
        ..color = const Color(0xFF9B59B6).withValues(alpha: 0.15 * pulse)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    canvas.drawCircle(
      center,
      3,
      Paint()..color = Colors.white.withValues(alpha: 0.6 * pulse),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────────────────────

  Offset _getPointOnCircle(Offset center, double radius, double angleDegrees) {
    final rad = angleDegrees * pi / 180;
    return Offset(center.dx + radius * cos(rad), center.dy + radius * sin(rad));
  }

  void _drawPlanetIcon(
    Canvas canvas,
    Offset position,
    String symbol,
    Color color, {
    double fontSize = 14,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: symbol,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(position.dx - tp.width / 2, position.dy - tp.height / 2),
    );
  }

  void _drawText(
    Canvas canvas,
    Offset position,
    String text,
    Color color, {
    double fontSize = 12,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(position.dx - tp.width / 2, position.dy - tp.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant SpaceChartPainter oldDelegate) => true;
}
