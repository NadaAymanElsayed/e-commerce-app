import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationRemoteDataSource {

  Future<Position> getCurrentPosition() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<List<Placemark>> getPlaceMarks(double lat, double lng) async {
    return await placemarkFromCoordinates(lat, lng);
  }

  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }
}