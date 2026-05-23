import 'dart:math';
import 'package:flutter/material.dart';

class ChartPaintHelpers {
  ChartPaintHelpers._();

  static Paint stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round;

  static Paint fill(Color color) => Paint()
    ..color = color
    ..style = PaintingStyle.fill;

  /// Returns a point on a circle given center, radius, and angle.
  static Offset pointAt(Offset center, double radius, double angle) {
    return Offset(
      center.dx + radius * cos(angle),
      center.dy + radius * sin(angle),
    );
  }

  /// Draws centered text at [position] on the canvas.
  static void drawText(
    Canvas canvas,
    String text,
    Offset position,
    Color color,
    double fontSize,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(color: color, fontSize: fontSize, height: 1.0),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, position - Offset(tp.width / 2, tp.height / 2));
  }

  /// Converts ecliptic longitude to canvas angle.
  /// ASC maps to π (9 o'clock). Zodiac runs counter-clockwise.
  static double toAngle(double eclipticLong, double ascendantDegree) {
    final diff = (eclipticLong - ascendantDegree) % 360;
    return pi - diff * pi / 180;
  }
}
