import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/config/theme/app_text_styles.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/presentation/ui/loading/custom_loading_indicator.dart';
import '../../domain/entity/notification_item_entity.dart';
import '../bloc/notification/notification_bloc.dart';
import '../bloc/notification/notification_event.dart';
import '../bloc/notification/notification_state.dart';
import '../widgets/notification_header.dart';
import '../widgets/notification_tile.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationBloc>()
        ..add(GetNotificationEvent())
        ..add(GetUnreadCountEvent()),
      child: _view(context),
    );
  }

  Widget _view(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            BlocBuilder<NotificationBloc, NotificationState>(
              buildWhen: (prev, curr) => prev.unreadCount != curr.unreadCount,
              builder: (context, state) => Container(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Theme.of(context).dividerColor),
                  ),
                ),
                child: NotificationHeader(
                  count: state.unreadCount,
                  onMarkAllRead: () => context.read<NotificationBloc>().add(
                    MarkAllNotificationsReadEvent(),
                  ),
                ),
              ),
            ),

            // Body
            Expanded(
              child: BlocBuilder<NotificationBloc, NotificationState>(
                builder: (context, state) {
                  return switch (state.status) {
                    NotificationStateStatus.loading => const Center(
                      child: CustomLoadingIndicator(),
                    ),
                    NotificationStateStatus.failure => _buildError(
                      context,
                      state.errorMessage,
                    ),
                    NotificationStateStatus.success when state.isEmpty =>
                      _buildEmpty(context),
                    NotificationStateStatus.success => RefreshIndicator(
                      onRefresh: () => Future.sync(() {
                        context.read<NotificationBloc>().add(
                          GetNotificationEvent(),
                        );
                        context.read<NotificationBloc>().add(
                          GetUnreadCountEvent(),
                        );
                      }),
                      child: CustomScrollView(
                        slivers: state.notifications
                            .where((g) => g.notifications.isNotEmpty)
                            .expand(
                              (g) => [
                                _buildGroupLabel(context, g.label),
                                _buildGroup(context, g),
                              ],
                            )
                            .toList(),
                      ),
                    ),
                    _ => const SizedBox.shrink(),
                  };
                },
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
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(
          label.toUpperCase(),
          style: AppTextStyles.captionRegular(context).copyWith(
            color: Theme.of(context).colorScheme.onTertiary,
            letterSpacing: 0.8,
            fontSize: 11,
          ),
        ),
      ),
    );
  }

  SliverList _buildGroup(BuildContext context, NotificationGroupEntity group) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, i) {
        final item = group.notifications[i];
        return Column(
          children: [
            NotificationTile(
              item: item,
              onTap: () => context.read<NotificationBloc>().add(
                MarkNotificationReadEvent(item.id),
              ),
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
        );
      }, childCount: group.notifications.length),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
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

  Widget _buildError(BuildContext context, String? message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.warningFill,
            color: Theme.of(context).colorScheme.error,
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            message ?? 'Something went wrong.',
            style: AppTextStyles.bodyRegular(
              context,
            ).copyWith(color: Theme.of(context).colorScheme.onSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () =>
                context.read<NotificationBloc>().add(GetNotificationEvent()),
            child: Text(
              'Try again',
              style: AppTextStyles.bodySemiBold(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}
