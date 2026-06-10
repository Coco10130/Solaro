import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/entity/notification_item_entity.dart';
import '../../../domain/usecase/get_notification_use_case.dart';
import '../../../domain/usecase/get_unread_count_use_case.dart';
import '../../../domain/usecase/put_mark_all_as_read_use_case.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotificationUseCase getNotificationUseCase;
  final GetUnreadCountUseCase getUnreadCountUseCase;
  final PutMarkAllAsReadUseCase putMarkAllAsReadUseCase;

  NotificationBloc({
    required this.getNotificationUseCase,
    required this.getUnreadCountUseCase,
    required this.putMarkAllAsReadUseCase,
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
    emit(state.copyWith(status: NotificationStateStatus.loading));
    try {
      final result = await getNotificationUseCase();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: NotificationStateStatus.failure,
            errorMessage: failure.toString(),
          ),
        ),
        (notifications) => emit(
          state.copyWith(
            status: NotificationStateStatus.success,
            notifications: notifications,
          ),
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
    emit(state.copyWith(status: NotificationStateStatus.loading));
    try {
      final result = await getUnreadCountUseCase();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: NotificationStateStatus.failure,
            errorMessage: failure.toString(),
          ),
        ),
        (count) => emit(
          state.copyWith(
            status: NotificationStateStatus.success,
            unreadCount: count,
          ),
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

  void _onMarkRead(
    MarkNotificationReadEvent event,
    Emitter<NotificationState> emit,
  ) {
    final updatedGroups = state.notifications.map((group) {
      return NotificationGroupEntity(
        label: group.label,
        notifications: group.notifications.map((item) {
          return item.id == event.id ? item.copyWith(isRead: true) : item;
        }).toList(),
      );
    }).toList();

    emit(state.copyWith(notifications: updatedGroups));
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
}
