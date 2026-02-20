import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';

enum SnackbarType { success, error }

void snackBar(
  BuildContext context,
  String message, {
  SnackbarType type = SnackbarType.success,
}) {
  IconData icon;
  Color backgroundColor;

  switch (type) {
    case SnackbarType.success:
      icon = Icons.check_circle;
      backgroundColor = AppColors.success;
      break;
    case SnackbarType.error:
      icon = Icons.error;
      backgroundColor = AppColors.error;
      break;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message.isNotEmpty
                    ? message[0].toUpperCase() + message.substring(1)
                    : message,
                style: AppTextStyles.bodyMedium(context).copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
  );
}
