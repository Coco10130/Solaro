import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/settings/presentation/widgets/section_card.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_card_background.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_section_title.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionTitle(title: 'Services'),
        const SizedBox(height: 16),
        SettingsCardBackground(
          child: Column(
            children: [
              SectionCard(
                icon: PhosphorIconsFill.sparkle,
                title: 'Free Prediction',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: AppColors.borderLight.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.moon,
                title: 'Karma and Destiny',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: AppColors.borderLight.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.heart,
                title: 'Saved Matches',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
