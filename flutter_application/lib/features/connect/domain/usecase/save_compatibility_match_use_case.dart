import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/connect/domain/repository/compatibility_repository.dart';

class SaveCompatibilityMatchUseCase extends UseCase<void, String> {
  final CompatibilityRepository _compatibilityRepository;

  SaveCompatibilityMatchUseCase(this._compatibilityRepository);

  @override
  Future<Either<Failure, void>> call({required String params}) {
    return _compatibilityRepository.saveCompatibilityMatch(params);
  }
}