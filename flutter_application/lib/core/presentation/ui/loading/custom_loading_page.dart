import 'dart:math';
import 'package:flutter/material.dart';
import 'loading_palette.dart';

class _Star {
  final double x, y, size, delay;
  final Color color;
  const _Star({
    required this.x,
    required this.y,
    required this.size,
    required this.delay,
    required this.color,
  });
}

class CustomLoadingPage extends StatefulWidget {
  final String label;
  final String? subLabel;

  const CustomLoadingPage({
    super.key,
    this.label = 'Reading the stars',
    this.subLabel = 'Aligning your celestial chart',
  });

  @override
  State<CustomLoadingPage> createState() => _CustomLoadingPageState();
}

class _CustomLoadingPageState extends State<CustomLoadingPage>
    with TickerProviderStateMixin {
  late final AnimationController _orbit1;
  late final AnimationController _orbit2;
  late final AnimationController _orbit3;
  late final AnimationController _sunPulse;
  late final AnimationController _dotController;
  late final AnimationController _starController;

  late final List<Animation<double>> _dotOpacities;
  late final List<Animation<double>> _dotScales;

  // Sun stays warm amber regardless of mode
  static const _sunCore = Color(0xFFFFE8A3);
  static const _sunMid = Color(0xFFE8A92E);
  static const _sunOuter = Color(0xFFC47D0E);

  List<_Star> _stars = [];
  LoadingPalette? _cachedPalette;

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

    _sunPulse = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _dotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _dotOpacities = List.generate(3, (i) {
      final start = i * 0.14;
      return TweenSequence<double>([
        TweenSequenceItem(
          tween: Tween(
            begin: 0.35,
            end: 1.0,
          ).chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50,
        ),
        TweenSequenceItem(
          tween: Tween(
            begin: 1.0,
            end: 0.35,
          ).chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50,
        ),
      ]).animate(
        CurvedAnimation(
          parent: _dotController,
          curve: Interval(start, start + 0.6),
        ),
      );
    });

    _dotScales = List.generate(3, (i) {
      final start = i * 0.14;
      return TweenSequence<double>([
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.45), weight: 50),
        TweenSequenceItem(tween: Tween(begin: 1.45, end: 1.0), weight: 50),
      ]).animate(
        CurvedAnimation(
          parent: _dotController,
          curve: Interval(start, start + 0.6),
        ),
      );
    });
  }

  // Regenerate stars when palette changes (mode switch)
  void _refreshStars(LoadingPalette palette) {
    final rng = Random();
    _stars = List.generate(
      60,
      (_) => _Star(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: rng.nextDouble() * 2 + 0.8,
        delay: rng.nextDouble(),
        color: palette.starColors[rng.nextInt(palette.starColors.length)],
      ),
    );
  }

  @override
  void dispose() {
    _orbit1.dispose();
    _orbit2.dispose();
    _orbit3.dispose();
    _sunPulse.dispose();
    _dotController.dispose();
    _starController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = LoadingPalette.of(context);

    // Regenerate stars only when mode actually changes
    if (_cachedPalette?.background != palette.background) {
      _cachedPalette = palette;
      _refreshStars(palette);
    }

    return ColoredBox(
      color: palette.background,
      child: SizedBox.expand(
        child: Stack(
          children: [
            ..._stars.map((s) => _buildStar(s)),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildOrrery(palette),
                  const SizedBox(height: 32),
                  _buildLabel(palette),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStar(_Star star) {
    return AnimatedBuilder(
      animation: _starController,
      builder: (context, _) {
        final t = ((_starController.value + star.delay) % 1.0);
        final opacity = (0.12 + 0.73 * sin(t * pi)).clamp(0.0, 1.0);
        return Positioned(
          left: MediaQuery.sizeOf(context).width * star.x,
          top: MediaQuery.sizeOf(context).height * star.y,
          child: Opacity(
            opacity: opacity,
            child: Container(
              width: star.size,
              height: star.size,
              decoration: BoxDecoration(
                color: star.color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  // ── Orrery ─────────────────────────────────────────────────────────────────

  Widget _buildOrrery(LoadingPalette p) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _buildRing(80, p.ring1.withValues(alpha: 0.25)),
          _buildRing(140, p.ring2.withValues(alpha: 0.60)),
          _buildRing(200, p.ring3.withValues(alpha: 0.90)),
          _buildOrbitingPlanet(
            controller: _orbit1,
            radius: 40,
            color: p.planet1,
            size: 9,
          ),
          _buildOrbitingPlanet(
            controller: _orbit2,
            radius: 70,
            color: p.planet2,
            size: 9,
          ),
          _buildOrbitingPlanet(
            controller: _orbit3,
            radius: 100,
            color: p.planet3,
            size: 8,
            borderColor: p.planet3Border,
          ),
          _buildSun(),
        ],
      ),
    );
  }

  Widget _buildRing(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1),
      ),
    );
  }

  Widget _buildOrbitingPlanet({
    required AnimationController controller,
    required double radius,
    required Color color,
    required double size,
    Color? borderColor,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final angle = controller.value * 2 * pi;
        return Transform.translate(
          offset: Offset(cos(angle) * radius, sin(angle) * radius),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: borderColor != null
                  ? Border.all(color: borderColor, width: 1)
                  : null,
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.85), blurRadius: 7),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSun() {
    return AnimatedBuilder(
      animation: _sunPulse,
      builder: (context, _) {
        final t = _sunPulse.value;
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              center: Alignment(-0.3, -0.3),
              colors: [_sunCore, _sunMid, _sunOuter],
              stops: [0.0, 0.6, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: _sunMid.withValues(alpha: 0.50 + 0.30 * t),
                blurRadius: 20 + 10 * t,
              ),
              BoxShadow(
                color: _sunMid.withValues(alpha: 0.18 + 0.17 * t),
                blurRadius: 44 + 16 * t,
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Label ──────────────────────────────────────────────────────────────────

  Widget _buildLabel(LoadingPalette p) {
    return Column(
      children: [
        Text(
          widget.label.toUpperCase(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Cormorant Garamond',
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: p.textMain,
            letterSpacing: 2.8,
          ),
        ),
        if (widget.subLabel != null) ...[
          const SizedBox(height: 8),
          Text(
            widget.subLabel!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Cormorant Garamond',
              fontSize: 13,
              fontStyle: FontStyle.italic,
              color: p.textSub,
              letterSpacing: 0.8,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            return AnimatedBuilder(
              animation: _dotController,
              builder: (context, _) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Transform.scale(
                    scale: _dotScales[i].value,
                    child: Opacity(
                      opacity: _dotOpacities[i].value,
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: p.dot,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
