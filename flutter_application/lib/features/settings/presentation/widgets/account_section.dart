import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/ink_well.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AccountSection extends StatelessWidget {
  final VoidCallback? onTap;

  const AccountSection({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(
            title: 'Account',
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          CardBackground(
            child: CustomInkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      PhosphorIcons.minusCircle(),
                      color: AppColors.textPrimary,
                      size: 20,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
