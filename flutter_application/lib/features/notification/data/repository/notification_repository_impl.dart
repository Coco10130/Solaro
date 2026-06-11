import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';

import 'package:flutter_application/features/notification/domain/entity/notification_item_entity.dart';

import '../../domain/repository/notification_repository.dart';
import '../datasource/remote/notification_remote_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDatasource notificationRemoteDataSource;

  NotificationRepositoryImpl({required this.notificationRemoteDataSource});

  @override
  Future<Either<Failure, List<NotificationItemEntity>>> getNotifications() {
    return repoRequest(() => notificationRemoteDataSource.getNotifications());
  }

  @override
  Future<Either<Failure, int>> getUnreadCount() {
    return repoRequest(() => notificationRemoteDataSource.getUnreadCount());
  }

  @override
  Future<Either<Failure, void>> markAllAsRead() {
    return repoRequest(() => notificationRemoteDataSource.markAllAsRead());
  }

  @override
  Future<Either<Failure, void>> markAsRead(String id) {
    return repoRequest(() => notificationRemoteDataSource.markAsRead(id));
  }
}
