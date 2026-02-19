import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import 'section_card.dart';
import 'settings_card_background.dart';
import 'settings_section_title.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionTitle(title: 'Support'),
        const SizedBox(height: 16),
        SettingsCardBackground(
          child: Column(
            children: [
              SectionCard(
                icon: PhosphorIconsFill.file,
                title: 'Terms of Services',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: AppColors.borderLight.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.question,
                title: 'Help and Support',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: AppColors.borderLight.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.info,
                title: 'About the App',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
