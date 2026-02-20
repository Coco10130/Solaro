import 'package:flutter/material.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_card_background.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../core/presentation/ui/back_header.dart';
import '../widgets/section_card.dart';

class AppearancePage extends StatelessWidget {
  const AppearancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              BackHeader(title: 'Appearance'),
              const SizedBox(height: 24),
              _buildOptions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptions(BuildContext context) {
    return SettingsCardBackground(
      child: Column(
        children: [
          SectionCard(
            icon: PhosphorIconsFill.sun,
            title: 'Light',
            showArrow: false,
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          SectionCard(
            icon: PhosphorIconsFill.moon,
            title: 'Dark',
            showArrow: false,
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          SectionCard(
            icon: PhosphorIconsFill.gear,
            title: 'System Default',
            showArrow: false,
          ),
        ],
      ),
    );
  }
}
