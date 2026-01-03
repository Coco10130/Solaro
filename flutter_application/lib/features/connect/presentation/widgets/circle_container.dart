import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:dotted_border/dotted_border.dart';

import '../../../../config/theme/app_colors.dart';

class CircleContainer extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const CircleContainer({super.key, this.icon = Icons.person_add, this.onTap});

  @override
  State<CircleContainer> createState() => _CircleContainerState();
}

class _CircleContainerState extends State<CircleContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: CardBackground(
        stroke: false,
        radius: 500,
        child: DottedBorder(
          // animation: controller,
          options: RoundedRectDottedBorderOptions(
            dashPattern: [6, 3],
            radius: Radius.circular(500),
            gradient: AppColors.primaryGradient,
          ),
          child: SizedBox(
            height: 120,
            width: 120,
            child: Center(
              child: Icon(
                widget.icon,
                color: AppColors.textSecondary,
                size: 32,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
