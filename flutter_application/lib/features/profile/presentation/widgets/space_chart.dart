import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../../../report/presentation/bloc/ascendant/ascendant_state.dart';
import '../../../report/presentation/widgets/chart_overview/introduction.dart';
import '../bloc/natal_chart/natal_chart_state.dart';
import '../../../report/presentation/bloc/natal_chart/natal_chart_state.dart'
    as report_natal_chart;

class SpaceChart extends StatefulWidget {
  final AscendantState ascendantState;
  final NatalChartState state;
  final report_natal_chart.NatalChartState chartPlanetState;

  const SpaceChart({
    super.key,
    required this.state,
    required this.ascendantState,
    required this.chartPlanetState,
  });

  @override
  State<SpaceChart> createState() => _SpaceChartState();
}

class _SpaceChartState extends State<SpaceChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 120),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return switch (widget.state.status) {
      NatalChartStateStatus.error => _buildError(context),
      NatalChartStateStatus.loading => _buildLoading(context),
      NatalChartStateStatus.success => _buildSuccess(context),
      _ => SizedBox.shrink(),
    };
  }

  Widget _buildLabel(BuildContext context, bool isDark) {
    return Positioned(
      bottom: 16,
      left: 0,
      right: 0,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(500),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? Colors.white12 : Colors.black12,
                border: Border.all(color: Colors.white12),
                borderRadius: BorderRadius.circular(500),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${widget.state.natalChartResponseEntity?.label.sunSign} Sun",
                    style: AppTextStyles.captionSemiBold(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "•",
                    style: AppTextStyles.captionSemiBold(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "${widget.state.natalChartResponseEntity?.label.dominantElement} Dominant",
                    style: AppTextStyles.captionSemiBold(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Container(
      height: 350,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const RadialGradient(
          colors: [Color(0xFF2a1a3e), Color(0xFF200E35), Color(0xFF1a0a2e)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 40,
            color: Colors.white38,
          ),
          const SizedBox(height: 12),
          Text(
            'Failed to load chart',
            style: AppTextStyles.subHeadingSemiBold(
              context,
            ).copyWith(color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            'Please try again later.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Colors.white38),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading(BuildContext context) {
    return CustomShimmer(width: double.infinity, height: 350, radius: 24);
  }

  Widget _buildSuccess(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.only(bottom: 16, left: 8, right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: isDark
            ? const RadialGradient(
                colors: [
                  Color(0xFF2A1A3E),
                  Color(0xFF200E35),
                  Color(0xFF1A0A2E),
                ],
              )
            : const RadialGradient(
                colors: [
                  Color(0xFFF7F3FF),
                  Color(0xFFEEE7FF),
                  Color(0xFFE3D8FF),
                ],
              ),
      ),
      child: Column(
        children: [
          Introduction(
            ascendantState: widget.ascendantState,
            state: widget.chartPlanetState,
          ),
          _buildLabel(context, isDark),
        ],
      ),
    );
  }
}
