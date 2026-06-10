import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/profile/domain/entity/natal_chart_response_entity.dart';

import '../repository/profile_repository.dart';

class GetNatalChartResponseUseCase
    extends UseCase<NatalChartResponseEntity, void> {
  final ProfileRepository _profileRepository;

  GetNatalChartResponseUseCase(this._profileRepository);
  @override
  Future<Either<Failure, NatalChartResponseEntity>> call({void params}) {
    return _profileRepository.getNatalChart();
  }
}
