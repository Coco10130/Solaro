import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

// ── NOTE ─────────────────────────────────────────────────────────────────
// Assumes AppColors exposes: primary, darkPrimary, border, darkBorder,
// secondaryBackground, darkSurface, textMuted, darkTextPrimary,
// darkTextSecondary, borderLight, background, darkBackground, textPrimary,
// textSecondary — same set used by the previous cosmic screens.
// ────────────────────────────────────────────────────────────────────────

/// Same perspective cues as OrbitingPlanets — a slight vertical squish plus
/// a gentle rotational tilt make the star map read as a tilted 3D plane
/// rather than a flat grid of dots.
const double _squish = 0.86;
const double _tiltAngle = -0.12; // radians (~ -7°)

// ── Constellation data ─────────────────────────────────────────────────

/// A constellation is a set of stars (normalized 0..1 across the whole
/// canvas) connected by lines, plus a label anchor point.
class ConstellationData {
  final String name;
  final List<Offset> stars; // normalized positions
  final List<double> magnitudes; // relative star sizes, 1.0 = brightest
  final List<List<int>> edges; // pairs of star indices to connect

  const ConstellationData({
    required this.name,
    required this.stars,
    required this.magnitudes,
    required this.edges,
  });
}

const List<ConstellationData> zodiacConstellations = [
  ConstellationData(
    name: 'Leo',
    stars: [
      Offset(0.12, 0.55),
      Offset(0.22, 0.35),
      Offset(0.38, 0.28),
      Offset(0.55, 0.40),
      Offset(0.68, 0.22),
      Offset(0.85, 0.15),
      Offset(0.60, 0.62),
      Offset(0.40, 0.68),
    ],
    magnitudes: [0.8, 1.0, 0.7, 0.9, 0.6, 0.75, 0.65, 0.55],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 4],
      [4, 5],
      [3, 6],
      [6, 7],
      [7, 2],
    ],
  ),
];

// ── Constellation field ─────────────────────────────────────────────────

class ConstellationsField extends StatefulWidget {
  final List<ConstellationData> constellations;

  const ConstellationsField({
    super.key,
    this.constellations = zodiacConstellations,
  });

  @override
  State<ConstellationsField> createState() => _ConstellationsFieldState();
}

class _ConstellationsFieldState extends State<ConstellationsField>
    with TickerProviderStateMixin {
  late final AnimationController _twinkle;
  late final AnimationController _drift;

  @override
  void initState() {
    super.initState();
    _twinkle = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    // Slow back-and-forth tumble — gives the tilted plane a gentle sense
    // of drifting through space, and drives per-star parallax.
    _drift = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _twinkle.dispose();
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // SizedBox.expand forces this widget to take the full size offered by
    // its parent — important because widgets like AnimatedBackground place
    // their child inside a Stack, which otherwise gives loose (min: 0)
    // constraints and lets LayoutBuilder collapse to zero size.
    return SizedBox.expand(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);

          return ClipRect(
            child: AnimatedBuilder(
              animation: Listenable.merge([_twinkle, _drift]),
              builder: (context, _) {
                // Oscillate gently around the base tilt for a slow 3D tumble.
                final driftAngle = (_drift.value - 0.5) * 0.08;

                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..rotateZ(_tiltAngle + driftAngle)
                    ..scale(1.0, _squish),
                  child: CustomPaint(
                    size: size,
                    painter: _ConstellationsPainter(
                      constellations: widget.constellations,
                      twinkle: _twinkle.value,
                      drift: _drift.value,
                      isDark: isDark,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ConstellationsPainter extends CustomPainter {
  final List<ConstellationData> constellations;
  final double twinkle;
  final double drift;
  final bool isDark;

  _ConstellationsPainter({
    required this.constellations,
    required this.twinkle,
    required this.drift,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Accent (lines + bright star cores) comes straight from the brand
    // primary; base star color adapts so stars stay visible on both the
    // light lavender and dark navy backgrounds.
    final accent = isDark ? AppColors.darkPrimary : AppColors.primary;
    final starColor =
        isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;

    // -1..1, used to push brighter (closer) stars further than dim
    // (farther) ones — a simple depth-parallax cue.
    final parallax = (drift - 0.5) * 2;

    for (final c in constellations) {
      final points = <Offset>[];
      for (var i = 0; i < c.stars.length; i++) {
        final p = c.stars[i];
        final mag = c.magnitudes[i];
        // Brighter/closer stars drift a little more than dim/far ones.
        final dx = parallax * 10 * mag;
        points.add(Offset(
          p.dx * size.width + dx,
          p.dy * size.height,
        ));
      }

      // ── Connecting lines (soft glow + crisp line) ───────────────────
      final lineOpacity = 0.25 + 0.15 * math.sin(twinkle * math.pi);

      for (final edge in c.edges) {
        final a = points[edge[0]];
        final b = points[edge[1]];

        canvas.drawLine(
          a,
          b,
          Paint()
            ..color = accent.withValues(alpha: lineOpacity * 0.6)
            ..strokeWidth = 3
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
        );
        canvas.drawLine(
          a,
          b,
          Paint()
            ..color = accent.withValues(alpha: lineOpacity + 0.25)
            ..strokeWidth = 0.8
            ..strokeCap = StrokeCap.round,
        );
      }

      // ── Stars ──────────────────────────────────────────────────────
      for (var i = 0; i < points.length; i++) {
        final pos = points[i];
        final mag = c.magnitudes[i];
        final phase = (twinkle + i * 0.17) % 1.0;
        final twinkleAmt = 0.6 + 0.4 * math.sin(phase * math.pi);
        final radius = (1.6 + 2.2 * mag) * twinkleAmt;
        final opacity = (0.55 + 0.45 * mag * twinkleAmt).clamp(0.0, 1.0);

        // glow
        canvas.drawCircle(
          pos,
          radius * 3,
          Paint()
            ..color = accent.withValues(alpha: 0.14 * twinkleAmt)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 1.6),
        );

        // core
        canvas.drawCircle(
          pos,
          radius,
          Paint()
            ..color = starColor.withValues(alpha: opacity)
            ..style = PaintingStyle.fill,
        );

        // accent center for the brightest stars
        if (mag > 0.85) {
          canvas.drawCircle(
            pos,
            radius * 0.5,
            Paint()..color = accent.withValues(alpha: 0.85 * twinkleAmt),
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_ConstellationsPainter old) =>
      old.twinkle != twinkle || old.drift != drift;
}