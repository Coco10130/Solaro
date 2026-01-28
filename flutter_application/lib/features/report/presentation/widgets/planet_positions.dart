import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_colors.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/report/domain/planet_position_entity.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class PlanetPositions extends StatelessWidget {
  final List<PlanetPositionEntity> items;

  const PlanetPositions({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(),
        const SizedBox(height: 16),
        _buildPlanetList(),
      ],
    );
  }

  Widget _buildSectionTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Text(
            'Planet Positions',
            style: AppTextStyles.headingSemiBold.copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
          const Spacer(),
          Text(
            'tropical • placidus'.toUpperCase(),
            style: AppTextStyles.captionSemiBold.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetList() {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: List.generate(items.length * 2 - 1, (index) {
          if (index.isEven) {
            final itemIndex = index ~/ 2;
            return _buildPlanetItemCard(items[itemIndex]);
          } else {
            return Divider(height: 24, color: AppColors.borderLight);
          }
        }),
      ),
    );
  }

  Widget _buildPlanetItemCard(PlanetPositionEntity item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getColor(item.planet).shade50,
            ),
            child: Icon(
              _getPlanetIcon(item.planet),
              color: _getColor(item.planet),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(item.planet, style: AppTextStyles.subHeadingSemiBold),
                    const Spacer(),
                    Text(item.sign, style: AppTextStyles.subHeadingRegular),
                  ],
                ),
                Row(
                  children: [
                    Text(item.keyword, style: AppTextStyles.captionRegular),
                    const Spacer(),
                    Text(item.degree, style: AppTextStyles.captionRegular),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getPlanetIcon(String planet) {
    switch (planet) {
      case "Sun":
        return PhosphorIcons.sun(PhosphorIconsStyle.fill);
      case "Moon":
        return PhosphorIcons.moon(PhosphorIconsStyle.fill);
      case "Mercury":
        return PhosphorIcons.genderNeuter(PhosphorIconsStyle.regular);
      case "Venus":
        return PhosphorIcons.heart(PhosphorIconsStyle.fill);
      case "Mars":
        return PhosphorIcons.fire(PhosphorIconsStyle.fill);
      default:
        return PhosphorIcons.question(PhosphorIconsStyle.fill);
    }
  }

  MaterialColor _getColor(String planet) {
    switch (planet) {
      case "Sun":
        return Colors.orange;
      case "Moon":
        return Colors.blue;
      case "Mercury":
        return Colors.brown;
      case "Venus":
        return Colors.pink;
      case "Mars":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
