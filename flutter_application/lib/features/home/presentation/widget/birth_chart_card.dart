import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/core/ui/custom_border_radius.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_info_card.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';

class BirthChartCard extends StatelessWidget {
  final NatalSummaryEntity? natalSummary;

  const BirthChartCard({super.key, this.natalSummary});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: CustomBorderRadius(
        child: Stack(
          children: [
            // Background image
            Positioned(
              bottom: -120,
              right: -180,
              child: Image.asset(
                'assets/images/birth_chart.png',
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Header row
                  Row(
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          gradient: AppGradients.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),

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

                      Container(
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          gradient: AppGradients.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Info cards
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
}
