import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationSuccess extends LocationState {
  final LatLng position;
  final String address;
  final String sessionToken;

  LocationSuccess(this.position, this.address, this.sessionToken);
}

class LocationFailure extends LocationState {
  final String message;

  LocationFailure(this.message);
}
