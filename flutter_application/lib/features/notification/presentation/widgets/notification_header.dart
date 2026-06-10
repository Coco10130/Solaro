import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';

class NotificationHeader extends StatelessWidget {
  final int count;
  final VoidCallback onMarkAllRead;

  const NotificationHeader({
    super.key,
    required this.count,
    required this.onMarkAllRead,
  });

  @override
  Widget build(BuildContext context) {
    final isIos = Theme.of(context).platform == TargetPlatform.iOS;
    return GestureDetector(
      onTap: onMarkAllRead,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Icon(
              isIos ? PhosphorIcons.caretLeft : PhosphorIcons.arrowLeft,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Text('Notifications', style: AppTextStyles.headingSemiBold(context)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.12),
            ),
            child: Text(
              count.toString(),
              style: AppTextStyles.captionMedium(context),
            ),
          ),
          const SizedBox(width: 16),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Text(
              'Mark all as read',
              style: AppTextStyles.bodyMedium(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
