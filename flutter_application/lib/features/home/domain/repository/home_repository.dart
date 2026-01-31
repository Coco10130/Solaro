import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';

import '../entity/daily_horoscope_response_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, DailyHoroscopeResponseEntity>> getDailyHoroscope();
}