import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entity/notification_item_entity.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<NotificationItemEntity>>> getNotifications();
  Future<Either<Failure, int>> getUnreadCount();
  // Future<Either<Failure, void>> markAsRead(String id);
  Future<Either<Failure, void>> markAllAsRead();
}
