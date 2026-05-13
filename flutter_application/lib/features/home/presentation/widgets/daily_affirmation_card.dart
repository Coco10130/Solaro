import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_affirmation/daily_affirmation_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';

class DailyAffirmationCard extends StatelessWidget {
  final DailyAffirmationState state;

  const DailyAffirmationCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (state.status) {
      case DailyAffirmationStateStatus.loading:
        return _buildLoadingBody(context);
      case DailyAffirmationStateStatus.failure:
        return _buildErrorBody(context);
      case DailyAffirmationStateStatus.success:
        return _buildSuccessBody(context);
      default:
        return SizedBox.shrink();
    }
  }

  Widget _buildLoadingBody(BuildContext context) {
    final baseColor = Theme.of(context).colorScheme.surface;
    final highlightColor = Theme.of(context).cardColor;
    return SizedBox(
      height: 212,
      child: Column(
        children: [
          Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Container(
              height: 14,
              width: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: Container(
                    height: 24,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: Container(
                    height: 24,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Container(
              height: 32,
              width: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return SizedBox(
      height: 212,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.warningCircle(PhosphorIconsStyle.duotone),
            size: 48,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            "Unable to load your affirmation",
            style: AppTextStyles.bodyMedium(context),
          ),
          const SizedBox(height: 4),
          Text(
            "Take a breath and try again",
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
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: Color(0xFFEAD6C9),
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(height: 16),
        FadeIn(
          delay: const Duration(milliseconds: 300),
          child: Text(
            'DAILY AFFIRMATION',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onTertiary,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Pulse(
          delay: const Duration(milliseconds: 100),
          child: Text(
            "\"${state.affirmation?.affirmation}\"",
            textAlign: TextAlign.center,
            style: AppTextStyles.headingRegular(
              context,
            ).copyWith(fontStyle: FontStyle.italic),
          ),
        ),
        const SizedBox(height: 16),
        Pulse(
          delay: const Duration(milliseconds: 200),
          child: _buildActionBar(context),
        ),
      ],
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(500),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Reflect', style: AppTextStyles.captionSemiBold(context)),
          const SizedBox(width: 12),
          SizedBox(
            height: 16,
            child: VerticalDivider(
              color: Theme.of(context).dividerColor,
              thickness: 1,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            PhosphorIcons.heart(PhosphorIconsStyle.regular),
            color: Theme.of(context).colorScheme.onSecondary,
            size: 16,
          ),
          const SizedBox(width: 12),
          Icon(
            PhosphorIcons.shareNetwork(PhosphorIconsStyle.regular),
            color: Theme.of(context).colorScheme.onSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }
}
