import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/notification_utils.dart';
import '../entity/notification_item_entity.dart';
import '../repository/notification_repository.dart';

class GetNotificationUseCase
    extends UseCase<List<NotificationGroupEntity>, void> {
  final NotificationRepository _repository;

  GetNotificationUseCase(this._repository);

  @override
  Future<Either<Failure, List<NotificationGroupEntity>>> call({
    void params,
  }) async {
    final result = await _repository.getNotifications();
    return result.map((items) => items.groupByDate());
  }
}
