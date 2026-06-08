import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application/features/notification/presentation/widgets/notification_icon.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/notification_item_entity.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItemEntity item;
  final VoidCallback onTap;

  const NotificationTile({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        color: item.isRead
            ? Colors.transparent
            : Theme.of(context).colorScheme.surface.withValues(alpha: 0.6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            NotificationIcon(type: item.type),
            const SizedBox(width: 12),

            // Body
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: AppTextStyles.bodyRegular(context).copyWith(
                      fontWeight: item.isRead
                          ? FontWeight.w400
                          : FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.body,
                    style: AppTextStyles.captionRegular(context).copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // Meta
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.time,
                  style: AppTextStyles.captionRegular(context).copyWith(
                    color: Theme.of(context).colorScheme.onTertiary,
                    fontSize: 11,
                  ),
                ),
                if (!item.isRead) ...[
                  const SizedBox(height: 6),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
