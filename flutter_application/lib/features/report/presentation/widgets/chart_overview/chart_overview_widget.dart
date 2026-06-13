import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';
import 'package:flutter_application/features/report/presentation/widgets/chart_overview/planet_detail_sheet.dart';

import 'chart_constants.dart';
import 'chart_hit_tester.dart';
import 'chart_overview_painter.dart';
import 'chart_paint_helper.dart';

class ChartOverviewWidget extends StatefulWidget {
  final double ascendantDegree;
  final List<double> houseCusps;
  final List<ChartPlanetEntity> planets;
  final double size;
  final bool isOnboarding;

  const ChartOverviewWidget({
    super.key,
    required this.ascendantDegree,
    required this.houseCusps,
    required this.planets,
    this.size = 320,
    this.isOnboarding = false,
  });

  @override
  State<ChartOverviewWidget> createState() => _ChartOverviewWidgetState();
}

class _ChartOverviewWidgetState extends State<ChartOverviewWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _hintController;
  late Animation<double> _hintAnimation;
  bool _showHint = true;
  String? _selectedPlanetName;

  @override
  void initState() {
    super.initState();
    _hintController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _hintAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _hintController, curve: Curves.easeOut));
    _hintController.forward().then((_) {
      if (mounted) setState(() => _showHint = false);
    });
  }

  @override
  void dispose() {
    _hintController.dispose();
    super.dispose();
  }

  void _onTap(TapUpDetails details) {
    final center = Offset(widget.size / 2, widget.size / 2);
    final R = widget.size / 2 * 0.968;
    final planetRingR = R * ChartConstants.kPlanet;

    final tapped = ChartHitTester.findTappedPlanet(
      tapPosition: details.localPosition,
      planets: widget.planets,
      ascendantDegree: widget.ascendantDegree,
      planetRingR: planetRingR,
      center: center,
      threshold: 22.0,
    );

    if (tapped == null) return;

    setState(() => _selectedPlanetName = tapped.name);

    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: PlanetDetailSheet(planet: tapped, houseCusps: widget.houseCusps),
      ),
    ).then((_) {
      if (mounted) setState(() => _selectedPlanetName = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: widget.isOnboarding ? null : _onTap,
      child: Stack(
        children: [
          SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: ChartOverviewPainter(
                ascendantDegree: widget.ascendantDegree,
                houseCusps: widget.houseCusps,
                planets: widget.planets,
                selectedPlanetName: _selectedPlanetName,
              ),
            ),
          ),
          if (_showHint)
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _hintAnimation,
                builder: (context, _) => CustomPaint(
                  painter: _PlanetHintPainter(
                    planets: widget.planets,
                    ascendantDegree: widget.ascendantDegree,
                    progress: _hintAnimation.value,
                    size: widget.size,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PlanetHintPainter extends CustomPainter {
  final List<ChartPlanetEntity> planets;
  final double ascendantDegree;
  final double progress;
  final double size;

  const _PlanetHintPainter({
    required this.planets,
    required this.ascendantDegree,
    required this.progress,
    required this.size,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final center = Offset(size / 2, size / 2);
    final R = size / 2 * 0.968;
    final ringR = R * ChartConstants.kPlanet;

    final sorted = [...planets]
      ..sort((a, b) => a.longitude.compareTo(b.longitude));
    final angles = sorted
        .map((p) => ChartPaintHelpers.toAngle(p.longitude, ascendantDegree))
        .toList();

    // Fixed spread logic
    for (int i = 1; i < angles.length; i++) {
      var diff = angles[i] - angles[i - 1];
      int guard = 0;
      while (diff > 1e-9 && guard++ < 100) {
        diff -= 2 * pi;
      }
      if (diff.abs() < ChartConstants.minPlanetGap) {
        angles[i] = angles[i - 1] - ChartConstants.minPlanetGap;
      }
    }

    for (int i = 0; i < sorted.length; i++) {
      final pos = ChartPaintHelpers.pointAt(center, ringR, angles[i]);
      final radius = 9.0 + progress * 14.0;
      final opacity = (1.0 - progress).clamp(0.0, 1.0);

      canvas.drawCircle(
        pos,
        radius,
        Paint()
          ..color = sorted[i].color.withValues(alpha: opacity * 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
  }

  @override
  bool shouldRepaint(_PlanetHintPainter old) => old.progress != progress;
}
