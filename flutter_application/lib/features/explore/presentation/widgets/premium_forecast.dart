import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PremiumForecast extends StatelessWidget {
  const PremiumForecast({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFF200E35),
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(children: [_buildLightRadius(), _buildContents(context)]),
      ),
    );
  }

  Widget _buildLightRadius() {
    return Positioned(
      top: -20,
      right: -20,
      child: Container(
        height: 120,
        width: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
          boxShadow: [
            BoxShadow(
              color: Color(0xFF5E53AC),
              blurRadius: 120,
              spreadRadius: 70,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContents(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildContentsHeader(context),
          const SizedBox(height: 12),
          Text(
            "The 2026 Year Ahead",
            style: AppTextStyles.headingMedium(context).copyWith(
              color: Colors.white,
              fontSize: 40,
              fontStyle: FontStyle.italic,
              height: 0.9,
            ),
          ),
          const SizedBox(height: 80),
          _buildContentsPrice(context),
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white24,
        border: Border.all(color: Colors.white38, width: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            "A complete roadmap of your personal planetary shifts, career opportunities, and the deeper patterns influencing your decisions, timing, and growth.",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.captionMedium(
              context,
            ).copyWith(color: Colors.white),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Text(
                "\$29.99",
                style: AppTextStyles.headingBold(
                  context,
                ).copyWith(color: Colors.white),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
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
            ],
          ),
        ],
      ),
    );
  }
}
