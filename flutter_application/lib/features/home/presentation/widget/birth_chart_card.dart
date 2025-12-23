import 'package:flutter/material.dart';
import 'package:flutter_application/core/ui/card_background.dart';
import 'package:flutter_application/gen/assets.gen.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_gradients.dart';
import '../../domain/entities/natal_summary_entity.dart';
import 'birth_chart_info_card.dart';

class BirthChartCard extends StatelessWidget {
  final NatalSummaryEntity? natalSummary;

  const BirthChartCard({super.key, this.natalSummary});

  @override
  Widget build(BuildContext context) {
    return CardBackground(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              bottom: -120,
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
                          gradient: AppGradients.primary,
                          shape: BoxShape.circle,
                        ),
                        child: _getSignIcon(natalSummary?.sign),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              natalSummary?.title ?? 'Your Rising Sign',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              natalSummary?.subtitle ?? 'Sun • Moon',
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
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: Image(image: Assets.images.moon.provider()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      BirthChartInfoCard(
                        title: 'Element',
                        info: natalSummary?.element ?? '--',
                      ),
                      BirthChartInfoCard(
                        title: 'Ruling Planet',
                        info: natalSummary?.rulingPlanet ?? '--',
                      ),
                      BirthChartInfoCard(
                        title: 'Quality',
                        info: natalSummary?.quality ?? '--',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getSignIcon(String? sign) {
    switch (sign) {
      case 'Cancer':
        return Image(
          image: Assets.icons.cancer.provider(),
          color: Colors.white,
        );

      default:
        return const Icon(Icons.help_outline, size: 24);
    }
  }
}
