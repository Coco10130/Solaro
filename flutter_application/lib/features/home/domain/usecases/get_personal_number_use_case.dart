import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/personal_number_entity.dart';

import '../repository/home_repository.dart';

class GetPersonalNumberUseCase extends UseCase<PersonalNumberEntity, void> {
  final HomeRepository _homeRepository;

  GetPersonalNumberUseCase(this._homeRepository);

  @override
  Future<Either<Failure, PersonalNumberEntity>> call({void params}) {
    return _homeRepository.getPersonalNumber();
  }
}
