import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';

import '../repository/profile_repository.dart';

class GetHousePlacementUseCase
    extends UseCase<List<HousePlacementEntity>, void> {
  final ProfileRepository _profileRepository;

  GetHousePlacementUseCase(this._profileRepository);

  @override
  Future<Either<Failure, List<HousePlacementEntity>>> call({void params}) {
    return _profileRepository.getHousePlacement();
  }
}
