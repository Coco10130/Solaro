import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

import '../ui/bottom_navigation_bar.dart';

class Wrapper extends StatelessWidget {
  final Widget child;

  const Wrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: child),
      bottomNavigationBar: MyBottomNavigationBar(),
    );
  }
}
