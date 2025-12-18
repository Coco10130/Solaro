import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/widget/app_background.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CreatingAccountPage extends StatefulWidget {
  const CreatingAccountPage({super.key});

  @override
  State<CreatingAccountPage> createState() => _CreatingAccountPageState();
}

class _CreatingAccountPageState extends State<CreatingAccountPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          context.push('/home');
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(type: AppBackgroundType.personalization, child: body(context)),
    );
  }

  Widget body(BuildContext context) {
    final percent = _animation.value;
    final displayPercent = (percent * 100).toInt();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircularPercentIndicator(
          percent: percent,
          radius: 100.0,
          lineWidth: 16.0,
          animation: false,
          linearGradient: AppGradients.primary,
          backgroundColor: Colors.grey.shade900,
          circularStrokeCap: CircularStrokeCap.round,
          center: Text(
            '$displayPercent%',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 24,
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'Creating your profile  . . .',
          style: TextStyle(fontSize: 18, color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
