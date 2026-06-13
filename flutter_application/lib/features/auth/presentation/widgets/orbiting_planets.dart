import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

// ── Constants ──────────────────────────────────────────────────────────────

/// Vertical squish — 0.45 tilts the orbital plane ~63° from horizontal,
/// giving a clear 3D perspective without flattening too much.
const double _squish = 0.60;

/// Tilt — rotates the whole orbital plane (rings, sun, planets) slightly
/// around the centre, like viewing Saturn's rings from a slight angle
/// rather than dead-on. Negative = orbits lean down to the right.
const double _tiltAngle = 0.45; // radians (~ -9°)

// ── Data ───────────────────────────────────────────────────────────────────

class Star {
  final double x, y, radius, phase;
  const Star({
    required this.x,
    required this.y,
    required this.radius,
    required this.phase,
  });
}

class _PlanetConfig {
  final double orbitRadius; // fraction of size.width
  final double baseRadius; // fraction of size.width
  final double progress;
  final Color color;
  final Color? glowColor;
  final Color? borderColor;

  const _PlanetConfig({
    required this.orbitRadius,
    required this.baseRadius,
    required this.progress,
    required this.color,
    this.glowColor,
    this.borderColor,
  });
}

// ── Widget ─────────────────────────────────────────────────────────────────

class OrbitingPlanets extends StatefulWidget {
  final double size;

  const OrbitingPlanets({super.key, this.size = 280});

  @override
  State<OrbitingPlanets> createState() => _OrbitingPlanetsState();
}

class _OrbitingPlanetsState extends State<OrbitingPlanets>
    with TickerProviderStateMixin {
  late final AnimationController _orbit1;
  late final AnimationController _orbit2;
  late final AnimationController _orbit3;
  late final AnimationController _sunGlow;
  late final AnimationController _starTwinkle;
  late final List<Star> _stars;

  @override
  void initState() {
    super.initState();

    _orbit1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _orbit2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();

    _orbit3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    )..repeat(reverse: true);

    _sunGlow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);

    _starTwinkle = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    final rng = math.Random();
    _stars = List.generate(
      45,
      (_) => Star(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        radius: rng.nextDouble() * 1.2 + 0.4,
        phase: rng.nextDouble(),
      ),
    );
  }

  @override
  void dispose() {
    _orbit1.dispose();
    _orbit2.dispose();
    _orbit3.dispose();
    _sunGlow.dispose();
    _starTwinkle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _orbit1,
        _orbit2,
        _orbit3,
        _sunGlow,
        _starTwinkle,
      ]),
      builder: (context, _) => CustomPaint(
        size: Size(widget.size, widget.size),
        painter: OrbitingPlanetsPainter(
          orbit1: _orbit1.value,
          orbit2: _orbit2.value,
          orbit3: _orbit3.value,
          sunGlow: _sunGlow.value,
          starTwinkle: _starTwinkle.value,
          isDark: isDark,
          stars: _stars,
        ),
      ),
    );
  }
}

// ── Painter ────────────────────────────────────────────────────────────────

class OrbitingPlanetsPainter extends CustomPainter {
  final double orbit1;
  final double orbit2;
  final double orbit3;
  final double sunGlow;
  final double starTwinkle;
  final bool isDark;
  final List<Star> stars;

  static const _sunCore = Color(0xFFFFE8A3);
  static const _sunMid = Color(0xFFE8A92E);
  static const _sunOuter = Color(0xFFC47D0E);

  const OrbitingPlanetsPainter({
    required this.orbit1,
    required this.orbit2,
    required this.orbit3,
    required this.sunGlow,
    required this.starTwinkle,
    required this.isDark,
    required this.stars,
  });

