import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/gen/assets.gen.dart';

class SocialButton extends StatelessWidget {
  final AssetGenImage icon;
  final String label;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).dividerColor),
          borderRadius: BorderRadius.circular(500),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            icon.image(
              width: 16,
              height: 16,
              color: label == 'Sign in using Apple'
                  ? AppColors.darkTextPrimary
                  : null,
            ),
            const SizedBox(width: 12),
            Text(label, style: AppTextStyles.bodySemiBold(context)),
          ],
        ),
      ),
    );
  }
}
