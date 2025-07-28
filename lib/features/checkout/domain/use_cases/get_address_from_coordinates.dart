import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:test_maps/core/errors/failures.dart';
import 'package:test_maps/feature/domain/repo/location_repo.dart';

class GetAddressFromCoordinates {

  final LocationRepo locationRepo;

  GetAddressFromCoordinates(this.locationRepo);

  Future<Either<Failure, String>> call(LatLng point) async {
    return await locationRepo.getAddressFromLatLng(point);
  }
}