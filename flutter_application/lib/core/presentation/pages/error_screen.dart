import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';

class ErrorScreen extends StatelessWidget {
  final String errorMessage;
  final VoidCallback? onTap;
  const ErrorScreen({super.key, required this.errorMessage, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: AppColors.background),
        child: Column(
          children: [
            Text(errorMessage, style: AppTextStyles.heading3SemiBold),
            PrimaryButton(text: 'Try again', onPressed: onTap),
          ],
        ),
      ),
    );
  }
}
