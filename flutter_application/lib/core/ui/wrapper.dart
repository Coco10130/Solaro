import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

import 'custom_bottom_nav_bar.dart';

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

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _calculateSelectedIndex(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.child,
      extendBody: true,
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        onTabChange: _onItemTapped,
      ),
    );
  }
}
