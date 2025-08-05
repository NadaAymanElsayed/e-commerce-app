// import 'package:dartz/dartz.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:markiti_store/core/errors/failures.dart';
// import 'package:markiti_store/core/utils/geocoding_utils.dart';
// import 'package:markiti_store/core/utils/location_utils.dart';
// import 'package:markiti_store/features/checkout/data/data_sources/location_remote_datasource.dart';
// import 'package:markiti_store/features/checkout/data/data_sources/places_remote_datasource.dart';
// import 'package:markiti_store/features/checkout/domain/repos/location_repo.dart';
//
// class LocationRepoImpl implements LocationRepo {
//   LocationRepoImpl({
//     required this.locationDataSource,
//     required this.placesDataSource,
//   });
//
//   final LocationRemoteDataSource locationDataSource;
//   final PlacesRemoteDataSource placesDataSource;
//
//   @override
//   Future<Either<Failure, LatLng>> getCurrentLocation() async {
//     try {
//       final position = await locationDataSource.getCurrentPosition();
//       return Right(LatLng(position.latitude, position.longitude));
//     } on LocationServiceDisabledException catch (e, st) {
//       return Left(LocationServiceDisabledFailure(
//         'Location services are disabled',
//         exception: e,
//         stackTrace: st,
//       ));
//     } on PermissionDeniedException catch (e, st) {
//       return Left(PermissionDeniedFailure(
//         'Location permissions denied',
//         exception: e,
//         stackTrace: st,
//       ));
//     } on Exception catch (e, st) {
//       return Left(LocationFailure(
//         'Failed to get current location',
//         exception: e,
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, String>> getAddressFromLatLng(LatLng latLng) async {
//
//     try {
//       final placeMarks = await locationDataSource.getPlaceMarks(
//         latLng.latitude,
//         latLng.longitude,
//       );
//
//       if (placeMarks.isEmpty) {
//         return Left(NoAddressFoundFailure('No address found for these coordinates'));
//       }
//
//       final address = GeocodingUtils.formatAddress(placeMarks.first);
//
//       return Right(address);
//
//     } on NoResultFoundException catch (e, st) {
//       return Left(NoAddressFoundFailure(
//         'No address found for these coordinates',
//         exception: e,
//         stackTrace: st,
//       ));
//
//     } catch (e, st) {
//       return Left(GeocodingFailure(
//         'Failed to get address from coordinates',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, List<Placemark>>> getPlaceMarks(double lat, double lng) async {
//     try {
//       final placeMarks = await locationDataSource.getPlaceMarks(lat, lng);
//       if (placeMarks.isEmpty) {
//         return Left(NoAddressFoundFailure('No place marks found for these coordinates'));
//       }
//       return Right(placeMarks);
//
//     } catch (e, st) {
//       return Left(GeocodingFailure(
//         'Failed to get place marks',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, Map<String, dynamic>>> getPlaceDetails(String placeId) async {
//     try {
//       final details = await placesDataSource.getPlaceDetails(placeId);
//       return Right(details);
//
//     } catch (e, st) {
//       return Left(PlacesFailure(
//         'Failed to get place details',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, List<Map<String, dynamic>>>> searchPlaces(
//       String input, String sessionToken) async {
//     try {
//       final results = await placesDataSource.autocomplete(input, sessionToken);
//       if (results.isEmpty) {
//         return Left(NoPlacesFoundFailure('No places found for this search'));
//       }
//       return Right(results);
//
//     } catch (e, st) {
//       return Left(PlacesFailure(
//         'Failed to search places',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, bool>> checkLocationService() async {
//     try {
//       final isEnabled = await locationDataSource.isLocationServiceEnabled();
//       return Right(isEnabled);
//     } on Exception catch (e, st) {
//       return Left(LocationFailure(
//         'Failed to check location service',
//         exception: e,
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, LocationPermission>> checkLocationPermission() async {
//     try {
//       final hasPermission = await LocationUtils.checkLocationPermission();
//       return hasPermission
//           ? Right(LocationPermission.whileInUse)
//           : Left(PermissionDeniedFailure('Location permission denied'));
//     } catch (e, st) {
//       return Left(PermissionFailure(
//         'Failed to check location permission',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
//
//   @override
//   Future<Either<Failure, LocationPermission>> requestLocationPermission() async {
//
//     try {
//       final hasPermission = await LocationUtils.checkLocationPermission();
//       return hasPermission
//           ? Right(LocationPermission.whileInUse)
//           : Left(PermissionDeniedFailure('Location permission request denied'));
//
//     } catch (e, st) {
//       return Left(PermissionFailure(
//         'Failed to request location permission',
//         exception: e is Exception ? e : Exception('Unknown error: $e'),
//         stackTrace: st,
//       ));
//     }
//   }
// }