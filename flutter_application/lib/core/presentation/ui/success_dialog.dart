import 'package:flutter/material.dart';
import '../../../config/theme/app_text_styles.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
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
              child: Icon(
                Icons.check_rounded,
                size: 40,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Purchase Successful",
              style: AppTextStyles.headingMedium(context),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              "Your 2026 Year Ahead Report has been unlocked and is now available in your account.",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(context),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("View Report"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
