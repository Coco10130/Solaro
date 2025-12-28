import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CustomBottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onTabChange;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChange,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.background),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              _buildNavItem(
                icon: PhosphorIcons.house(PhosphorIconsStyle.fill),
                label: 'Home',
                index: 0,
                isSelected: widget.selectedIndex == 0,
              ),
              const SizedBox(width: 6),
              _buildNavItem(
                icon: PhosphorIcons.moonStars(PhosphorIconsStyle.fill),
                label: 'Void',
                index: 1,
                isSelected: widget.selectedIndex == 1,
              ),
              const SizedBox(width: 6),
              _buildNavItem(
                icon: PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
                label: 'Link',
                index: 2,
                isSelected: widget.selectedIndex == 2,
              ),
              const SizedBox(width: 6),
              _buildNavItem(
                icon: PhosphorIcons.chatTeardropText(PhosphorIconsStyle.fill),
                label: 'Chat',
                index: 3,
                isSelected: widget.selectedIndex == 3,
              ),
              const SizedBox(width: 6),
              _buildNavItem(
                icon: PhosphorIcons.user(PhosphorIconsStyle.fill),
                label: 'Profile',
                index: 4,
                isSelected: widget.selectedIndex == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: isSelected ? 2 : 1),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      builder: (context, flex, _) {
        return Expanded(
          flex: (flex * 100).round(),
          child: GestureDetector(
            onTap: () => widget.onTabChange(index),
            child: Container(
              padding: const EdgeInsets.all(6),
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.primaryGradient : null,
                      borderRadius: BorderRadius.circular(500),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      size: 24,
                    ),
                  ),
                  Flexible(
                    child: isSelected
                        ? Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodyMediumSemiBold.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
