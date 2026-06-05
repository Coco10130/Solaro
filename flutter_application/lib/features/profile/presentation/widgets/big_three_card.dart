import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class BigThreeCard extends StatelessWidget {
  final String planet;
  final String sign;

  const BigThreeCard({super.key, required this.planet, required this.sign});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getPlanetColor(planet).withValues(alpha: 0.08),
        ),
        color: _getPlanetColor(planet).withValues(alpha: 0.03),
      ),
      child: Column(
        children: [
          Icon(
            _getPlanetIcon(planet),
            color: _getPlanetColor(planet).shade700,
            size: 20,
          ),
          const SizedBox(height: 16),
          Text(
            planet.toUpperCase(),
            style: AppTextStyles.captionSemiBold(context).copyWith(
              color: _getPlanetColor(planet),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            sign,
            style: AppTextStyles.subHeadingSemiBold(context).copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  MaterialColor _getPlanetColor(String planet) {
    switch (planet.toLowerCase()) {
      case "sun":
        return Colors.amber;
      case "moon":
        return Colors.blue;
      case "rising":
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getPlanetIcon(String planet) {
    switch (planet.toLowerCase()) {
      case "sun":
        return PhosphorIconsFill.sun;
      case "moon":
        return PhosphorIconsFill.moon;
      case "rising":
        return PhosphorIconsFill.sparkle;
      default:
        return Icons.help_outline;
    }
  }
}
