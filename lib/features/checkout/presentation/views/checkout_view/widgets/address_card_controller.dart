// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:test_maps/feature/presentation/manager/cubits/address_cubit/address_cubit.dart';
// import 'package:test_maps/feature/presentation/manager/cubits/address_cubit/address_state.dart';
// import 'package:test_maps/feature/presentation/manager/cubits/location_cubit/location_cubit.dart';
// import 'package:test_maps/feature/presentation/manager/cubits/location_cubit/location_state.dart';
// import 'package:test_maps/feature/presentation/views/select_location/select_location_view.dart';
//
// class AddressCardController {
//   AddressCardController({
//     required this.context,
//     required this.initialLatLng,
//     required this.initialAddress,
//     required this.onUpdate,
//     required this.onMapControllerSet,
//   });
//
//   final BuildContext context;
//   final LatLng initialLatLng;
//   final String initialAddress;
//   final Function(LatLng, String) onUpdate;
//   final Function(GoogleMapController) onMapControllerSet;
//
//
//   void openLocationPicker() async {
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
//               if (lat == null || lng == null || address == null) {
//                 debugPrint('Invalid place data: $place');
//                 return;
//               }
//
//               final updatedLatLng = LatLng(lat.toDouble(), lng.toDouble());
//               final updatedAddress = address as String;
//
//               _updateAddress(updatedLatLng, updatedAddress);
//             },
//             onConfirmLocation: () {
//               final state = context.read<LocationCubit>().state;
//               if (state is LocationSuccess) {
//                 _updateAddress(state.position, state.address);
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
//         _updateAddress(latLng, address);
//       }
//     }
//   }
//
//   void _updateAddress(LatLng latLng, String address) {
//     onUpdate(latLng, address);
//     context.read<AddressCubit>().emit(AddressSuccess(latLng, address));
//   }
//
//   void setMapController(GoogleMapController controller) {
//     onMapControllerSet(controller);
//   }
// }