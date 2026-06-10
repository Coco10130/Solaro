import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/model/daily_affirmation_model.dart';
import 'package:flutter_application/features/home/data/model/daily_horoscope_response_model.dart';
import 'package:flutter_application/features/home/data/model/personal_number_model.dart';
import 'package:flutter_application/features/home/data/model/transit_model.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, DailyHoroscopeResponseModel>> getDailyHoroscope() {
    return repoRequest(() => homeRemoteDatasource.getDailyHoroscope());
  }

  @override
  Future<Either<Failure, DailyAffirmationModel>> getDailyAffirmation() {
    return repoRequest(() => homeRemoteDatasource.getDailyAffirmation());
  }

  @override
  Future<Either<Failure, PersonalNumberModel>> getPersonalNumber() {
    return repoRequest(() => homeRemoteDatasource.getPersonalNumber());
  }

  @override
  Future<Either<Failure, List<TransitModel>>> getTransit() {
    return repoRequest(() => homeRemoteDatasource.getTransit());
  }
}
