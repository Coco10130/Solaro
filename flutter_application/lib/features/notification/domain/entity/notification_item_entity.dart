enum NotificationType { horoscope, reading, luckyDate, cosmic, purchase }

class NotificationItemEntity {
  final String title;
  final String body;
  final String time;
  final NotificationType type;
  bool isRead;

  NotificationItemEntity({
    required this.title,
    required this.body,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

class NotificationGroupEntity {
  final String label;
  final List<NotificationItemEntity> notifications;

  NotificationGroupEntity({required this.label, required this.notifications});
}
