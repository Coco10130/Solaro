import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../config/theme/app_text_styles.dart';

class BottomExpanded extends StatelessWidget {
  final IconData icon;
  final String tag;
  final String heading1;
  final String heading2;
  final String description;

  const BottomExpanded({
    super.key,
    required this.icon,
    required this.tag,
    required this.heading1,
    required this.heading2,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(500),
            border: Border.all(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 12,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                tag,
                style: AppTextStyles.captionBold(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          heading1,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 48,
            color: Theme.of(context).colorScheme.onPrimary,
            height: 0.9,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          heading2,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 48,
            fontStyle: FontStyle.italic,
            color: Theme.of(context).colorScheme.primary,
            height: 0.9,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          description,
          style: AppTextStyles.bodyRegular(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
