import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/profile/data/datasource/remote/profile_remote_datasource.dart';
import 'package:flutter_application/features/profile/data/model/elemental_balance_model.dart';
import 'package:flutter_application/features/profile/data/model/house_placement_model.dart';
import 'package:flutter_application/features/profile/data/model/natal_chart_response_model.dart';

import '../../domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource profileRemoteDatasource;

  ProfileRepositoryImpl({required this.profileRemoteDatasource});

  @override
  Future<Either<Failure, ElementalBalanceModel>> getElementalBalance() {
    return repoRequest(() => profileRemoteDatasource.getElementalBalance());
  }

  @override
  Future<Either<Failure, List<HousePlacementModel>>> getHousePlacement() {
    return repoRequest(() => profileRemoteDatasource.getHousePlacement());
  }

  @override
  Future<Either<Failure, NatalChartResponseModel>> getNatalChart() {
    return repoRequest(() => profileRemoteDatasource.getNatalChartResponse());
  }
}
