import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../config/theme/app_text_styles.dart';
import '../../domain/entity/notification_item_entity.dart';
import '../widgets/notification_header.dart';
import '../widgets/notification_tile.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late final List<NotificationGroupEntity> _groups = [
    NotificationGroupEntity(
      label: 'Today',
      notifications: [
        NotificationItemEntity(
          title: 'Daily horoscope ready',
          body:
              'Your cosmic energy is at a peak today. Venus aligns with Jupiter bringing abundance and clarity.',
          time: '2m ago',
          type: NotificationType.horoscope,
        ),
        NotificationItemEntity(
          title: 'Lucky date alert',
          body:
              'Today is a powerful day for new beginnings. The stars favour bold decisions.',
          time: '1h ago',
          type: NotificationType.luckyDate,
        ),
      ],
    ),
    NotificationGroupEntity(
      label: 'Yesterday',
      notifications: [
        NotificationItemEntity(
          title: 'Your reading is ready',
          body:
              'Your 2026 Year Ahead Report has been generated and is ready to view.',
          time: '3:45 PM',
          type: NotificationType.reading,
          isRead: true,
        ),
        NotificationItemEntity(
          title: 'New moon in Scorpio',
          body:
              'Tonight\'s new moon brings transformation and deep renewal to your chart.',
          time: '9:00 PM',
          type: NotificationType.cosmic,
          isRead: true,
        ),
      ],
    ),
    NotificationGroupEntity(
      label: 'Earlier',
      notifications: [
        NotificationItemEntity(
          title: 'Purchase confirmed',
          body:
              'Your 2026 Year Ahead Report purchase of \$29.99 was successful.',
          time: 'Dec 12',
          type: NotificationType.purchase,
          isRead: true,
        ),
        NotificationItemEntity(
          title: 'Mercury retrograde ends',
          body:
              'Communication and travel return to normal flow. A great time to sign contracts.',
          time: 'Dec 10',
          type: NotificationType.cosmic,
          isRead: true,
        ),
      ],
    ),
  ];

  List<NotificationItemEntity> get _allItems =>
      _groups.expand((g) => g.notifications).toList();
  int get _unreadCount => _allItems.where((n) => !n.isRead).length;

  void _markAllRead() => setState(() {
    for (final item in _allItems) {
      item.isRead = true;
    }
  });

  void _markRead(NotificationItemEntity item) =>
      setState(() => item.isRead = true);

  @override
  Widget build(BuildContext context) {
    final isEmpty = _allItems.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: NotificationHeader(
                count: _unreadCount,
                onMarkAllRead: _markAllRead,
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  if (isEmpty)
                    _buildEmpty(context)
                  else
                    ..._groups
                        .where((g) => g.notifications.isNotEmpty)
                        .expand(
                          (g) => [
                            _buildGroupLabel(context, g.label),
                            _buildGroup(context, g),
                          ],
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildGroupLabel(BuildContext context, String label) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              label.toUpperCase(),
              style: AppTextStyles.captionRegular(context).copyWith(
                color: Theme.of(context).colorScheme.onTertiary,
                letterSpacing: 0.8,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverList _buildGroup(BuildContext context, NotificationGroupEntity group) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, i) => Column(
          children: [
            NotificationTile(
              item: group.notifications[i],
              onTap: () => _markRead(group.notifications[i]),
            ),
            if (i < group.notifications.length - 1)
              Divider(
                height: 0,
                thickness: 0.5,
                indent: 20,
                endIndent: 20,
                color: Theme.of(context).dividerColor,
              ),
          ],
        ),
        childCount: group.notifications.length,
      ),
    );
  }

  SliverFillRemaining _buildEmpty(BuildContext context) {
    return SliverFillRemaining(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              PhosphorIcons.bellSlashFill,
              color: Theme.of(context).colorScheme.onTertiary,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          Text('All caught up', style: AppTextStyles.bodySemiBold(context)),
          const SizedBox(height: 6),
          Text(
            'Your celestial updates will appear here.',
            style: AppTextStyles.captionRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onTertiary),
          ),
        ],
      ),
    );
  }
}
