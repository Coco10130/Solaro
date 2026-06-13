import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../../../config/di/dependency_injection.dart';
import '../../../domain/entity/notification_item_entity.dart';
import '../../../domain/usecase/get_notification_use_case.dart';
import '../../../domain/usecase/get_unread_count_use_case.dart';
import '../../../domain/usecase/put_mark_all_as_read_use_case.dart';
import '../../../domain/usecase/put_mark_as_read_use_case.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotificationUseCase getNotificationUseCase;
  final GetUnreadCountUseCase getUnreadCountUseCase;
  final PutMarkAllAsReadUseCase putMarkAllAsReadUseCase;
  final PutMarkAsReadUseCase putMarkAsReadUseCase;

  NotificationBloc({
    required this.getNotificationUseCase,
    required this.getUnreadCountUseCase,
    required this.putMarkAllAsReadUseCase,
    required this.putMarkAsReadUseCase,
  }) : super(const NotificationState(status: NotificationStateStatus.initial)) {
    on<GetNotificationEvent>(_getNotificationEvent);
    on<GetUnreadCountEvent>(_getUnreadCountEvent);
    on<MarkNotificationReadEvent>(_onMarkRead);
    on<MarkAllNotificationsReadEvent>(_onMarkAllRead);
  }

  FutureOr<void> _getNotificationEvent(
    GetNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    final existingId = state.notifications
        .expand((g) => g.notifications)
        .map((n) => n.id)
        .toSet();

    emit(state.copyWith(status: NotificationStateStatus.loading));
    try {
      final result = await getNotificationUseCase.call();

      if (result.isLeft()) {
        final failure = result.swap().getOrElse(() => throw Exception());

        emit(
          state.copyWith(
            status: NotificationStateStatus.failure,
            errorMessage: failure.toString(),
          ),
        );
        return;
      }

      final notifications = result.getOrElse(() => []);

      final allNotifications = notifications
          .expand((g) => g.notifications)
          .where((n) => !existingId.contains(n.id))
          .toList();

      final newNotifications = allNotifications
          .where((n) => !n.isRead)
          .toList();

      for (final notification in newNotifications) {
        await _showNotification(
          int.tryParse(notification.id) ?? notification.id.hashCode,
          notification.title,
          notification.body,
        );
      }

      emit(
        state.copyWith(
          status: NotificationStateStatus.success,
          notifications: notifications,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: NotificationStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  FutureOr<void> _getUnreadCountEvent(
    GetUnreadCountEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      final result = await getUnreadCountUseCase();
      result.fold(
        (_) => null,
        (count) => emit(state.copyWith(unreadCount: count)),
      );
    } catch (_) {}
  }

  FutureOr<void> _onMarkRead(
    MarkNotificationReadEvent event,
    Emitter<NotificationState> emit,
  ) async {
    final wasUnread = state.notifications
        .expand((g) => g.notifications)
        .any((item) => item.id == event.id && !item.isRead);
    final updatedGroups = state.notifications.map((group) {
      return NotificationGroupEntity(
        label: group.label,
        notifications: group.notifications.map((item) {
          return item.id == event.id ? item.copyWith(isRead: true) : item;
        }).toList(),
      );
    }).toList();

    emit(
      state.copyWith(
        notifications: updatedGroups,
        unreadCount: wasUnread
            ? (state.unreadCount - 1).clamp(0, double.maxFinite.toInt())
            : state.unreadCount,
      ),
    );

    await putMarkAsReadUseCase.call(params: event.id);
  }

  Future<void> _onMarkAllRead(
    MarkAllNotificationsReadEvent event,
    Emitter<NotificationState> emit,
  ) async {
    final updatedGroups = state.notifications.map((group) {
      return NotificationGroupEntity(
        label: group.label,
        notifications: group.notifications
            .map((item) => item.copyWith(isRead: true))
            .toList(),
      );
    }).toList();

    emit(state.copyWith(notifications: updatedGroups, unreadCount: 0));

    await putMarkAllAsReadUseCase.call();
  }

  Future<void> _showNotification(int id, String title, String body) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'notifications',
        'Notifications',
        channelDescription: 'App notifications',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    final notifications = getIt<FlutterLocalNotificationsPlugin>();

    await notifications.show(
      id: id,
      title: title,
      body: body,
      payload: '',
      notificationDetails: details,
    );
  }
}
