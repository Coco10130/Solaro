import '../../domain/entity/notification_item_entity.dart';

class NotificationItemModel extends NotificationItemEntity {
  const NotificationItemModel({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    required super.type,
    required super.isRead,
  });

  factory NotificationItemModel.fromJson(Map<String, dynamic> json) {
    return NotificationItemModel(
      id: json['_id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
      type: NotificationType.values.firstWhere(
        (e) => e.name == (json['type'] as String),
        orElse: () => NotificationType.cosmic,
      ),
      isRead: json['is_read'] as bool? ?? false,
    );
  }
}
