import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/explore/presentation/widgets/light_radius.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PremiumForecast extends StatelessWidget {
  const PremiumForecast({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: isDark ? const Color(0xFF200E35) : const Color(0xFFF3EEFF),
        border: Border.all(
          color: primary.withValues(alpha: isDark ? 0.2 : 0.15),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          LightRadius(top: -30, right: -30, size: 140),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildContentsHeader(context),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  style: AppTextStyles.headingBold(context).copyWith(
                    fontSize: 48,
                    fontStyle: FontStyle.italic,
                    height: 0.9,
                  ),
                  children: [
                    TextSpan(
                      text: 'The ',
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF1A0A3C),
                      ),
                    ),
                    TextSpan(
                      text: '2026\n',
                      style: TextStyle(color: primary),
                    ),
                    TextSpan(
                      text: 'Year Ahead',
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF1A0A3C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildContentsPrice(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContentsHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            "Premium Forecast".toUpperCase(),
            style: AppTextStyles.captionBold(
              context,
            ).copyWith(color: Color(0xFF99B4FC)),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white38),
          ),
          child: Center(
            child: Icon(
              PhosphorIconsRegular.bookmarkSimple,
              size: 20,
              color: Colors.white38,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContentsPrice(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.white30,
        border: Border.all(color: Colors.white24, width: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            "A complete roadmap of your personal planetary shifts, career opportunities, and the deeper patterns influencing your decisions, timing, and growth.",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.captionMedium(context).copyWith(),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Text(
                "\$29.99",
                style: AppTextStyles.headingBold(context).copyWith(),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  context.push('/premium-report');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Theme.of(context).colorScheme.surface
                        : Colors.white70,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    "View Report",
                    style: AppTextStyles.captionBold(context).copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                      height: 0.9,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
