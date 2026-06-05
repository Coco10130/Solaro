import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class ConfirmationDialog extends StatelessWidget {
  const ConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Theme.of(context).dividerColor),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.08),
              spreadRadius: 12,
              blurRadius: 32,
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
                color: primaryColor.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.1),
                    spreadRadius: 12,
                    blurRadius: 32,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Icon(
                PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
                color: primaryColor,
                size: 32,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "Confirm your Payment",
              style: AppTextStyles.headingBold(context),
            ),
            const SizedBox(height: 8),
            Text(
              "Would you like to proceed with this celestial transaction?",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),

            const SizedBox(height: 32),

            Row(
              children: [
                Text(
                  "Amount",
                  style: AppTextStyles.bodyBold(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
                const Spacer(),
                Text(
                  "\$29.99",
                  style: AppTextStyles.bodyBold(
                    context,
                  ).copyWith(color: primaryColor),
                ),
              ],
            ),

            const SizedBox(height: 12),

            _divider(context),

            const SizedBox(height: 12),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Service",
                  style: AppTextStyles.bodyBold(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Text(
                    "2026 year Ahead Report",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: AppTextStyles.bodyBold(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Date",
                  style: AppTextStyles.bodyBold(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Text(
                    "Oct 24, 2025 • 11:11 PM",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: AppTextStyles.bodyBold(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            PrimaryButton(
              label: "Confirm and Pay",
              icon: Icon(
                PhosphorIcons.arrowRight(PhosphorIconsStyle.bold),
                size: 16,
              ),
              isIconRight: true,
              onTap: () {
                context.push('/processing');
              },
              radius: 12,
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () => context.pop(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).dividerColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Cancel",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySemiBold(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider(BuildContext context) {
    final dividerColor = Theme.of(context).dividerColor;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [
                  dividerColor,
                  Theme.of(context).colorScheme.onSecondary,
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Icon(
          PhosphorIcons.star(PhosphorIconsStyle.bold),
          size: 14,
          color: Theme.of(context).colorScheme.onSecondary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.onSecondary,
                  dividerColor,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
