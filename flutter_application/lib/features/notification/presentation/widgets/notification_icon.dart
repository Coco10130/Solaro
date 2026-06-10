import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_colors.dart';
import '../../domain/entity/notification_item_entity.dart';

class _IconConfig {
  final IconData icon;
  final Color color;
  final Color background;
  const _IconConfig({
    required this.icon,
    required this.color,
    required this.background,
  });
}

class NotificationIcon extends StatelessWidget {
  final NotificationType type;

  const NotificationIcon({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final config = _iconConfig(context);
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: config.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(config.icon, color: config.color, size: 20),
    );
  }

  _IconConfig _iconConfig(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (type) {
      NotificationType.horoscope => _IconConfig(
        icon: PhosphorIcons.starFill,
        color: const Color(0xFF7C6CFF),
        background: const Color(0xFF7C6CFF).withValues(alpha: 0.12),
      ),
      NotificationType.reading => _IconConfig(
        icon: PhosphorIcons.bookOpenTextFill,
        color: Theme.of(context).colorScheme.tertiary,
        background: Theme.of(
          context,
        ).colorScheme.tertiary.withValues(alpha: 0.12),
      ),
      NotificationType.luckyDate => _IconConfig(
        icon: PhosphorIcons.calendarCheckFill,
        color: const Color(0xFFF59E0B),
        background: const Color(0xFFF59E0B).withValues(alpha: 0.12),
      ),
      NotificationType.cosmic => _IconConfig(
        icon: PhosphorIcons.moonFill,
        color: Theme.of(context).colorScheme.onSecondary,
        background: isDark
            ? AppColors.darkSurface
            : AppColors.secondaryBackground,
      ),
      NotificationType.purchase => _IconConfig(
        icon: PhosphorIcons.receiptFill,
        color: Theme.of(context).colorScheme.tertiary,
        background: Theme.of(
          context,
        ).colorScheme.tertiary.withValues(alpha: 0.12),
      ),
    };
  }
}
