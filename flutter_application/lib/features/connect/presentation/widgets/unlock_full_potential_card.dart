import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UnlockFullPotentialCard extends StatelessWidget {
  const UnlockFullPotentialCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Row(
          children: [
            Icon(PhosphorIcons.user(), color: AppColors.primary, size: 16),
            const SizedBox(width: 12),
            Text(
              'Unlock Full Potential',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Insights become more meaningful when discovered together.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        PrimaryButton(text: 'SHARE RESULT'),
      ],
    );
  }
}
