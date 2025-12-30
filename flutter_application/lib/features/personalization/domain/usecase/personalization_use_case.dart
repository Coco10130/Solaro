import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';

import '../../../../core/usecase/usecase.dart';

class PersonalizationUseCase extends UseCase<void, PersonalizationEntity> {
  final PersonalizationRepository _personalizationRepository;

  PersonalizationUseCase(this._personalizationRepository);

  @override
  Future<Either<Failure, void>> call({
    required PersonalizationEntity params,
  }) async {
    return await _personalizationRepository.createUserProfile(params);
  }
}
