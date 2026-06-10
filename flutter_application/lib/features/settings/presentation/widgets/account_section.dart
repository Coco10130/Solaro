import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../auth/presentation/bloc/auth/auth_bloc.dart';
import 'logout_modal.dart';
import 'section_card.dart';
import 'settings_card_background.dart';
import 'settings_section_title.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionTitle(title: 'Account'),
        const SizedBox(height: 16),
        SettingsCardBackground(
          child: Column(
            children: [
              SectionCard(
                icon: PhosphorIconsFill.deviceMobileCamera,
                title: 'Display',
                onTap: () {
                  context.push('/display');
                },
              ),
              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              SectionCard(
                icon: PhosphorIconsFill.minusCircle,
                title: 'Logout',
                showArrow: false,
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (modalContext) {
                      return BlocProvider.value(
                        value: context.read<AuthBloc>(),
                        child: LogoutModal(),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
