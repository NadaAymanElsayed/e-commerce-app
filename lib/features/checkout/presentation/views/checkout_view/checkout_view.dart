// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/address_cubit/address_cubit.dart';
// import 'package:markiti_store/features/checkout/presentation/manager/cubits/address_cubit/address_state.dart';
// import 'package:markiti_store/features/checkout/presentation/views/checkout_view/widgets/checkout_view_body.dart';
//
// class CheckoutView extends StatelessWidget {
//   const CheckoutView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
//
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Checkout')),
//
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//
//           child: BlocBuilder<AddressCubit, AddressState>(
//             builder: (context, state) {
//
//               if (state is AddressLoading) {
//                 return const Center(child: CircularProgressIndicator());
//
//               } else if (state is AddressSuccess) {
//                 return CheckoutViewBody(
//                   latLng: state.latLng,
//                   address: state.address,
//                 );
//
//               } else if (state is AddressFailure) {
//                 return Center(
//                   child: Text("Failed to load address:\n${state.message}"),
//                 );
//
//               } else {
//                 return const Center(child: Text("Failed to load address"));
//               }
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }