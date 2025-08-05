// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:markiti_store/features/checkout/domain/use_cases/get_current_location.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_state.dart';
// import 'package:markiti_store/features/checkout/presentation/views/select_location/select_location_view.dart';
// import 'address_state.dart';
//
// class AddressCubit extends Cubit<AddressState> {
//   AddressCubit({required this.getCurrentLocationUseCase}) : super(AddressInitial());
//
//   final GetCurrentLocation getCurrentLocationUseCase;
//
//   Future<void> getCurrentLocation() async {
//     emit(AddressLoading());
//
//     final serviceResult = await getCurrentLocationUseCase.locationRepo.checkLocationService();
//     serviceResult.fold(
//           (failure) => emit(AddressFailure(failure.message)),
//           (serviceEnabled) async {
//         if (!serviceEnabled) {
//           emit(AddressFailure("Location services are disabled. Please enable them."));
//           return;
//         }
//
//         final permissionResult = await getCurrentLocationUseCase.locationRepo.checkLocationPermission();
//         permissionResult.fold(
//               (failure) => emit(AddressFailure(failure.message)),
//               (permission) async {
//             if (permission == LocationPermission.denied) {
//               final requestResult = await getCurrentLocationUseCase.locationRepo.requestLocationPermission();
//               requestResult.fold(
//                     (failure) => emit(AddressFailure(failure.message)),
//                     (newPermission) {
//                   if (newPermission == LocationPermission.denied ||
//                       newPermission == LocationPermission.deniedForever) {
//                     emit(AddressFailure("Location permissions are denied."));
//                     return;
//                   }
//                   _fetchLocation();
//                 },
//               );
//             } else if (permission == LocationPermission.deniedForever) {
//               emit(AddressFailure("Location permissions are permanently denied. Please enable them in app settings."));
//             } else {
//               _fetchLocation();
//             }
//           },
//         );
//       },
//     );
//   }
//
//   Future<void> _fetchLocation() async {
//     final locationResult = await getCurrentLocationUseCase();
//     locationResult.fold(
//           (failure) => emit(AddressFailure(failure.message)),
//           (position) async {
//         final addressResult = await getCurrentLocationUseCase.locationRepo.getAddressFromLatLng(position);
//         addressResult.fold(
//               (failure) => emit(AddressFailure(failure.message)),
//               (address) => emit(AddressSuccess(position, address)),
//         );
//       },
//     );
//   }
//
//   Future<void> openLocationPicker({
//     required BuildContext context,
//     required LatLng initialLatLng,
//     required String initialAddress,
//   }) async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => BlocProvider.value(
//           value: BlocProvider.of<LocationCubit>(context),
//           child: SelectLocationView(
//             initialLatLng: initialLatLng,
//             initialAddress: initialAddress,
//             onPlaceSelected: (place) {
//               final lat = place['lat'];
//               final lng = place['lng'];
//               final address = place['address'];
//
//               if (lat == null || lng == null || address == null) return;
//
//               final latLng = LatLng(lat.toDouble(), lng.toDouble());
//               updateAddress(latLng, address);
//             },
//             onConfirmLocation: () {
//               final locationState = context.read<LocationCubit>().state;
//               if (locationState is LocationSuccess) {
//                 updateAddress(locationState.position, locationState.address);
//                 Navigator.of(context).pop();
//               }
//             },
//           ),
//         ),
//       ),
//     );
//
//     if (result is Map<String, dynamic>) {
//       final latLng = result['latLng'] as LatLng?;
//       final address = result['address'] as String?;
//       if (latLng != null && address != null) {
//         updateAddress(latLng, address);
//       }
//     }
//   }
//
//   void updateAddress(LatLng latLng, String address) {
//     emit(AddressSuccess(latLng, address));
//   }
// }
