import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/core/presentation/ui/card_background.dart';
import 'package:flutter_application/core/presentation/ui/progress_bar.dart';
import 'package:flutter_application/core/utils/color_utils.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';

class PlanetaryHoursCard extends StatelessWidget {
  final PlanetaryHoursEntity data;

  const PlanetaryHoursCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CardBackground(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _planetIcon(),
              const SizedBox(width: 16),
              _planetInfo(),
              ProgressBar(
                progress: data.percentage,
                width: 120,
                gradient: ColorUtil.gradient(data.color1, data.color2),
              ),
              const SizedBox(width: 16),
              _percentageText(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _planetIcon() {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: ColorUtil.gradient(data.color1, data.color2),
      ),
      child: Center(
        child: Text(
          data.planet.isNotEmpty ? data.planet[0] : '',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _planetInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.planet,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          Text(
            TimeUtils.formatTimeRange(data.time),
            style: TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _percentageText() {
    return Text(
      '${(data.percentage * 100).round()}%',
      style: TextStyle(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
