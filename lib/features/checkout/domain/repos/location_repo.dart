import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:markiti_store/core/errors/failures.dart';

abstract class LocationRepo {

  Future<Either<Failure, LatLng>> getCurrentLocation();

  Future<Either<Failure, String>> getAddressFromLatLng(LatLng latLng);

  Future<Either<Failure, List<Placemark>>> getPlaceMarks(double lat, double lng);

  Future<Either<Failure, Map<String, dynamic>>> getPlaceDetails(String placeId);

  Future<Either<Failure, List<Map<String, dynamic>>>> searchPlaces(
      String input,
      String sessionToken,
      );

  Future<Either<Failure, bool>> checkLocationService();

  Future<Either<Failure, LocationPermission>> checkLocationPermission();

  Future<Either<Failure, LocationPermission>> requestLocationPermission();
}