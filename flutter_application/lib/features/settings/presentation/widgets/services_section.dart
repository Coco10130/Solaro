import 'package:flutter/material.dart';
import 'package:flutter_application/features/settings/presentation/widgets/section_card.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_card_background.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_section_title.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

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
                color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.moon,
                title: 'Karma and Destiny',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.clockCounterClockwise,
                title: 'Matches History',
                onTap: () => context.push('/matches-history'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
