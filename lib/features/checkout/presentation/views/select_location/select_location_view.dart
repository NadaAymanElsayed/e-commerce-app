// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/location_cubit/location_state.dart';
// import 'package:markiti_store/features/checkout/presentation/views/select_location/widgets/select_location_view_body.dart';
//
// class SelectLocationView extends StatefulWidget {
//   const SelectLocationView({
//     super.key,
//     required this.initialLatLng,
//     required this.initialAddress,
//     required this.onPlaceSelected,
//     required this.onConfirmLocation,
//   });
//
//   final LatLng initialLatLng;
//   final String initialAddress;
//   final void Function(Map<String, dynamic>) onPlaceSelected;
//   final VoidCallback onConfirmLocation;
//
//
//   @override
//   State<SelectLocationView> createState() => _SelectLocationViewState();
// }
//
// class _SelectLocationViewState extends State<SelectLocationView> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<LocationCubit>().initializeLocation(widget.initialLatLng);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<LocationCubit, LocationState>(
//       builder: (context, state) {
//         return Scaffold(
//           appBar: AppBar(title: const Text("Select Your Location")),
//           body: SelectLocationViewBody(
//             initialPosition: widget.initialLatLng,
//             initialAddress: widget.initialAddress,
//             onPlaceSelected: (place) async {
//               await context.read<LocationCubit>().handlePlaceSelection(place);
//               widget.onPlaceSelected(place);
//             },
//             onConfirmLocation: widget.onConfirmLocation,
//           ),
//         );
//       },
//     );
//   }
// }
