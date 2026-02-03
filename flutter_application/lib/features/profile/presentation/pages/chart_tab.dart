import 'package:flutter/material.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';
import 'package:flutter_application/features/profile/domain/entity/natal_chart_entity.dart';
import 'package:flutter_application/features/profile/presentation/widgets/elemental_balance.dart';
import 'package:flutter_application/features/profile/presentation/widgets/house_placement.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChartTab extends StatelessWidget {
  const ChartTab({super.key});

  final List<NatalChartEntity> natalCharts = const [
    NatalChartEntity(
      icon: PhosphorIconsFill.sun,
      planet: "Sun",
      value: "Scorpio",
      color: Colors.amber,
    ),
    NatalChartEntity(
      icon: PhosphorIconsFill.moon,
      planet: "Moon",
      value: "Gemini",
      color: Colors.deepPurple,
    ),
    NatalChartEntity(
      icon: PhosphorIconsFill.sparkle,
      planet: "Rising",
      value: "Libra",
      color: Colors.teal,
    ),
  ];

  final List<HousePlacementEntity> housePlacement = const [
    HousePlacementEntity(
      houseNumber: 1,
      sign: "Libra",
      planets: ["Jupiter"],
      status: "Self",
    ),
    HousePlacementEntity(
      houseNumber: 2,
      sign: "Scorpio",
      planets: ["Sun", "Mars", "Pluto"],
      status: "Values",
    ),
    HousePlacementEntity(
      houseNumber: 3,
      sign: "Sagittarius",
      planets: ["Empty House"],
      status: "Mind",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: _buildSpace()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Row(
              children: [
                for (int i = 0; i < natalCharts.length; i++) ...[
                  _buildChartCard(natalCharts[i]),
                  if (i != natalCharts.length - 1) const SizedBox(width: 16),
                ],
              ],
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: HousePlacement(housePlacement: housePlacement),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: ElementalBalance()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildSpace() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Color(0xFF200E35),
      ),
    );
  }

  Widget _buildChartCard(NatalChartEntity natalCharts) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: natalCharts.color.withValues(alpha: 0.08)),
          color: natalCharts.color.withValues(alpha: 0.03),
        ),
        child: Column(
          children: [
            Icon(natalCharts.icon, color: natalCharts.color.shade700, size: 20),
            const SizedBox(height: 16),
            Text(
              natalCharts.planet.toUpperCase(),
              style: AppTextStyles.captionSemiBold.copyWith(
                color: natalCharts.color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              natalCharts.value,
              style: AppTextStyles.subHeadingSemiBold.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
