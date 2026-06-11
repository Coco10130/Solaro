import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../repository/notification_repository.dart';

class PutMarkAsReadUseCase extends UseCase<void, String> {
  final NotificationRepository _repository;

  PutMarkAsReadUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call({required String params}) {
    return _repository.markAsRead(params);
  }
}
