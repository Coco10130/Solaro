import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/primary_button.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Buttons extends StatelessWidget {
  final VoidCallback? onTap;

  const Buttons({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: _buildSaveButton()),
            const SizedBox(width: 16),
            Expanded(
              child: PrimaryButton(
                text: 'NEW MATCH',
                onPressed: () {
                  context.go('/connect');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return GestureDetector(
      onTap: onTap,
      child: CardBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIcons.bookmark(),
                  color: AppColors.textPrimary,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text('SAVE', style: AppTextStyles.labelSemiBold),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
