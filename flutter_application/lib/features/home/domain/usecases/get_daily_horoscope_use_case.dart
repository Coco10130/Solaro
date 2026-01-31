import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class GetDailyHoroscopeUseCase extends UseCase<DailyHoroscopeResponseEntity, void> {
  final HomeRepository _homeRepository;

  GetDailyHoroscopeUseCase(this._homeRepository);

  @override
  Future<Either<Failure, DailyHoroscopeResponseEntity>> call({void params}) {
    return _homeRepository.getDailyHoroscope();
  }
}