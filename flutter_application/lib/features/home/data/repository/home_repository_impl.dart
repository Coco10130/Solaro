import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/domain/entity/daily_affirmation_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';
import 'package:flutter_application/features/home/domain/entity/personal_number_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, DailyHoroscopeResponseEntity>> getDailyHoroscope() {
    return repoRequest(() => homeRemoteDatasource.getDailyHoroscope());
  }

  @override
  Future<Either<Failure, DailyAffirmationEntity>> getDailyAffirmation() {
    return repoRequest(() => homeRemoteDatasource.getDailyAffirmation());
  }

  @override
  Future<Either<Failure, PersonalNumberEntity>> getPersonalNumber() {
    return repoRequest(() => homeRemoteDatasource.getPersonalNumber());
  }
}
