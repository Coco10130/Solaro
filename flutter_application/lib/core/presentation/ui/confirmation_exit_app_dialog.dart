import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';

class ConfirmationExitAppDialog extends StatelessWidget {
  const ConfirmationExitAppDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.card,
      title: Text(
        'Exit App',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          fontFamily: 'Poppins',
        ),
      ),
      content: Text(
        'Are you sure you want to exit the application?',
        style: TextStyle(color: AppColors.textSecondary),
      ),
      // actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            'Cancel',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: AppColors.surface,
          ),
          child: Text('Quit', style: TextStyle(color: AppColors.textPrimary)),
        ),
      ],
    );
  }
}
