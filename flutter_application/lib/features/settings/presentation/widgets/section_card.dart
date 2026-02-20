import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool showArrow;

  const SectionCard({
    super.key,
    required this.icon,
    required this.title,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textPrimary),
        SizedBox(width: 16),
        Expanded(child: Text(title, style: AppTextStyles.bodyMedium(context))),
        SizedBox(width: 16),
        if (showArrow)
          Icon(
            PhosphorIconsRegular.caretRight,
            size: 16,
            color: AppColors.textTertiary,
          ),
      ],
    );
  }
}
