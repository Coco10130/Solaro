import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CustomCircleProgressIndicator extends StatefulWidget {
  final String? navigationRoute;
  final Object? navigationExtra;
  final double percent;
  final double radius;
  final Color card;
  final double lineWidth;
  final double fontSize;

  const CustomCircleProgressIndicator({
    super.key,
    this.navigationRoute,
    this.navigationExtra,
    required this.percent,
    this.radius = 100.0,
    this.card = AppColors.card,
    this.lineWidth = 24.0,
    this.fontSize = 24,
  });

  @override
  State<CustomCircleProgressIndicator> createState() =>
      _CustomCircleProgressIndicatorState();
}

class _CustomCircleProgressIndicatorState
    extends State<CustomCircleProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
  }

  @override
  void didUpdateWidget(CustomCircleProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ✅ Animate when percent changes
    if (oldWidget.percent != widget.percent) {
      _animateToPercent(widget.percent);
    }
  }

  void _initializeAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation =
        Tween<double>(begin: 0.0, end: 0.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        )..addListener(() {
          setState(() {});
        });

    // ✅ Start animation to the initial percent
    _animateToPercent(widget.percent);
  }

  void _animateToPercent(double targetPercent) {
    if (!mounted) return;

    _animation = Tween<double>(
      begin: _animation.value,
      end: targetPercent,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward(from: 0.0);

    // ✅ Navigate when progress reaches 100%
    if (targetPercent >= 1.0) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted && widget.navigationRoute != null) {
          // WILL TURN INTO GO LATER
          context.push(widget.navigationRoute!, extra: widget.navigationExtra);
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _buildProgressIndicator();
  }

  Widget _buildProgressIndicator() {
    final percent = _animation.value;
    final displayPercent = (percent * 100).toInt();

    return CircularPercentIndicator(
      percent: percent,
      radius: widget.radius,
      lineWidth: widget.lineWidth,
      animation: false,
      linearGradient: AppColors.primaryGradient,
      backgroundColor: widget.card,
      circularStrokeCap: CircularStrokeCap.round,
      center: Text(
        '$displayPercent%',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: widget.fontSize,
        ),
      ),
    );
  }
}