  // ── Paint entry ───────────────────────────────────────────────────────────

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final planets = [
      _PlanetConfig(
        orbitRadius: size.width * 0.21,
        baseRadius: size.width * 0.035,
        progress: orbit1,
        color: isDark ? AppColors.darkPrimary : AppColors.primary,
        glowColor: isDark ? AppColors.darkPrimary : AppColors.primary,
      ),
      _PlanetConfig(
        orbitRadius: size.width * 0.335,
        baseRadius: size.width * 0.028,
        progress: orbit2,
        color: isDark ? AppColors.darkBorder : AppColors.border,
      ),
      _PlanetConfig(
        orbitRadius: size.width * 0.46,
        baseRadius: size.width * 0.020,
        progress: orbit3,
        color: isDark ? AppColors.darkSurface : AppColors.secondaryBackground,
        borderColor: isDark ? AppColors.darkBorder : AppColors.border,
      ),
    ];

    _drawStars(canvas, size);

    // Everything below (rings, sun, planets) is rotated slightly around the
    // centre so the orbital plane reads as tilted in 3D space.
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(_tiltAngle);
    canvas.translate(-center.dx, -center.dy);

    // ── Back halves of orbit rings (above center — "farther") ─────────────
    for (final p in planets) {
      _drawOrbitArc(
        canvas,
        center,
        p.orbitRadius,
        isBack: true,
        isDark: isDark,
      );
    }

    // ── Planets currently in the BACK (sin < 0 → above centre) ───────────
    for (final p in planets) {
      final sinAngle = math.sin(p.progress * 2 * math.pi);
      if (sinAngle < 0) _drawPlanet(canvas, center, p);
    }

    // ── Sun ───────────────────────────────────────────────────────────────
    _drawSun(canvas, center, size);

    // ── Front halves of orbit rings (below centre — "closer") ─────────────
    for (final p in planets) {
      _drawOrbitArc(
        canvas,
        center,
        p.orbitRadius,
        isBack: false,
        isDark: isDark,
      );
    }

    // ── Planets currently in the FRONT (sin >= 0 → below centre) ─────────
    for (final p in planets) {
      final sinAngle = math.sin(p.progress * 2 * math.pi);
      if (sinAngle >= 0) _drawPlanet(canvas, center, p);
    }

