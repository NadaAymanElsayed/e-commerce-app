import 'package:dartz/dartz.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/checkout/domain/repos/location_repo.dart';

class GetPlaceDetails {
  final LocationRepo locationRepo;

  GetPlaceDetails(this.locationRepo);

  Future<Either<Failure, Map<String, dynamic>>> call(String placeId) async {
    return await locationRepo.getPlaceDetails(placeId);
  }
}
