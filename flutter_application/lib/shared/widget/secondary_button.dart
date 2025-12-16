import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/shared/widget/secondary_button_background.dart';

enum SecondaryButtonType { google, apple }

class SecondaryButton extends StatelessWidget {
  final String text;
  final String icon;
  final SecondaryButtonType type;
  final VoidCallback? onPressed;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.icon,
    required this.type,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SecondaryButtonBackground(
        leftPad: 16,
        rightPad: 16,
        topPad: 16,
        bottomPad: 16,
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: type == SecondaryButtonType.apple
                  ? AppColors.textPrimary
                  : null,
            ),
            SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
