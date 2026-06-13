import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../config/theme/app_colors.dart';

const double _fov = 700;
const double _zRange = 110;

// ── Data ──────────────────────────────────────────────────────────────────

class ConstellationData {
  final String name;
  final List<Offset> stars;
  final List<double> magnitudes;
  final List<List<int>> edges;

  const ConstellationData({
    required this.name,
    required this.stars,
    required this.magnitudes,
    required this.edges,
  });
}

const List<ConstellationData> zodiacConstellations = [
  ConstellationData(
    name: '',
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

// ── Projection ────────────────────────────────────────────────────────────

Offset _project({
  required double nx,
  required double ny,
  required double z,
  required double tiltX,
  required double tiltY,
  required Size size,
}) {
  final lx = (nx - 0.5) * size.width * 0.85;
  final ly = (ny - 0.5) * size.height * 0.85;

  final ax = tiltY * 0.55;
  final ry = ly * math.cos(ax) - z * math.sin(ax);
  final rz0 = ly * math.sin(ax) + z * math.cos(ax);

  final az = tiltX * 0.35;
  final rx = lx * math.cos(az) - ry * math.sin(az);
  final ry2 = lx * math.sin(az) + ry * math.cos(az);

  final scale = _fov / (_fov + rz0);
  return Offset(size.width * 0.5 + rx * scale, size.height * 0.5 + ry2 * scale);
}

double _perspScale(double z) => (_fov / (_fov + z)).clamp(0.1, 2.0);

// ── Widget ────────────────────────────────────────────────────────────────

class ConstellationsField3D extends StatefulWidget {
  final List<ConstellationData> constellations;

  const ConstellationsField3D({
    super.key,
    this.constellations = zodiacConstellations,
  });

  @override
  State<ConstellationsField3D> createState() => _ConstellationsField3DState();
}

class _ConstellationsField3DState extends State<ConstellationsField3D>
    with TickerProviderStateMixin {
  late final AnimationController _twinkle;
  late final AnimationController _drift;

  Offset? _touchTilt;
  Offset _tiltSmooth = Offset.zero;

  @override
  void initState() {
    super.initState();
    _twinkle = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _drift = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _twinkle.dispose();
    _drift.dispose();
    super.dispose();
  }

  void _onPointerMove(PointerMoveEvent event, BoxConstraints constraints) {
    final rx = (event.localPosition.dx / constraints.maxWidth - 0.5) * 2;
    final ry = (event.localPosition.dy / constraints.maxHeight - 0.5) * 2;
    _touchTilt = Offset(rx.clamp(-1.0, 1.0), ry.clamp(-1.0, 1.0));
  }

  void _onPointerUp(PointerUpEvent _) => _touchTilt = null;

  Offset _computeTilt() {
    if (_touchTilt != null) return _touchTilt!;
    final d = _drift.value * math.pi * 2;
    return Offset(math.sin(d) * 0.35, math.sin(d * 0.5) * 0.25);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox.expand(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          return ClipRect(
            child: Listener(
              onPointerMove: (e) => _onPointerMove(e, constraints),
              onPointerUp: _onPointerUp,
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: Listenable.merge([_twinkle, _drift]),
                  builder: (context, _) {
                    final target = _computeTilt();
                    _tiltSmooth = Offset(
                      _tiltSmooth.dx + (target.dx - _tiltSmooth.dx) * 0.06,
                      _tiltSmooth.dy + (target.dy - _tiltSmooth.dy) * 0.06,
                    );
                    return CustomPaint(
                      size: size,
                      painter: _ConstellationPainter(
                        constellations: widget.constellations,
                        twinkle: _twinkle.value,
                        tilt: _tiltSmooth,
                        isDark: isDark,
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Painter ───────────────────────────────────────────────────────────────

class _ConstellationPainter extends CustomPainter {
  final List<ConstellationData> constellations;
  final double twinkle;
  final Offset tilt;
  final bool isDark;

  _ConstellationPainter({
    required this.constellations,
    required this.twinkle,
    required this.tilt,
    required this.isDark,
  });

  Color get _accent => isDark ? AppColors.darkPrimary : AppColors.primary;
  Color get _starColor =>
      isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;

  Color _acc(double a) => _accent.withValues(alpha: a.clamp(0.0, 1.0));
  Color _star(double a) => _starColor.withValues(alpha: a.clamp(0.0, 1.0));

  Offset _proj(double nx, double ny, double z, Size s) =>
      _project(nx: nx, ny: ny, z: z, tiltX: tilt.dx, tiltY: tilt.dy, size: s);

  @override
  void paint(Canvas canvas, Size size) {
    for (final c in constellations) {
      // Project all stars.
      final pts = <Offset>[];
      final scales = <double>[];

      for (var i = 0; i < c.stars.length; i++) {
        final z = (0.5 - c.magnitudes[i]) * _zRange * 2;
        pts.add(_proj(c.stars[i].dx, c.stars[i].dy, z, size));
        scales.add(_perspScale(z));
      }

      // Edges — glow pass then crisp pass.
      final lineAlpha = 0.20 + 0.10 * math.sin(twinkle * math.pi);
      final glowPaint = Paint()
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      final crispPaint = Paint()
        ..color = _acc(lineAlpha + 0.28)
        ..strokeWidth = 0.85
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      for (final e in c.edges) {
        final avg = (c.magnitudes[e[0]] + c.magnitudes[e[1]]) * 0.5;
        glowPaint
          ..color = _acc(lineAlpha * 0.45 * avg)
          ..strokeWidth = 4 * avg;
        canvas.drawLine(pts[e[0]], pts[e[1]], glowPaint);
      }
      for (final e in c.edges) {
        canvas.drawLine(pts[e[0]], pts[e[1]], crispPaint);
      }

      // Stars — dim first so bright render on top.
      final order = List.generate(pts.length, (i) => i)
        ..sort((a, b) => c.magnitudes[a].compareTo(c.magnitudes[b]));

      for (final i in order) {
        final pos = pts[i];
        final mag = c.magnitudes[i];
        final sc = scales[i];
        final phase = (twinkle + i * 0.17) % 1.0;
        final tw = 0.62 + 0.38 * math.sin(phase * math.pi);
        final radius = (1.6 + 2.8 * mag) * tw * sc;
        final opacity = (0.55 + 0.45 * mag * tw).clamp(0.0, 1.0);

        // Gradient core: white centre → accent rim.
        final shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: opacity),
            _star(opacity * 0.85),
            _acc(opacity * 0.4),
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(Rect.fromCircle(center: pos, radius: radius));
        canvas.drawCircle(pos, radius, Paint()..shader = shader);
      }

      // Label near brightest star.
      final brightIdx = c.magnitudes.indexOf(c.magnitudes.reduce(math.max));
      final labelAlpha = 0.40 + 0.10 * math.sin(twinkle * math.pi * 0.3);
      (TextPainter(
        text: TextSpan(
          text: c.name.toUpperCase(),
          style: TextStyle(
            color: _acc(labelAlpha),
            fontSize: 10,
            letterSpacing: 2.2,
            fontWeight: FontWeight.w400,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout()).paint(canvas, pts[brightIdx] + const Offset(8, -14));
    }
  }

  @override
  bool shouldRepaint(_ConstellationPainter old) =>
      old.twinkle != twinkle || old.tilt != tilt || old.isDark != isDark;
}
