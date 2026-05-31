import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class AskTheStarsHeader extends StatelessWidget {
  const AskTheStarsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Icon(
            Theme.of(context).platform == TargetPlatform.iOS
                ? PhosphorIconsBold.caretLeft
                : PhosphorIconsBold.arrowLeft,
          ),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                isDark
                    ? Colors.deepPurple.shade600
                    : Colors.deepPurpleAccent.shade400,
              ],
              stops: const [0.3, 0.7],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            boxShadow: !isDark
                ? [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            PhosphorIcons.moonStars(PhosphorIconsStyle.fill),
            size: 20,
            color: isDark ? Colors.amber : Colors.amberAccent,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Celestial Insight',
                style: AppTextStyles.bodySemiBold(context),
              ),
              Text(
                'Find clarity through cosmic insight',
                style: AppTextStyles.captionRegular(
                  context,
                ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
