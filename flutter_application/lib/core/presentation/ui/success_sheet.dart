import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/app_text_styles.dart';
import '../../../gen/assets.gen.dart';
import 'primary_button.dart';

class SuccessSheet extends StatelessWidget {
  final String label;
  final String subLabel;

  const SuccessSheet({super.key, required this.label, required this.subLabel});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Theme.of(context).dividerColor),
          boxShadow: [
            BoxShadow(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: isDark ? 0.09 : 0.3),
              blurRadius: 32,
              spreadRadius: 4,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
              ),
              child: Image(
                image: isDark
                    ? Assets.images.checkDarkMode.provider()
                    : Assets.images.checkLightMode.provider(),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              label,
              style: AppTextStyles.headingBold(context),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              subLabel,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),

            const SizedBox(height: 24),

            PrimaryButton(
              label: "DONE",
              onTap: () {
                context.go('/home');
              },
            ),
          ],
        ),
      ),
    );
  }
}
