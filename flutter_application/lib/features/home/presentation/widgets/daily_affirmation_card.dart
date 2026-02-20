import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/home/presentation/bloc/daily_affirmation/daily_affirmation_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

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
      child: Column(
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
      ),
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
