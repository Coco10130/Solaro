import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/report/data/datasource/remote/report_remote_datasource.dart';
import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class ReportRepositoryImpl implements ReportRepository {
  final ReportRemoteDatasource reportRemoteDatasource;

  ReportRepositoryImpl({required this.reportRemoteDatasource});

  @override
  Future<Either<Failure, PlanetPositionsResponseEntity>> getPlanetPositions() {
    return repoRequest(() => reportRemoteDatasource.getPlanetPositions());
  }
}
