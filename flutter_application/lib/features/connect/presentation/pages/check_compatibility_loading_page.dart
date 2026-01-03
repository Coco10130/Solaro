import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:flutter_application/core/presentation/ui/custom_circle_indicator.dart';

class CheckCompatibilityLoadingPage extends StatefulWidget {
  const CheckCompatibilityLoadingPage({super.key});

  @override
  State<CheckCompatibilityLoadingPage> createState() =>
      _CheckCompatibilityLoadingPageState();
}

class _CheckCompatibilityLoadingPageState
    extends State<CheckCompatibilityLoadingPage> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startProgressSimulation();
  }

  void _startProgressSimulation() {
    final steps = [
      (Duration(milliseconds: 500), 0.2), // 20% after 500ms
      (Duration(milliseconds: 1000), 0.4), // 40% after 1s total
      (Duration(milliseconds: 1500), 0.6), // 60% after 1.5s total
      (Duration(milliseconds: 2000), 0.8), // 80% after 2s total
      (Duration(milliseconds: 2500), 0.95), // 95% after 2.5s total
      (Duration(milliseconds: 3000), 1.0), // 100% after 3s total
    ];

    for (var step in steps) {
      Future.delayed(step.$1, () {
        if (mounted) {
          setState(() {
            _progress = step.$2;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Background(type: BackgroundType.secondary, child: _buildBody());
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomCircleProgressIndicator(
              percent: _progress,
              navigationRoute: '/compatibility-result',
            ),
            const SizedBox(height: 32),
            _buildLoadingMessage(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMessage() {
    final loadingMessage = _getLoadingMessage(_progress);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          loadingMessage,
          style: TextStyle(
            fontSize: 18,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "We're analyzing your compatibility. This will only take a moment.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  String _getLoadingMessage(double progress) {
    if (progress < 0.2) return 'Tuning into your shared energy...';
    if (progress < 0.4) return 'Tracing your soul paths...';
    if (progress < 0.6) return 'Reading your cosmic blueprints...';
    if (progress < 0.8) return 'Weaving your destiny lines...';
    if (progress < 0.95) return 'Measuring emotional harmony...';
    return 'Revealing your cosmic bond...';
  }
}
