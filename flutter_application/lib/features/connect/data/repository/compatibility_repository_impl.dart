import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/connect/data/datasource/remote/check_compatibility_remote_data_resource.dart';
import 'package:flutter_application/features/connect/data/model/check_compatibility_model.dart';
import 'package:flutter_application/features/connect/data/model/check_compatibility_response_model.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/repository/compatibility_repository.dart';

class CompatibilityRepositoryImpl implements CompatibilityRepository {
  final CheckCompatibilityRemoteDataResource
  checkCompatibilityRemoteDataResource;

  CompatibilityRepositoryImpl({
    required this.checkCompatibilityRemoteDataResource,
  });

  @override
  Future<Either<Failure, CheckCompatibilityResponseModel>> checkCompatibility(
    CheckCompatibilityEntity request,
  ) {
    final model = CheckCompatibilityModel.fromEntity(request);
    return repoRequest(
      () => checkCompatibilityRemoteDataResource.checkCompatibility(model),
    );
  }

  @override
  Future<Either<Failure, void>> saveCompatibilityMatch(String cachedResultId) {
    return repoRequest(
      () => checkCompatibilityRemoteDataResource.saveCompatibilityMatch(
        cachedResultId,
      ),
    );
  }
}
