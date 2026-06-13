import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/coming_soon_modal.dart';
import 'package:flutter_application/core/presentation/ui/error_component.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/presentation/ui/loading/custom_shimmer.dart';
import '../bloc/daily_affirmation/daily_affirmation_state.dart';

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
    return switch (state.status) {
      DailyAffirmationStateStatus.loading => _buildLoadingBody(context),
      DailyAffirmationStateStatus.failure => ErrorComponent(
        heading: "Unable to load your affirmation",
        subheading: "Take a breath and try again",
        border: false,
      ),
      DailyAffirmationStateStatus.success => _buildSuccessBody(context),
      _ => SizedBox.shrink(),
    };
  }

  Widget _buildLoadingBody(BuildContext context) {
    return SizedBox(
      height: 212,
      child: Column(
        children: [
          CustomShimmer(width: 42, height: 42, radius: 500),
          const SizedBox(height: 16),
          CustomShimmer(width: 120, height: 14, radius: 24),
          const SizedBox(height: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomShimmer(width: double.infinity, height: 24, radius: 24),
                const SizedBox(height: 8),
                CustomShimmer(width: double.infinity, height: 24, radius: 24),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CustomShimmer(width: 100, height: 32, radius: 24),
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
            child: Icon(
              PhosphorIcons.sparkleFill,
              color: Color(0xFFFFA726),
              size: 20,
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
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          barrierColor: Colors.black.withValues(alpha: 0.5),
          builder: (context) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: const ComingSoonModal(),
            );
          },
        );
      },
      child: Container(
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
              PhosphorIcons.heart,
              color: Theme.of(context).colorScheme.onSecondary,
              size: 16,
            ),
            const SizedBox(width: 12),
            Icon(
              PhosphorIcons.shareNetwork,
              color: Theme.of(context).colorScheme.onSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
