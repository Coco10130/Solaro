import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool showArrow;
  final VoidCallback? onTap;

  const SectionCard({
    super.key,
    required this.icon,
    required this.title,
    this.showArrow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          SizedBox(width: 16),
          Expanded(
            child: Text(title, style: AppTextStyles.bodyMedium(context)),
          ),
          SizedBox(width: 16),
          if (showArrow)
            Icon(
              PhosphorIconsRegular.caretRight,
              size: 16,
              color: Theme.of(context).colorScheme.onTertiary,
            ),
        ],
      ),
    );
  }
}
