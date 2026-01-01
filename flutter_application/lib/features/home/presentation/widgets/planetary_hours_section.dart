import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/section_title.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/presentation/widgets/planetary_hours_card.dart';

class PlanetaryHoursSection extends StatelessWidget {
  final List<PlanetaryHoursEntity>? planetaryHoursEntity;

  const PlanetaryHoursSection({super.key, required this.planetaryHoursEntity});

  @override
  Widget build(BuildContext context) {
    final first = (planetaryHoursEntity?.isNotEmpty ?? false)
        ? planetaryHoursEntity!.first
        : null;

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionTitle(
            title: 'Planetary Hours',
            showSeeAll: true,
            onTap: () {
              final tabController = DefaultTabController.of(context);
              tabController.animateTo(1);
            },
          ),
          const SizedBox(height: 16),
          _planetaryHoursPreview(first),
        ],
      ),
    );
  }

  Widget _planetaryHoursPreview(PlanetaryHoursEntity? data) {
    if (data == null) {
      return const SizedBox.shrink();
    }

    return PlanetaryHoursCard(data: data);
  }
}
