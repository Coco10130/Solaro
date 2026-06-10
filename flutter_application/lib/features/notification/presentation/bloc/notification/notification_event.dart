abstract class NotificationEvent {}

class GetNotificationEvent extends NotificationEvent {}

class GetUnreadCountEvent extends NotificationEvent {}

class MarkNotificationReadEvent extends NotificationEvent {
  final String id;
  MarkNotificationReadEvent(this.id);
}

class MarkAllNotificationsReadEvent extends NotificationEvent {}
