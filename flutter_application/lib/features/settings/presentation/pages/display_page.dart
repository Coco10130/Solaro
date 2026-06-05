import 'package:flutter/material.dart';
import 'package:flutter_application/features/settings/presentation/widgets/settings_card_background.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/presentation/ui/back_header.dart';
import '../bloc/theme/theme_bloc.dart';
import '../bloc/theme/theme_event.dart';
import '../bloc/theme/theme_state.dart';
import '../widgets/section_card.dart';
import '../widgets/settings_section_title.dart';

class DisplayPage extends StatelessWidget {
  const DisplayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  BackHeader(title: 'Display'),
                  const SizedBox(height: 24),
                  SettingsSectionTitle(title: 'Appearance'),
                  const SizedBox(height: 16),
                  _buildOptions(context, state),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptions(BuildContext context, ThemeState state) {
    return SettingsCardBackground(
      child: Column(
        children: [
          _buildThemeRow(
            context,
            icon: PhosphorIconsFill.sun,
            title: 'Light',
            value: ThemeStateMode.light,
            selected: state.themeStateMode,
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          _buildThemeRow(
            context,
            icon: PhosphorIconsFill.moon,
            title: 'Dark',
            value: ThemeStateMode.dark,
            selected: state.themeStateMode,
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          _buildThemeRow(
            context,
            icon: PhosphorIconsFill.gear,
            title: 'System Default',
            value: ThemeStateMode.system,
            selected: state.themeStateMode,
          ),
        ],
      ),
    );
  }

  Widget _buildThemeRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required ThemeStateMode value,
    required ThemeStateMode selected,
  }) {
    return GestureDetector(
      onTap: () =>
          context.read<ThemeBloc>().add(ThemeChanged(themeStateMode: value)),
      child: Row(
        children: [
          Expanded(
            child: SectionCard(icon: icon, title: title, showArrow: false),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: _buildCheckbox(context, selected == value),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context, bool isChecked) {
    final color = Theme.of(context).colorScheme.primary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 20,
      width: 20,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isChecked ? color : Theme.of(context).dividerColor,
          width: 1.5,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isChecked ? color : Colors.transparent,
        ),
      ),
    );
  }
}
