import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/checkout/domain/repo/location_repo.dart';

class GetCurrentLocation {

  final LocationRepo locationRepo;

  GetCurrentLocation(this.locationRepo);

  Future<Either<Failure, LatLng>> call() async {
    try {
      final result = await locationRepo.getCurrentLocation();
      return result.fold(
            (failure) => Left(failure),
            (location) => Right(location),
      );
    } on Exception catch (e, st) {
      return Left(Failure(
        'Unexpected error getting location',
        exception: e,
        stackTrace: st,
      ));
    }
  }
}