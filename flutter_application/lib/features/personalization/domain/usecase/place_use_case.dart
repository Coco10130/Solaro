import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/place_repository.dart';

class PlaceUseCase extends UseCase<List<PlaceEntity>, String> {
  final PlaceRepository _placeRepository;

  PlaceUseCase(this._placeRepository);

  @override
  Future<Either<Failure, List<PlaceEntity>>> call({required params}) {
    return _placeRepository.searchPlaces(query: params);
  }
}
