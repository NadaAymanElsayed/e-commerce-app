import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class AddressState {}

class AddressInitial extends AddressState {}

class AddressLoading extends AddressState {}

class AddressSuccess extends AddressState {
  final LatLng latLng;
  final String address;

  AddressSuccess(this.latLng, this.address);
}

class AddressFailure extends AddressState {
  final String message;

  AddressFailure(this.message);
}