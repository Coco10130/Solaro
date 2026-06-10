import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../repository/notification_repository.dart';

class PutMarkAllAsReadUseCase extends UseCase<void, void> {
  final NotificationRepository _repository;

  PutMarkAllAsReadUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call({void params}) {
    return _repository.markAllAsRead();
  }
}
