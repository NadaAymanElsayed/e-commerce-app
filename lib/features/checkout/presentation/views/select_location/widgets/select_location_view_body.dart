// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:markiti_store/features/checkout/domain/use_cases/search_places.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/places_autocomplete_cubit/places_autocomplete_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/views/select_location/widgets/location_map.dart';
// import 'package:markiti_store/features/checkout/presentation/views/select_location/widgets/places_autocomplete.dart';
//
// class SelectLocationViewBody extends StatelessWidget {
//   const SelectLocationViewBody({
//     super.key,
//     required this.initialPosition,
//     required this.initialAddress,
//     required this.onPlaceSelected,
//     required this.onConfirmLocation,
//   });
//
//   final LatLng initialPosition;
//   final String initialAddress;
//   final Function(Map<String, dynamic>) onPlaceSelected;
//   final VoidCallback onConfirmLocation;
//
//   @override
//   Widget build(BuildContext context) {
//
//     final locationCubit = context.read<LocationCubit>();
//     final searchPlacesUseCase = SearchPlaces(
//       locationCubit.getPlaceDetailsUseCase.locationRepo,
//     );
//
//     return BlocProvider(
//       create: (_) =>
//           PlacesAutocompleteCubit(searchPlacesUseCase: searchPlacesUseCase),
//       child: Stack(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(bottom: 24),
//             child: LocationMap(
//               initialPosition: initialPosition,
//               onMapCreated: locationCubit.setMapController,
//               onTap: locationCubit.handleMapTap,
//               markerPosition: locationCubit.markerPosition,
//             ),
//           ),
//           Positioned(
//             top: 16,
//             left: 16,
//             right: 16,
//             child: Material(
//               elevation: 4,
//               borderRadius: BorderRadius.circular(8),
//               child: PlacesAutocomplete(
//                 onSelected: onPlaceSelected,
//                 sessionToken: locationCubit.sessionToken,
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 111,
//             right: 8,
//             child: FloatingActionButton(
//               backgroundColor: Colors.green.shade500,
//               onPressed: onConfirmLocation,
//               child: const Icon(Icons.check, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
