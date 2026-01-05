import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';
import 'package:flutter_application/features/connect/domain/repository/compatibility_repository.dart';

class CheckCompatibilityUseCase
    extends
        UseCase<CheckCompatibilityResponseEntity, CheckCompatibilityEntity> {
  final CompatibilityRepository _compatibilityRepository;

  CheckCompatibilityUseCase(this._compatibilityRepository);

  @override
  Future<Either<Failure, CheckCompatibilityResponseEntity>> call({
    required CheckCompatibilityEntity params,
  }) {
    return _compatibilityRepository.checkCompatibility(params);
  }
}
