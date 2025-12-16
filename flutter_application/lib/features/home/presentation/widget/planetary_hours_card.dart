import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/features/home/data/planetary_hours_data.dart';
import 'package:flutter_application/shared/widget/custom_border_radius.dart';
import 'package:flutter_application/shared/widget/progress_bar.dart';

class PlanetaryHoursCard extends StatelessWidget {
  final PlanetaryHoursData planetaryHoursData;
  const PlanetaryHoursCard({super.key, required this.planetaryHoursData});

  @override
  Widget build(BuildContext context) {
    return CustomBorderRadius(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    planetaryHoursData.color1,
                    planetaryHoursData.color2,
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  planetaryHoursData.planet.isNotEmpty
                      ? planetaryHoursData.planet[0]
                      : '',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    planetaryHoursData.planet,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    planetaryHoursData.time,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            ProgressBar(
              progress: planetaryHoursData.percent,
              width: 120,
              gradient: _getGradient(),
            ),
            const SizedBox(width: 12),
            Text(
              '${(planetaryHoursData.percent * 100).round()}%',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient _getGradient() {
    return LinearGradient(
      colors: [planetaryHoursData.color1, planetaryHoursData.color2],
      begin: Alignment.topRight,
      end: Alignment.bottomRight,
    );
  }
}
