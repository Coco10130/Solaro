import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../config/theme/app_colors.dart';
import '../../../config/theme/app_text_styles.dart';

class MyBottomNavigationBar extends StatelessWidget {
  const MyBottomNavigationBar({super.key});

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;

    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/forecast')) return 1;
    if (location.startsWith('/report')) return 2;
    if (location.startsWith('/match')) return 3;
    if (location.startsWith('/explore')) return 4;

    return 0; // default to home
  }

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/forecast');
        break;
      case 2:
        context.go('/report');
        break;
      case 3:
        context.go('/match');
        break;
      case 4:
        context.go('/explore');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: BottomNavigationBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        type: BottomNavigationBarType.fixed,
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(context, index),
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppTextStyles.bodyBold(context),
        unselectedLabelStyle: AppTextStyles.bodyRegular(
          context,
        ).copyWith(color: AppColors.textSecondary),
        items: [
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.house(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.house(PhosphorIconsStyle.fill)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.regular)),
            activeIcon: Icon(
              PhosphorIcons.calendarBlank(PhosphorIconsStyle.fill),
            ),
            label: 'Forecast',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.userCircle(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.userCircle(PhosphorIconsStyle.fill)),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.heart(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.heart(PhosphorIconsStyle.fill)),
            label: 'Match',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.compass(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.compass(PhosphorIconsStyle.fill)),
            label: 'Explore',
          ),
        ],
      ),
    );
  }
}
