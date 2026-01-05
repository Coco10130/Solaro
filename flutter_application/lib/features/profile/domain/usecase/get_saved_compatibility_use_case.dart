import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';
import 'package:flutter_application/features/profile/domain/repository/saved_compatibility_repository.dart';

class GetSavedCompatibilityUseCase
    extends UseCase<List<SavedCompatibilityEntity>, void> {
  final SavedCompatibilityRepository _savedCompatibilityRepository;

  GetSavedCompatibilityUseCase(this._savedCompatibilityRepository);

  @override
  Future<Either<Failure, List<SavedCompatibilityEntity>>> call({void params}) {
    return _savedCompatibilityRepository.getSaveCompatibility();
  }
}
