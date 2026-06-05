import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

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
                color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.question,
                title: 'Help and Support',
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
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
