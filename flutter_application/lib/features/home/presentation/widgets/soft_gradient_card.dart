import 'package:flutter/material.dart';
import 'dart:math' as math;

class SoftGradientCard extends StatelessWidget {
  final int numberOfWaves;
  final List<WaveConfig>? customWaves;
  final Widget? child;

  const SoftGradientCard({
    super.key,
    this.numberOfWaves = 3,
    this.customWaves,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final waves = customWaves ?? _generateWaves(context, numberOfWaves);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? Color(0xFFEEDDD2)
            : Color(0xFF7C6CFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            ...waves.asMap().entries.map((entry) {
              return Positioned(
                bottom: entry.value.bottomPosition,
                left: 0,
                right: 0,
                child: CustomPaint(
                  size: Size(double.infinity, entry.value.height),
                  painter: SmoothWavePainter(
                    color: entry.value.color,
                    waveHeight: entry.value.waveHeight,
                    frequency: entry.value.frequency,
                    phase: entry.value.phase,
                  ),
                ),
              );
            }),
            Padding(padding: const EdgeInsets.all(24), child: child),
          ],
        ),
      ),
    );
  }

  List<WaveConfig> _generateWaves(BuildContext context, int count) {
    final waves = <WaveConfig>[];

    for (int i = 0; i < count; i++) {
      waves.add(
        WaveConfig(
          bottomPosition: i * 12.0,
          height: 130 - (i * 10.0),
          color: Theme.of(context).brightness == Brightness.light
              ? Color(0xFFF5EDE5).withValues(alpha: 1.0 - (i * 0.25))
              : Color(0xFF2C241F).withValues(alpha: 1.0 - (i * 0.25)),
          waveHeight: 20.0 + (i * 5.0),
          frequency: 1.5 + (i * 0.3),
          phase: i * 0.5,
        ),
      );
    }

    return waves.reversed.toList();
  }
}

class WaveConfig {
  final double bottomPosition;
  final double height;
  final Color color;
  final double waveHeight;
  final double frequency;
  final double phase;

  WaveConfig({
    required this.bottomPosition,
    required this.height,
    required this.color,
    this.waveHeight = 20.0,
    this.frequency = 1.5,
    this.phase = 0.0,
  });
}

class SmoothWavePainter extends CustomPainter {
  final Color color;
  final double waveHeight;
  final double frequency;
  final double phase;

  SmoothWavePainter({
    required this.color,
    this.waveHeight = 20.0,
    this.frequency = 1.5,
    this.phase = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();

    // Start from bottom left
    path.moveTo(0, size.height);

    // Move to start of wave
    path.lineTo(0, size.height * 0.6);

    // Create smooth sine wave
    const steps = 100;
    for (int i = 0; i <= steps; i++) {
      final x = (size.width / steps) * i;
      final normalizedX = i / steps;
      final y =
          size.height * 0.6 +
          math.sin((normalizedX * frequency * 2 * math.pi) + phase) *
              waveHeight;

      if (i == 0) {
        path.lineTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Complete the path
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
