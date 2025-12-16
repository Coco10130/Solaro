import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_gradients.dart';
import 'package:flutter_application/features/home/presentation/widget/birth_chart_info_card.dart';
import 'package:flutter_application/shared/widget/custom_border_radius.dart';

class BirthChartCard extends StatelessWidget {
  const BirthChartCard({super.key});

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
                              'Pisces Rising',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              'Sun in Pisces • Moon in Cancer',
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
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BirthChartInfoCard(title: 'Element', info: 'Water'),
                      BirthChartInfoCard(
                        title: 'Ruling Planet',
                        info: 'Neptune',
                      ),
                      BirthChartInfoCard(title: 'Quality', info: 'Mutable'),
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
