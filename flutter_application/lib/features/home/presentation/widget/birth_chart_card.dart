import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_info_card.dart';
import 'package:flutter_application/core/ui/custom_border_radius.dart';

class BirthChartCard extends StatelessWidget {
  final NatalSummaryEntity? natalSummaryEntity;
  const BirthChartCard({super.key, this.natalSummaryEntity});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: CustomBorderRadius(
        child: Stack(
          children: [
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
                              natalSummaryEntity?.title ?? 'Your Rising Sign',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              natalSummaryEntity?.subtitle ?? 'Sun • Moon',
                              style: TextStyle(color: AppColors.textSecondary),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      BirthChartInfoCard(
                        title: 'Element',
                        info: natalSummaryEntity?.element ?? "--",
                      ),
                      BirthChartInfoCard(
                        title: 'Ruling Planet',
                        info: natalSummaryEntity?.element ?? '--',
                      ),
                      BirthChartInfoCard(
                        title: 'Quality',
                        info: natalSummaryEntity?.quality ?? '--',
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
