import 'dart:math';
import 'package:flutter/material.dart';

class GalaxyBackground extends StatefulWidget {
  final Widget child;
  const GalaxyBackground({super.key, required this.child});

  @override
  State<GalaxyBackground> createState() => _GalaxyBackgroundState();
}

class _GalaxyBackgroundState extends State<GalaxyBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? const [
                      Color(0xFF080D18), // was 0xFF0F1626
                      Color(0xFF0D1425), // was 0xFF161E31
                      Color(0xFF080D18), // was 0xFF0F1626
                    ]
                  : const [
                      Color(0xFFE8EDFF), // was 0xFFEEF2FF
                      Color(0xFFF1F5FC), // was 0xFFF8FAFC
                      Color(0xFFEAEFF8), // was 0xFFF1F5F9
                    ],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _StarFieldPainter(
              twinkleValue: _controller.value,
              isDark: isDark,
            ),
            size: Size.infinite,
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _StarFieldPainter extends CustomPainter {
  final double twinkleValue;
  final bool isDark;

  static final List<_Star> _stars = [];
  static bool _initialized = false;

  _StarFieldPainter({required this.twinkleValue, required this.isDark});

  static void _init() {
    if (_initialized) return;
    _initialized = true;
    final random = Random(42);

    // Faint dust — barely visible pinpoints
    for (int i = 0; i < 120; i++) {
      _stars.add(
        _Star(
          x: random.nextDouble(),
          y: random.nextDouble(),
          radius: random.nextDouble() * 0.2 + 0.1,
          baseOpacity: random.nextDouble() * 0.12 + 0.04,
          twinkleSpeed: random.nextDouble() * 0.3 + 0.1,
          twinkleOffset: random.nextDouble(),
        ),
      );
    }

    // Normal stars
    for (int i = 0; i < 60; i++) {
      _stars.add(
        _Star(
          x: random.nextDouble(),
          y: random.nextDouble(),
          radius: random.nextDouble() * 0.25 + 0.2,
          baseOpacity: random.nextDouble() * 0.15 + 0.1,
          twinkleSpeed: random.nextDouble() * 0.4 + 0.1,
          twinkleOffset: random.nextDouble(),
        ),
      );
    }

    // A few slightly brighter ones
    for (int i = 0; i < 15; i++) {
      _stars.add(
        _Star(
          x: random.nextDouble(),
          y: random.nextDouble(),
          radius: random.nextDouble() * 0.2 + 0.3,
          baseOpacity: random.nextDouble() * 0.1 + 0.25,
          twinkleSpeed: random.nextDouble() * 0.2 + 0.05,
          twinkleOffset: random.nextDouble(),
        ),
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    _init();

    for (final star in _stars) {
      final twinkle = sin(
        (twinkleValue + star.twinkleOffset) * pi * 2 * star.twinkleSpeed,
      );

      final opacity = isDark
          ? (star.baseOpacity + twinkle * 0.04).clamp(0.0, 1.0)
          : (star.baseOpacity * 0.4 + twinkle * 0.02).clamp(0.0, 1.0);

      final color = isDark ? const Color(0xFFE6ECFF) : const Color(0xFF6d59e8);

      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        star.radius,
        Paint()..color = color.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_StarFieldPainter old) =>
      old.twinkleValue != twinkleValue || old.isDark != isDark;
}

class _Star {
  final double x, y, radius, baseOpacity, twinkleSpeed, twinkleOffset;

  const _Star({
    required this.x,
    required this.y,
    required this.radius,
    required this.baseOpacity,
    required this.twinkleSpeed,
    required this.twinkleOffset,
  });
}
