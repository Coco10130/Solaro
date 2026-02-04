import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/utils/color_util.dart';
import 'package:flutter_application/features/forecast/presentation/bloc/main_theme/main_theme_state.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class MainTheme extends StatelessWidget {
  final MainThemeState state;

  const MainTheme({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildMainThemeCard(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FadeInLeft(
        delay: const Duration(milliseconds: 100),
        child: Row(
          children: [
            Icon(
              PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'the main theme'.toUpperCase(),
              style: AppTextStyles.bodyBold.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainThemeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Text(
              state.mainThemeEntity?.title ?? 'Loading ...',
              style: AppTextStyles.headingRegular,
            ),
          ),
          const SizedBox(height: 6),
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Text(
              state.mainThemeEntity?.description ?? 'Loading ...',
              style: AppTextStyles.bodyRegular.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: (state.mainThemeEntity?.tags ?? []).asMap().entries.map((
              entry,
            ) {
              final index = entry.key;
              final tag = entry.value;
              return FadeInUp(
                delay: Duration(milliseconds: 400 + (100 * index)),
                child: _buildStatus(tag),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(500),
        color: StringColorUtil.getColor(status).withValues(alpha: 0.05),
      ),
      child: Text(
        status,
        style: AppTextStyles.captionSemiBold.copyWith(
          color: StringColorUtil.getColor(status),
        ),
      ),
    );
  }
}
