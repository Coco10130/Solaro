import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'planetary_hours_card.dart';

class PlanetaryHoursList extends StatelessWidget {
  final List<PlanetaryHoursEntity> hours;
  final int count;
  const PlanetaryHoursList({
    super.key,
    required this.hours,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final visibleHours = hours.isNotEmpty
        ? hours.take(count).toList()
        : [PlanetaryHoursEntity.fallback()];
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: GestureDetector(
            onTap: () {
              context.pushNamed(
                'planetary-hours-info',
                extra: visibleHours[index].planet,
              );
            },
            child: PlanetaryHoursCard(data: visibleHours[index]),
          ),
        ),
        childCount: visibleHours.length,
      ),
    );
  }
}
