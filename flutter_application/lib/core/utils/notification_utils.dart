import 'package:flutter/material.dart';

import '../../features/notification/domain/entity/notification_item_entity.dart';

extension NotificationGroupings on List<NotificationItemEntity> {
  List<NotificationGroupEntity> groupByDate() {
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final yesterday = today.subtract(const Duration(days: 1));

    final buckets = <String, List<NotificationItemEntity>>{};

    for (final item in this) {
      final date = DateUtils.dateOnly(item.createdAt);

      final label = switch (date) {
        _ when date == today => 'Today',
        _ when date == yesterday => 'Yesterday',
        _ => 'Earlier',
      };

      buckets.putIfAbsent(label, () => []).add(item);
    }

    return ['Today', 'Yesterday', 'Earlier']
        .where(buckets.containsKey)
        .map(
          (label) => NotificationGroupEntity(
            label: label,
            notifications: buckets[label]!,
          ),
        )
        .toList();
  }
}
