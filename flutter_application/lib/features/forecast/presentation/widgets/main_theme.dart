import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../../../../core/utils/color_util.dart';
import '../bloc/main_theme/main_theme_state.dart';
import 'section_title.dart';

class MainTheme extends StatelessWidget {
  final MainThemeState state;

  const MainTheme({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: "the main theme",
          icon: PhosphorIcons.sparkle(PhosphorIconsStyle.fill),
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        _buildMainThemeCard(context),
      ],
    );
  }

  Widget _buildMainThemeCardBody(BuildContext context) {
    return switch (state.status) {
      MainThemeStateStatus.loading => _buildLoadingBody(context),
      MainThemeStateStatus.error => _buildErrorBody(context),
      MainThemeStateStatus.success => _buildSuccessBody(context),
      _ => SizedBox.shrink(),
    };
  }

  Widget _buildLoadingBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomShimmer(width: 80, height: 80, radius: 24),
        const SizedBox(height: 12),
        CustomShimmer(width: double.infinity, height: 14, radius: 24),
        const SizedBox(height: 6),
        CustomShimmer(width: double.infinity, height: 14, radius: 24),
        const SizedBox(height: 6),
        CustomShimmer(width: double.infinity, height: 14, radius: 24),
        const SizedBox(height: 6),
        CustomShimmer(width: double.infinity, height: 14, radius: 24),
        const SizedBox(height: 6),
        CustomShimmer(width: double.infinity, height: 14, radius: 24),
        const SizedBox(height: 12),
        Row(
          children: [
            CustomShimmer(width: 64, height: 18, radius: 24),
            const SizedBox(width: 16),
            CustomShimmer(width: 64, height: 18, radius: 24),
            const SizedBox(width: 16),
            CustomShimmer(width: 64, height: 18, radius: 24),
          ],
        ),
      ],
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.cloudWarning(PhosphorIconsStyle.duotone),
            size: 48,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            "Unable to load theme",
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: 4),
          Text(
            "Try again later",
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInUp(
          delay: const Duration(milliseconds: 200),
          child: Text(
            state.mainThemeEntity?.title ?? 'Loading ...',
            style: AppTextStyles.headingRegular(context),
          ),
        ),
        const SizedBox(height: 6),
        FadeInUp(
          delay: const Duration(milliseconds: 300),
          child: Text(
            state.mainThemeEntity?.description ?? 'Loading ...',
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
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
              child: _buildStatus(context, tag),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMainThemeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _buildMainThemeCardBody(context),
    );
  }

  Widget _buildStatus(BuildContext context, String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(500),
        color: StringColorUtil.getColor(status).withValues(alpha: 0.05),
      ),
      child: Text(
        status,
        style: AppTextStyles.captionSemiBold(
          context,
        ).copyWith(color: StringColorUtil.getColor(status)),
      ),
    );
  }
}
