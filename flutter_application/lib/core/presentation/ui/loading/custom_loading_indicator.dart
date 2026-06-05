import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatefulWidget {
  const CustomLoadingIndicator({super.key});

  @override
  State<CustomLoadingIndicator> createState() => _CustomLoadingIndicatorState();
}

class _CustomLoadingIndicatorState extends State<CustomLoadingIndicator>
    with TickerProviderStateMixin {
  late final AnimationController _outerOrbit;
  late final AnimationController _innerOrbit;
  late final AnimationController _sunGlow;

  // Sun — warm amber, intentionally theme-independent
  static const _sunCore = Color(0xFFFFE8A3);
  static const _sunMid = Color(0xFFE8A92E);
  static const _sunOuter = Color(0xFFC47D0E);

  @override
  void initState() {
    super.initState();
    _outerOrbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _innerOrbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true); 

    _sunGlow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _outerOrbit.dispose();
    _innerOrbit.dispose();
    _sunGlow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: isDark ? 0.18 : 0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.45)
                      : Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.10),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildMiniOrrery(isDark),
                const SizedBox(height: 10),
                _buildLabel(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Mini orrery ────────────────────────────────────────────────────────────

  Widget _buildMiniOrrery(bool isDark) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer ring
          _buildRing(
            52,
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.20),
          ),
          // Inner ring
          _buildRing(
            32,
            Theme.of(
              context,
            ).dividerColor.withValues(alpha: isDark ? 0.55 : 0.90),
          ),
          // Sun
          _buildSun(isDark),
          // Outer planet — primary violet
          _buildOrbitingPlanet(
            controller: _outerOrbit,
            radius: 26,
            color: Theme.of(context).colorScheme.primary,
            size: 5,
          ),
          // Inner planet — border/muted
          _buildOrbitingPlanet(
            controller: _innerOrbit,
            radius: 16,
            color: Theme.of(context).dividerColor,
            size: 4.5,
          ),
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

  Widget _buildSun(bool isDark) {
    return AnimatedBuilder(
      animation: _sunGlow,
      builder: (context, _) {
        final t = _sunGlow.value;
        return Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              center: Alignment(-0.3, -0.3),
              colors: [_sunCore, _sunMid, _sunOuter],
              stops: [0.0, 0.55, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: _sunMid.withValues(
                  alpha: isDark ? 0.75 + 0.25 * t : 0.60 + 0.20 * t,
                ),
                blurRadius: 8 + 5 * t,
              ),
              BoxShadow(
                color: _sunMid.withValues(
                  alpha: isDark ? 0.25 + 0.15 * t : 0.18 + 0.12 * t,
                ),
                blurRadius: 16 + 8 * t,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrbitingPlanet({
    required AnimationController controller,
    required double radius,
    required Color color,
    required double size,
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
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.85), blurRadius: 5),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Label ──────────────────────────────────────────────────────────────────

  Widget _buildLabel() {
    return Text(
      'LOADING',
      style: TextStyle(
        fontFamily: 'Cormorant Garamond',
        fontSize: 10,
        fontWeight: FontWeight.w400,
        letterSpacing: 2.4,
        color: Theme.of(
          context,
        ).colorScheme.onSecondary.withValues(alpha: 0.80),
      ),
    );
  }
}
