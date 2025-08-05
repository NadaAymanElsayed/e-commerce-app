// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:markiti_store/core/utils/app_styles.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/address_cubit/address_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/address_cubit/address_state.dart';
// import 'package:markiti_store/features/checkout/presentation/views/checkout_view/widgets/address_info_row.dart';
// import 'package:markiti_store/features/checkout/presentation/views/select_location/widgets/location_map.dart';
//
// class AddressCard extends StatefulWidget {
//   const AddressCard({super.key, required this.latLng, required this.address});
//
//   final LatLng latLng;
//   final String address;
//
//   @override
//   State<AddressCard> createState() => _AddressCardState();
// }
//
// class _AddressCardState extends State<AddressCard> {
//
//   late LatLng _currentLatLng;
//   late String _currentAddress;
//   GoogleMapController? _mapController;
//
//   @override
//   void initState() {
//     super.initState();
//     _currentLatLng = widget.latLng;
//     _currentAddress = widget.address;
//   }
//
//   void _openLocationPicker() {
//     context.read<AddressCubit>().openLocationPicker(
//       context: context,
//       initialLatLng: _currentLatLng,
//       initialAddress: _currentAddress,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//
//     return BlocListener<AddressCubit, AddressState>(
//
//       listener: (context, state) {
//         if (state is AddressSuccess) {
//           setState(() {
//             _currentLatLng = state.latLng;
//             _currentAddress = state.address;
//           });
//           _mapController?.animateCamera(CameraUpdate.newLatLng(state.latLng));
//         }
//       },
//
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           const Text(
//             "Address",
//           style: AppStyles.bold20,
//           ),
//           const SizedBox(height: 12),
//
//           Container(
//             padding: const EdgeInsets.only(bottom: 8),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.blue, width: 1),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: SizedBox(
//                     height: height * 0.2,
//                     width: double.infinity,
//                     child: GestureDetector(
//                       onTap: _openLocationPicker,
//                       child: AbsorbPointer(
//                         child: LocationMap(
//                           initialPosition: _currentLatLng,
//                           onMapCreated: (controller) =>
//                               _mapController = controller,
//                           markerPosition: _currentLatLng,
//                           interactive: false,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//
//                 AddressInfoRow(
//                   address: _currentAddress,
//                   onChangePressed: _openLocationPicker,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }