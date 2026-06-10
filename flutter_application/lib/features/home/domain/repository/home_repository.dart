import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entity/personal_number_entity.dart';
import 'package:flutter_application/features/home/domain/entity/transit_entity.dart';

import '../entity/daily_affirmation_entity.dart';
import '../entity/daily_horoscope_response_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, DailyHoroscopeResponseEntity>> getDailyHoroscope();
  Future<Either<Failure, DailyAffirmationEntity>> getDailyAffirmation();
  Future<Either<Failure, PersonalNumberEntity>> getPersonalNumber();
  Future<Either<Failure, List<TransitEntity>>> getTransit();
}
