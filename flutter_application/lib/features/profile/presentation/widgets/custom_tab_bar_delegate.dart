import 'package:flutter/material.dart';

class CustomTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  final Function(int) onTabTap;
  final bool isScrolled;

  CustomTabBarDelegate({
    required this.tabController,
    required this.onTabTap,
    required this.isScrolled,
  });

  @override
  double get minExtent => 56.0;

  @override
  double get maxExtent => 56.0;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(color: Colors.transparent),
      padding: EdgeInsets.only(
        left: isScrolled ? 0 : 16,
        right: isScrolled ? 0 : 16,
        bottom: 8,
      ),
      child: AnimatedBuilder(
        animation: tabController,
        builder: (context, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(isScrolled ? 0 : 12),
              boxShadow: isScrolled
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isScrolled ? 16 : 6,
              vertical: 6,
            ),
            child: Row(
              children: [
                _buildTab(context, 0, 'Chart'),
                _buildTab(context, 1, 'Table'),
                _buildTab(context, 2, 'Aspects'),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index, String text) {
    final isSelected = tabController.index == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTabTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).cardColor
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(CustomTabBarDelegate oldDelegate) {
    return tabController != oldDelegate.tabController ||
        isScrolled != oldDelegate.isScrolled;
  }
}
