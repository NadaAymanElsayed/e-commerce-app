import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:markiti_store/core/errors/failures.dart';

abstract class LocationRepo {
  /// Gets current device location coordinates
  Future<Either<Failure, LatLng>> getCurrentLocation();

  /// Converts coordinates to human-readable address
  Future<Either<Failure, String>> getAddressFromLatLng(LatLng latLng);

  /// Gets place details (street, city, etc.) from coordinates
  Future<Either<Failure, List<Placemark>>> getPlaceMarks(double lat, double lng);

  /// Gets detailed information about a specific place using its ID
  Future<Either<Failure, Map<String, dynamic>>> getPlaceDetails(String placeId);

  /// Searches for places matching the input query
  Future<Either<Failure, List<Map<String, dynamic>>>> searchPlaces(
      String input,
      String sessionToken,
      );

  /// Checks if location services are enabled
  Future<Either<Failure, bool>> checkLocationService();

  /// Checks current location permission status
  Future<Either<Failure, LocationPermission>> checkLocationPermission();

  /// Requests location permission from user
  Future<Either<Failure, LocationPermission>> requestLocationPermission();
}