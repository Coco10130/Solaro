import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/features/home/domain/entity/cosmic_tips_entity.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CosmicTipsCard extends StatelessWidget {
  final List<CosmicTipsEntity>? cosmicTipsEntity;
  const CosmicTipsCard({super.key, required this.cosmicTipsEntity});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: Padding(
          padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
          child: Column(
            children: [
              _header(),
              const SizedBox(height: 16),
              _content(cosmicTipsEntity ?? []),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        FaIcon(FontAwesomeIcons.bullseye, color: Color(0xFF4EE0B8), size: 16),
        SizedBox(width: 12),
        Text('Cosmic Tips for Today', style: AppTextStyles.bodyLargeMedium),
      ],
    );
  }

  Widget _content(List<CosmicTipsEntity> tips) {
    return Column(
      children: tips.map((e) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: cosmicTipsForTodayData(e.key, e.title, e.tip),
        );
      }).toList(),
    );
  }

  Widget cosmicTipsForTodayData(
    String key,
    String heading,
    String description,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color(key).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon(key), color: color(key)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                heading,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData icon(String key) {
    switch (key) {
      case 'relationships':
        return Icons.favorite_outline;
      case 'work_finance':
        return Icons.apartment_outlined;
      default:
        return Icons.info_outline;
    }
  }

  Color color(String key) {
    switch (key) {
      case 'relationships':
        return Colors.green;
      case 'work_finance':
        return Colors.blue;
      default:
        return AppColors.primary;
    }
  }
}
