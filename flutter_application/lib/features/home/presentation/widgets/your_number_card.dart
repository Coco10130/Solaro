import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/custom_shimmer.dart';
import '../bloc/personal_number/personal_number_state.dart';

class YourNumberCard extends StatelessWidget {
  final PersonalNumberState state;

  const YourNumberCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: 0,
            bottom: -10,
            child: Center(
              child: Text(
                state.personalNumberEntity?.personalNumber.toString() ?? '0',
                style: AppTextStyles.captionBold(context).copyWith(
                  fontSize: 180,
                  height: 0.9,
                  color: Theme.of(context).disabledColor,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: _buildContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return switch (state.status) {
      PersonalNumberStateStatus.loading => _buildLoadingBody(context),
      PersonalNumberStateStatus.error => _buildErrorBody(context),
      PersonalNumberStateStatus.success => _buildSuccessBody(context),
      _ => SizedBox.shrink(),
    };
  }

  Widget _buildErrorBody(BuildContext context) {
    return SizedBox(
      height: 86,
      child: Center(
        child: Icon(
          PhosphorIcons.warningCircle(PhosphorIconsStyle.duotone),
          size: 48,
          color: Theme.of(context).colorScheme.onSecondary,
        ),
      ),
    );
  }

  Widget _buildLoadingBody(BuildContext context) {
    final baseColor = Theme.of(context).colorScheme.surface;
    final highlightColor = Theme.of(context).cardColor;
    return SizedBox(
      height: 86,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomShimmer(width: 48, height: 12, radius: 24),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomShimmer(width: 120, height: 16, radius: 24),
                    const SizedBox(height: 12),
                    CustomShimmer(width: 120, height: 16, radius: 24),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessBody(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text('Your Number', style: AppTextStyles.bodyMedium(context)),
            const Spacer(),
            Text(
              '#',
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            ElasticIn(
              delay: const Duration(milliseconds: 100),
              child: Text(
                state.personalNumberEntity?.personalNumber.toString() ?? '0',
                style: AppTextStyles.headingBold(
                  context,
                ).copyWith(fontSize: 56, height: 0.9),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.personalNumberEntity?.title ?? 'Loading ...',
                  style: AppTextStyles.bodyMedium(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  state.personalNumberEntity?.summary ?? 'Loading ..  .',
                  style: AppTextStyles.bodyMedium(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
