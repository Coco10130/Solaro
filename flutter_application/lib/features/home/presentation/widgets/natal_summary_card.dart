import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';
import 'package:flutter_application/gen/assets.gen.dart';

class NatalSummaryCard extends StatelessWidget {
  final NatalSummaryEntity? natalSummaryEntity;
  const NatalSummaryCard({super.key, required this.natalSummaryEntity});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: CardBackground(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned(
                bottom: -100,
                right: -180,
                child: Image(
                  image: Assets.images.birthChart.provider(),
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            shape: BoxShape.circle,
                          ),
                          child: _getSignIcon(natalSummaryEntity?.sign),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                natalSummaryEntity?.title ?? 'Your Rising Sign',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                natalSummaryEntity?.subtitle ?? 'Sun • Moon',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Image(image: Assets.images.moon.provider()),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        card('Element', natalSummaryEntity?.element ?? '--'),
                        card(
                          'Ruling Planet',
                          natalSummaryEntity?.rulingPlanet ?? '--',
                        ),
                        card('Quality', natalSummaryEntity?.quality ?? '--'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget card(final String title, String info) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          info,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _getSignIcon(String? sign) {
    switch (sign) {
      case 'Cancer':
        return Image(
          image: Assets.icons.cancer.provider(),
          color: Colors.white,
        );
      case 'Leo':
        return Image(image: Assets.icons.leo.provider(), color: Colors.white);

      default:
        return const Icon(Icons.help_outline, size: 24, color: Colors.white);
    }
  }
}
