import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class VoidTabBar extends StatelessWidget {
  final TabController controller;

  const VoidTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(24),
          ),
          child: TabBar(
            controller: controller,
            splashFactory: NoSplash.splashFactory,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: Colors.transparent,
            dividerColor: Colors.transparent,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: AppColors.primaryGradient,
            ),
            labelColor: AppColors.textPrimary,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: const TextStyle(),
            tabs: const [
              Tab(text: "Self"),
              Tab(text: "Love"),
              Tab(text: "Social"),
              Tab(text: "Work"),
            ],
          ),
        ),
      ),
    );
  }
}
