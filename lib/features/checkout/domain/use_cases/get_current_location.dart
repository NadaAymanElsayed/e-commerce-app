import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/checkout/domain/repos/location_repo.dart';

class GetCurrentLocation {
  GetCurrentLocation(this.locationRepo);

  final LocationRepo locationRepo;

  Future<Either<Failure, LatLng>> call() async {

    try {
      final result = await locationRepo.getCurrentLocation();
      return result.fold(
            (failure) => Left(failure),
            (location) => Right(location),
      );

    } on LocationServiceDisabledException catch (e, st) {
      return Left(LocationServiceDisabledFailure(
        'Location services are disabled',
        exception: e,
        stackTrace: st,
      ));

    } on PermissionDeniedException catch (e, st) {
      return Left(PermissionDeniedFailure(
        'Location permissions denied',
        exception: e,
        stackTrace: st,
      ));

    } catch (e, st) {
      if (e is Exception) {
        return Left(LocationFailure(
          'Unexpected error getting location',
          exception: e,
          stackTrace: st,
        ));
      }

      return Left(LocationFailure(
        'Unknown error getting location: $e',
        stackTrace: st,
      ));
    }
  }
}