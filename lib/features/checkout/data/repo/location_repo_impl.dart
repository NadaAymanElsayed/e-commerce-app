import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:markiti_store/core/errors/failures.dart';
import 'package:markiti_store/features/checkout/data/data_sources/location_remote_datasource.dart';
import 'package:markiti_store/features/checkout/data/data_sources/places_remote_datasource.dart';
import 'package:markiti_store/features/checkout/domain/repo/location_repo.dart';


class LocationRepoImpl implements LocationRepo {
  final LocationRemoteDataSource locationDataSource;
  final PlacesRemoteDataSource placesDataSource;

  LocationRepoImpl({
    required this.locationDataSource,
    required this.placesDataSource,
  });

  @override
  Future<Either<Failure, LatLng>> getCurrentLocation() async {
    try {
      final position = await locationDataSource.getCurrentPosition();
      return Right(LatLng(position.latitude, position.longitude));
    } on LocationServiceDisabledException catch (e, st) {
      return Left(Failure('Location services are disabled', exception: e, stackTrace: st));
    } on PermissionDeniedException catch (e, st) {
      return Left(Failure('Location permissions denied', exception: e, stackTrace: st));
    } on Exception catch (e, st) {
      return Left(Failure('Failed to get current location', exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, String>> getAddressFromLatLng(LatLng latLng) async {
    try {
      final placeMarks = await locationDataSource.getPlaceMarks(
        latLng.latitude,
        latLng.longitude,
      );
      if (placeMarks.isEmpty) {
        return Left(Failure('No address found for these coordinates'));
      }
      final place = placeMarks.first;
      final address = "${place.street}, ${place.subLocality}, ${place.locality}, "
          "${place.administrativeArea}, ${place.country}"
          .replaceAll("null, ", "");
      return Right(address);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to get address from coordinates',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, List<Placemark>>> getPlaceMarks(double lat, double lng) async {
    try {
      final placeMarks = await locationDataSource.getPlaceMarks(lat, lng);
      return Right(placeMarks);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to get place marks',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getPlaceDetails(String placeId) async {
    try {
      final details = await placesDataSource.getPlaceDetails(placeId);
      return Right(details);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to get place details',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> searchPlaces(
      String input, String sessionToken) async {
    try {
      final results = await placesDataSource.autocomplete(input, sessionToken);
      return Right(results);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to search places',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, bool>> checkLocationService() async {
    try {
      final isEnabled = await locationDataSource.isLocationServiceEnabled();
      return Right(isEnabled);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to check location service',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, LocationPermission>> checkLocationPermission() async {
    try {
      final permission = await locationDataSource.checkPermission();
      return Right(permission);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to check location permission',
          exception: e, stackTrace: st));
    }
  }

  @override
  Future<Either<Failure, LocationPermission>> requestLocationPermission() async {
    try {
      final permission = await locationDataSource.requestPermission();
      return Right(permission);
    } on Exception catch (e, st) {
      return Left(Failure('Failed to request location permission',
          exception: e, stackTrace: st));
    }
  }
}