    canvas.restore();
  }

  // ── Stars ─────────────────────────────────────────────────────────────────

  void _drawStars(Canvas canvas, Size size) {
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
      final t = (starTwinkle + star.phase) % 1.0;
      final opacity = (0.1 + 0.75 * math.sin(t * math.pi)).clamp(0.0, 1.0);
      paint.color = palette[(star.phase * 10).floor() % palette.length]
          .withValues(alpha: opacity);
      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        star.radius,
        paint,
      );
    }
  }

  // ── Orbit ring — split into back (dim) and front (bright) halves ──────────
  //
  //  Flutter arc angles (clockwise from 3-o'clock):
  //    0        = right
  //    π/2      = bottom  ← front / closer
  //    π        = left
  //    3π/2     = top     ← back / farther
  //
  //  Back half  : start=π,  sweep=π  → left → top  → right
  //  Front half : start=0,  sweep=π  → right → bottom → left

  void _drawOrbitArc(
    Canvas canvas,
    Offset center,
    double orbitRadius, {
    required bool isBack,
    required bool isDark,
  }) {
    final rect = Rect.fromCenter(
      center: center,
      width: orbitRadius * 2,
      height: orbitRadius * 2 * _squish,
    );

    final ringColor = _ringColor(orbitRadius, isDark);

    canvas.drawArc(
      rect,
      isBack ? math.pi : 0, // startAngle
      math.pi, // sweepAngle (half circle)
      false,
      Paint()
        ..color = ringColor.withValues(alpha: isBack ? 0.18 : 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = isBack ? 0.5 : 1.0,
    );
  }

  Color _ringColor(double orbitRadius, bool isDark) {
    if (orbitRadius < 0.25 * 500) {
      return isDark ? AppColors.darkPrimary : AppColors.primary;
    } else if (orbitRadius < 0.40 * 500) {
      return isDark ? AppColors.darkBorder : AppColors.border;
    }
    return isDark ? AppColors.darkSurface : AppColors.secondaryBackground;
  }

  // ── Planet ────────────────────────────────────────────────────────────────

  /// Depth: 0.0 = top of orbit (back/far), 1.0 = bottom (front/close)
  double _depth(double progress) {
    final sinAngle = math.sin(progress * 2 * math.pi);
    return (sinAngle + 1) / 2; // map [-1, 1] → [0, 1]
  }

  /// Planet position on the SQUISHED ellipse
  Offset _planetPos(Offset center, double orbitRadius, double progress) {
    final angle = progress * 2 * math.pi;
    return Offset(
      center.dx + orbitRadius * math.cos(angle),
      center.dy + orbitRadius * _squish * math.sin(angle),
    );
  }

  void _drawPlanet(Canvas canvas, Offset center, _PlanetConfig cfg) {
    final depth = _depth(cfg.progress);
    final pos = _planetPos(center, cfg.orbitRadius, cfg.progress);

    // Dramatic depth scaling: back planets are noticeably smaller/dimmer
    final radius = cfg.baseRadius * (0.45 + 0.55 * depth);
    final opacity = (0.3 + 0.7 * depth).clamp(0.0, 1.0);

    // Glow (primary planet only, strongest when in front)
    if (cfg.glowColor != null) {
      canvas.drawCircle(
        pos,
        radius * 2.6,
        Paint()
          ..color = cfg.glowColor!.withValues(alpha: 0.18 * depth)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 2.0),
      );
    }

    // ── Sphere gradient — lit from upper-left ─────────────────────────────
    final spherePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.4, -0.5),
        radius: 0.9,
        colors: [
          _lighten(cfg.color, 0.30), // bright highlight
          cfg.color, // base tone
          _darken(cfg.color, 0.25), // shadow side
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: pos, radius: radius))
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      pos,
      radius,
      spherePaint..color = spherePaint.color.withValues(alpha: opacity),
    );

    // Specular highlight — tiny bright dot upper-left
    final specR = radius * 0.22;
    final specOff = radius * 0.35;
    canvas.drawCircle(
      Offset(pos.dx - specOff, pos.dy - specOff * 0.8),
      specR,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35 * opacity)
        ..style = PaintingStyle.fill
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, specR * 0.8),
    );

    // Border (outer planet)
    if (cfg.borderColor != null) {
      canvas.drawCircle(
        pos,
        radius,
        Paint()
          ..color = cfg.borderColor!.withValues(alpha: 0.6 * opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.75,
      );
    }
  }

  // ── Sun ───────────────────────────────────────────────────────────────────

  void _drawSun(Canvas canvas, Offset center, Size size) {
    final sunR = size.width * 0.05;
    final glowR = sunR * (1.6 + 0.4 * sunGlow);

    // Outer diffuse corona
    canvas.drawCircle(
      center,
      glowR * 2.6,
      Paint()
        ..color = _sunMid.withValues(alpha: 0.10 + 0.08 * sunGlow)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowR * 1.8),
    );

    // Inner tight glow
    canvas.drawCircle(
      center,
      glowR,
      Paint()
        ..color = _sunMid.withValues(alpha: 0.22 + 0.14 * sunGlow)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowR * 0.5),
    );

    // Core — radial gradient
    canvas.drawCircle(
      center,
      sunR,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [_sunCore, _sunMid, _sunOuter],
          stops: [0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: sunR)),
    );

    // Specular highlight on sun
    canvas.drawCircle(
      Offset(center.dx - sunR * 0.3, center.dy - sunR * 0.35),
      sunR * 0.28,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.4)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, sunR * 0.2),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static Color _lighten(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  bool shouldRepaint(OrbitingPlanetsPainter old) =>
      old.orbit1 != orbit1 ||
      old.orbit2 != orbit2 ||
      old.orbit3 != orbit3 ||
      old.sunGlow != sunGlow ||
      old.starTwinkle != starTwinkle ||
      old.isDark != isDark;
}