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

  /// Point on a circle.
  static Offset pointAt(Offset center, double radius, double angle) =>
      Offset(center.dx + radius * cos(angle), center.dy + radius * sin(angle));

  /// Centered text at [position]. Uses a serif-style font for the mystical look.
  static void drawText(
    Canvas canvas,
    String text,
    Offset position,
    Color color,
    double fontSize, {
    FontWeight fontWeight = FontWeight.w400,
    String? fontFamily,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          height: 1.0,
          fontWeight: fontWeight,
          fontFamily: fontFamily,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, position - Offset(tp.width / 2, tp.height / 2));
  }

  /// Draw text rotated around [position] by [angleDeg] degrees.
  static void drawRotatedText(
    Canvas canvas,
    String text,
    Offset position,
    double angleDeg,
    Color color,
    double fontSize, {
    FontWeight fontWeight = FontWeight.w400,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          height: 1.0,
          fontWeight: fontWeight,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    canvas.save();
    canvas.translate(position.dx, position.dy);
    canvas.rotate(angleDeg * pi / 180);
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
    canvas.restore();
  }

  /// Ecliptic longitude → canvas angle.
  /// ASC maps to π (9 o'clock). Zodiac runs counter-clockwise.
  static double toAngle(double eclipticLong, double ascendantDegree) {
    final diff = (eclipticLong - ascendantDegree + 360) % 360;
    return pi - diff * pi / 180;
  }

  /// Normalise a sweep angle to [-2π, 0] (counter-clockwise).
  static double normaliseSweep(double sweep) {
    while (sweep > 0) {
      sweep -= 2 * pi;
    }
    while (sweep < -2 * pi) {
      sweep += 2 * pi;
    }
    return sweep;
  }

  /// Draw a line spoke between two radii at angle [a].
  static void drawSpoke(
    Canvas canvas,
    Offset center,
    double r1,
    double r2,
    double angle,
    Color color,
    double strokeWidth,
  ) {
    canvas.drawLine(
      pointAt(center, r1, angle),
      pointAt(center, r2, angle),
      stroke(color, strokeWidth),
    );
  }

  /// Draw a faint ring.
  static void drawRing(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double strokeWidth,
  ) {
    canvas.drawCircle(center, radius, stroke(color, strokeWidth));
  }
}
