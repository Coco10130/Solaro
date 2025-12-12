import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/app_background.dart';

class CreatingAccountPage extends StatelessWidget {
  const CreatingAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textMuted),
          ),
          child: Center(
            child: Text(
              'Creating account loading',
              style: TextStyle(color: AppColors.textMuted, fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
