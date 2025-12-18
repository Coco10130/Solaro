import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/widget/custom_app_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class Wrapper extends StatefulWidget {
  final Widget child;
  const Wrapper({super.key, required this.child});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/void')) return 1;
    if (location.startsWith('/connect')) return 2;
    if (location.startsWith('/chat')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onItemTapped(int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/void');
        break;
      case 2:
        context.go('/connect');
        break;
      case 3:
        context.go('/chat');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  String _getAppBarTitle(int index) {
    switch (index) {
      case 1:
        return 'Void';
      case 2:
        return 'Connect';
      case 3:
        return 'Chat';
      case 4:
        return 'Profile';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _calculateSelectedIndex(context);
    final showAppBar = selectedIndex >= 1 && selectedIndex <= 4;

    return Scaffold(
      appBar: showAppBar
          ? PreferredSize(
              preferredSize: Size.fromHeight(100),
              child: CustomAppBar(
                title: _getAppBarTitle(selectedIndex),
                index: selectedIndex,
              ),
            )
          : null,
      body: widget.child,
      extendBody: true,
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(gradient: AppGradients.borderGradient),
              child: Container(
                height: 70,
                margin: const EdgeInsets.all(.5),
                decoration: BoxDecoration(
                  color: AppColors.container.withValues(alpha: .6),
                  borderRadius: BorderRadius.circular(24),
                  // gradient: AppGradients.borderGradient,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(
                      icon: FontAwesomeIcons.house,
                      label: 'Home',
                      index: 0,
                      selectedIndex: selectedIndex,
                    ),
                    _buildNavItem(
                      icon: FontAwesomeIcons.message,
                      label: 'Void',
                      index: 1,
                      selectedIndex: selectedIndex,
                    ),
                    _buildNavItem(
                      icon: FontAwesomeIcons.heart,
                      label: 'Connect',
                      index: 2,
                      selectedIndex: selectedIndex,
                    ),
                    _buildNavItem(
                      icon: FontAwesomeIcons.message,
                      label: 'Chat',
                      index: 3,
                      selectedIndex: selectedIndex,
                    ),
                    _buildNavItem(
                      icon: FontAwesomeIcons.user,
                      label: 'Profile',
                      index: 4,
                      selectedIndex: selectedIndex,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required int selectedIndex,
  }) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          Positioned(
            top: -6,
            right: 0,
            left: 0,
            child: isSelected
                ? Center(
                    child: Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  )
                : SizedBox.shrink(),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(
                icon,
                color: isSelected
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                size: 20,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
