import 'package:equatable/equatable.dart';

import '../../../domain/entity/notification_item_entity.dart';

enum NotificationStateStatus { initial, loading, success, failure }

class NotificationState extends Equatable {
  final NotificationStateStatus status;
  final String? errorMessage;
  final List<NotificationGroupEntity> notifications;
  final int unreadCount;

  const NotificationState({
    required this.status,
    this.errorMessage,
    this.notifications = const [],
    this.unreadCount = 0,
  });

  bool get isEmpty => notifications.isEmpty;

  NotificationState copyWith({
    NotificationStateStatus? status,
    String? errorMessage,
    List<NotificationGroupEntity>? notifications,
    int? unreadCount,
  }) {
    return NotificationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, notifications, unreadCount];
}
