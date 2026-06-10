import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../repository/notification_repository.dart';

class GetUnreadCountUseCase extends UseCase<int, void> {
  final NotificationRepository _repository;

  GetUnreadCountUseCase(this._repository);

  @override
  Future<Either<Failure, int>> call({void params}) {
    return _repository.getUnreadCount();
  }
}
