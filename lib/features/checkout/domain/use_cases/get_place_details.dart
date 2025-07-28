import 'package:dartz/dartz.dart';
import 'package:test_maps/core/errors/failures.dart';
import 'package:test_maps/feature/domain/repo/location_repo.dart';

class GetPlaceDetails {
  final LocationRepo locationRepo;

  GetPlaceDetails(this.locationRepo);

  Future<Either<Failure, Map<String, dynamic>>> call(String placeId) async {
    return await locationRepo.getPlaceDetails(placeId);
  }
}
