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

    // 1. Draw concentric circles
    _drawConcentricCircles(canvas, center, radius);

    // 2. Draw radial grid lines (12 houses)
    _drawRadialLines(canvas, center, radius);

    // 3. Draw aspect lines (the geometric pattern)
    _drawAspectLines(canvas, center, radius);

    // 4. Draw planetary positions
    _drawPlanets(canvas, center, radius);
  }

  @override
  bool shouldRepaint(covariant SpaceChartPainter oldDelegate) {
    return true; // Always repaint when animation changes
  }

  void _drawConcentricCircles(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(center, radius * (i / 3), paint);
    }
  }

  void _drawRadialLines(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..strokeWidth = 0.5;

    for (int i = 0; i < 12; i++) {
      final angle = (i * 30) * pi / 180; // 30° intervals
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      canvas.drawLine(center, Offset(x, y), paint);
    }
  }

  void _drawAspectLines(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = Colors.purple.withValues(alpha: 0.3)
      ..strokeWidth = 1;

    // Example: Connect planets based on aspects
    // These would be calculated based on planetary degrees
    final points = [
      _getPointOnCircle(center, radius * 0.85, 45),
      _getPointOnCircle(center, radius * 0.85, 120),
      _getPointOnCircle(center, radius * 0.85, 240),
    ];

    // Draw triangular aspect
    for (int i = 0; i < points.length; i++) {
      canvas.drawLine(points[i], points[(i + 1) % points.length], paint);
    }
  }

  void _drawPlanets(Canvas canvas, Offset center, double radius) {
    // Sun at top
    final sunPos = _getPointOnCircle(
      center,
      radius * 0.15,
      -90 + animation.value * 360,
    );
    _drawPlanetIcon(canvas, sunPos, '☉', Colors.yellow);

    // Moon
    final moonPos = _getPointOnCircle(
      center,
      radius * 0.85,
      30 + animation.value * 360,
    );
    _drawPlanetIcon(canvas, moonPos, '☽', Colors.white);

    // Ascendant marker
    final ascPos = _getPointOnCircle(
      center,
      radius * 0.95,
      180 + animation.value * 360,
    );
    _drawText(canvas, ascPos, 'ASC', Colors.white);
  }

  // HELPER METHODS

  /// Calculate a point on a circle given center, radius, and angle in degrees
  Offset _getPointOnCircle(Offset center, double radius, double angleDegrees) {
    final angleRadians = angleDegrees * pi / 180;
    return Offset(
      center.dx + radius * cos(angleRadians),
      center.dy + radius * sin(angleRadians),
    );
  }

  /// Draw a planet icon (symbol) at a given position
  void _drawPlanetIcon(
    Canvas canvas,
    Offset position,
    String symbol,
    Color color,
  ) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: symbol,
        style: TextStyle(
          color: color,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    );

    textPainter.layout();

    // Center the text on the position
    final offset = Offset(
      position.dx - textPainter.width / 2,
      position.dy - textPainter.height / 2,
    );

    textPainter.paint(canvas, offset);
  }

  /// Draw text label at a given position
  void _drawText(Canvas canvas, Offset position, String text, Color color) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    );

    textPainter.layout();

    // Center the text on the position
    final offset = Offset(
      position.dx - textPainter.width / 2,
      position.dy - textPainter.height / 2,
    );

    textPainter.paint(canvas, offset);
  }
}
