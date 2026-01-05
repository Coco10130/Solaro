import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/background.dart';
import 'package:go_router/go_router.dart';

import 'config/theme/app_colors.dart';
import 'core/presentation/ui/primary_button.dart';
import 'gen/assets.gen.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        type: BackgroundType.personalization,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned(
                      top: 40,
                      right: 40,
                      child: Image(image: Assets.images.star1.provider()),
                    ),
                    Positioned(
                      right: 0,
                      left: 0,
                      top: 80,
                      child: Image(image: Assets.images.scorpion.provider()),
                    ),
                  ],
                ),
              ),
              Text(
                'Explore the Solaro',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Solaro helps you explore cosmic wisdom, uncover hidden patterns, and find clarity in life's path.",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium,
              ),
              SizedBox(height: 32),
              PrimaryButton(
                text: 'GET STARTED',
                onPressed: () {
                  context.push('/personalization');
                },
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: AppTextStyles.bodyMedium,
                  ),
                  SizedBox(width: 4),
                  InkWell(
                    onTap: () {
                      context.push('/login');
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
