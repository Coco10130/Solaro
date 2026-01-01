import 'package:flutter/material.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';
import 'package:go_router/go_router.dart';

import 'planetary_hours_card.dart';

class PlanetaryHoursList extends StatelessWidget {
  final List<PlanetaryHoursEntity>? hours;
  final int count;
  const PlanetaryHoursList({
    super.key,
    required this.hours,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final items = hours ?? [];
    final visibleHours = items.isNotEmpty ? items.take(count).toList() : [];
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => GestureDetector(
          onTap: () {
            context.pushNamed(
              'planetary-hours-info',
              extra: visibleHours[index].planet,
            );
          },
          child: PlanetaryHoursCard(data: visibleHours[index]),
        ),
        childCount: visibleHours.length,
      ),
    );
  }
}
