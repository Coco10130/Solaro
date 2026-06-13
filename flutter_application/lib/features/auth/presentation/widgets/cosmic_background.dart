import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';
import 'orbiting_planets.dart';

class CosmicBackground extends StatefulWidget {
  final Widget child;

  const CosmicBackground({super.key, required this.child});

  @override
  State<CosmicBackground> createState() => _CosmicBackgroundState();
}

class _CosmicBackgroundState extends State<CosmicBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _twinkle;
  late final List<Star> _stars;

  @override
  void initState() {
    super.initState();

    _twinkle = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    final rng = math.Random();
    _stars = List.generate(
      70,
      (_) => Star(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        radius: rng.nextDouble() * 1.4 + 0.3,
        phase: rng.nextDouble(),
      ),
    );
  }

  @override
  void dispose() {
    _twinkle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [AppColors.darkBackground, AppColors.darkSurface]
                  : [AppColors.background, AppColors.secondaryBackground],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: _twinkle,
          builder: (context, _) => CustomPaint(
            painter: _DustPainter(
              stars: _stars,
              twinkle: _twinkle.value,
              isDark: isDark,
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _DustPainter extends CustomPainter {
  final List<Star> stars;
  final double twinkle;
  final bool isDark;

  _DustPainter({
    required this.stars,
    required this.twinkle,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final palette = isDark
        ? [
            AppColors.darkPrimary,
            AppColors.darkTextPrimary,
            AppColors.darkTextSecondary,
            AppColors.darkBorder,
          ]
        : [
            AppColors.primary,
            AppColors.textMuted,
            AppColors.border,
            AppColors.borderLight,
          ];

    for (final star in stars) {
      final t = (twinkle + star.phase) % 1.0;
      final opacity = (0.06 + 0.4 * math.sin(t * math.pi)).clamp(0.0, 1.0);
      paint.color = palette[(star.phase * 10).floor() % palette.length]
          .withValues(alpha: opacity);
      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        star.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DustPainter old) =>
      old.twinkle != twinkle || old.isDark != isDark;
}
