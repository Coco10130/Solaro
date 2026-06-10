import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';

import '../repository/profile_repository.dart';

class GetElementalBalanceUseCase extends UseCase<ElementalBalanceEntity, void> {
  final ProfileRepository _profileRepository;

  GetElementalBalanceUseCase(this._profileRepository);

  @override
  Future<Either<Failure, ElementalBalanceEntity>> call({void params}) {
    return _profileRepository.getElementalBalance();
  }
}
