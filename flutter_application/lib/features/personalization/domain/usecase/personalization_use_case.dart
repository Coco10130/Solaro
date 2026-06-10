import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';

class PersonalizationUseCase extends UseCase<void, UserDetailsEntity> {
  final PersonalizationRepository _personalizationRepository;

  PersonalizationUseCase(this._personalizationRepository);

  @override
  Future<Either<Failure, void>> call({required UserDetailsEntity params}) {
    return _personalizationRepository.createUserDetails(params);
  }
}
