import 'package:equatable/equatable.dart';

import '../../../../core/utils/text_util.dart';

enum NotificationType { horoscope, reading, luckyDate, cosmic, purchase }

class NotificationItemEntity extends Equatable {
  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final NotificationType type;
  final bool isRead;

  const NotificationItemEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.type,
    this.isRead = false,
  });

  String get displayTime => createdAt.toIso8601String().timeAgo();

  NotificationItemEntity copyWith({bool? isRead}) {
    return NotificationItemEntity(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      type: type,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [id, title, body, createdAt, type, isRead];
}

class NotificationGroupEntity extends Equatable {
  final String label;
  final List<NotificationItemEntity> notifications;

  const NotificationGroupEntity({
    required this.label,
    required this.notifications,
  });

  @override
  List<Object?> get props => [label, notifications];
}
