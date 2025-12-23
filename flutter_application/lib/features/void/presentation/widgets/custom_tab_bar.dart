import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/ui/animated_card.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final int activeIndex;
  final Function(int) onTabTap;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.activeIndex,
    required this.onTabTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          tabs.length,
          (index) => Expanded(
            child: GestureDetector(
              onTap: () => onTabTap(index),
              child: tabCard(tabs[index], isActive: index == activeIndex),
            ),
          ),
        ),
      ),
    );
  }

  Widget tabCard(String text, {required bool isActive}) {
    return AnimatedCard(
      useCardBackground: false,
      isSelected: isActive,
      useBoxShadow: false,
      childBuilder: (context, value) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: isActive
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.w600 : null,
              ),
            ),
          ),
        );
      },
    );
  }
}
