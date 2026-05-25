import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:flutter_application/features/auth/presentation/widgets/success_modal.dart';
import 'package:flutter_application/gen/assets.gen.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/back_header.dart';

class EmailOtpPage extends StatelessWidget {
  const EmailOtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(children: [_buildSafeArea(context)]));
  }

  Widget _buildSafeArea(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            BackHeader(title: ""),
            const SizedBox(height: 32),
            Container(
              height: 250,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: isDark
                      ? Assets.images.otpDarkMode.provider()
                      : Assets.images.otpLightMode.provider(),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Enter OTP',
              textAlign: TextAlign.center,
              style: AppTextStyles.headingSemiBold(
                context,
              ).copyWith(fontSize: 24),
            ),
            const SizedBox(height: 12),
            Text(
              "We have sent you OTP to your email \n address for verification",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Padding(
                  padding: EdgeInsets.only(right: index != 5 ? 12 : 0),
                  child: _otpContainer(context),
                );
              }),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: "NEXT",
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  barrierColor: Colors.black.withValues(alpha: 0.5),
                  builder: (context) {
                    return BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                      child: const SuccessModal(),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 24),
            const Spacer(),
            Text(
              "Didn't receive the OTP?",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              "Resend Code",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyRegular(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otpContainer(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor, width: 2.5),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
