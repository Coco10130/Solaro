import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:go_router/go_router.dart';

import '../../../../gen/assets.gen.dart';

class SuccessModal extends StatelessWidget {
  const SuccessModal({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: isDark
                      ? Assets.images.checkDarkMode.provider()
                      : Assets.images.checkLightMode.provider(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "Email Verified",
              textAlign: TextAlign.center,
              style: AppTextStyles.headingBold(context),
            ),
            const SizedBox(height: 12),
            Text(
              "Your cosmic journey begins now. Let's create your astrological profile.",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: "CONTINUE",
              onTap: () {
                context.go('/auth-layout');
              },
            ),
          ],
        ),
      ),
    );
  }
}
