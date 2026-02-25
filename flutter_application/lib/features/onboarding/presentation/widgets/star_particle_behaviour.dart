// star_particle_behaviour.dart
import 'dart:math';
import 'package:animated_background/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class StarParticleBehaviour extends RandomParticleBehaviour {
  StarParticleBehaviour({required super.options});

  void _drawStar(
    Canvas canvas,
    double x,
    double y,
    double radius,
    Paint paint,
  ) {
    const int points = 4;
    final double innerRadius = radius * 0.4;
    final path = Path();

    for (int i = 0; i < points * 2; i++) {
      final double angle = (i * pi / points) - pi / 2;
      final double r = i.isEven ? radius : innerRadius;
      final double px = x + r * cos(angle);
      final double py = y + r * sin(angle);
      i == 0 ? path.moveTo(px, py) : path.lineTo(px, py);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (particles == null) return;

    final canvas = context.canvas;
    final paint = Paint()..style = PaintingStyle.fill;

    for (final Particle p in particles!) {
      paint.color = options.baseColor.withValues(alpha: p.alpha);
      _drawStar(canvas, p.cx, p.cy, p.radius, paint);
    }
  }
}
