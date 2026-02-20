import 'package:flutter/material.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/natal_chart_response_entity.dart';
import 'space_chart_painter.dart'; // Import your painter

class SpaceChart extends StatefulWidget {
  final LabelEntity? label;

  const SpaceChart({super.key, this.label});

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
    return Stack(
      children: [
        Container(
          height: 350,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const RadialGradient(
              colors: [Color(0xFF2a1a3e), Color(0xFF200E35), Color(0xFF1a0a2e)],
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(320, 320), // Adjust size as needed
                    painter: SpaceChartPainter(animation: _controller),
                  );
                },
              ),
            ),
          ),
        ),
        _buildLabel(context),
      ],
    );
  }

  Widget _buildLabel(BuildContext context) {
    return Positioned(
      bottom: 16,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white12,
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(500),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${widget.label?.sunSign} Sun",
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
                "${widget.label?.dominantElement} Dominant",
                style: AppTextStyles.captionSemiBold(
                  context,
                ).copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
