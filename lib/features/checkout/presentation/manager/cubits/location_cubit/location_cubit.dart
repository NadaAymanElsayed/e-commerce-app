import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:markiti_store/core/utils/map_utils.dart';
import 'package:markiti_store/features/checkout/domain/use_cases/get_address_from_coordinates.dart';
import 'package:markiti_store/features/checkout/domain/use_cases/get_place_details.dart';
import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_state.dart';
import 'package:uuid/uuid.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit({
    required this.getPlaceDetailsUseCase,
    required this.getAddressFromCoordinatesUseCase,
  }) : super(LocationInitial());

  final GetPlaceDetails getPlaceDetailsUseCase;
  final GetAddressFromCoordinates getAddressFromCoordinatesUseCase;
  final Uuid _uuid = const Uuid();

  LatLng _fallbackPosition = const LatLng(0, 0);
  GoogleMapController? _mapController;

  void initializeLocation(LatLng latLng) {
    setFallbackPosition(latLng);
    updateLocationFromMapTap(latLng);
  }

  void setFallbackPosition(LatLng position) {
    _fallbackPosition = position;
  }

  LatLng get markerPosition {
    final s = state;
    return s is LocationSuccess ? s.position : _fallbackPosition;
  }

  String get sessionToken {
    final s = state;
    return s is LocationSuccess ? s.sessionToken : '';
  }

  void setMapController(GoogleMapController controller) {
    _mapController = controller;
  }

  void clearLocation() {
    emit(LocationInitial());
  }

  Future<void> handlePlaceSelection(Map<String, dynamic> place) async {
    final placeId = place['place_id'];
    await updateLocationFromPlace(placeId);
    _mapController?.animateCamera(CameraUpdate.newLatLng(markerPosition));
  }

  Future<void> handleMapTap(LatLng tappedPoint) async {
    await updateLocationFromMapTap(tappedPoint);
    _mapController?.animateCamera(CameraUpdate.newLatLng(tappedPoint));
  }

  Future<void> updateLocationFromPlace(String placeId) async {
    emit(LocationLoading());

    final sessionToken = _uuid.v4();

    final result = await getPlaceDetailsUseCase(placeId);
    result.fold(
          (failure) => emit(LocationFailure(failure.message)),
          (details) {
        final latLng = MapUtils.extractLatLngFromPlaceDetails(details);
        final address = MapUtils.extractAddressFromPlaceDetails(details);
        emit(LocationSuccess(latLng, address, sessionToken));
      },
    );
  }

  Future<void> updateLocationFromMapTap(LatLng tappedPoint) async {

    emit(LocationLoading());

    final sessionToken = _uuid.v4();

    final addressResult = await getAddressFromCoordinatesUseCase(tappedPoint);

    addressResult.fold(
          (failure) => emit(LocationFailure(failure.message)),
          (address) => emit(LocationSuccess(tappedPoint, address, sessionToken)),
    );
  }
}
