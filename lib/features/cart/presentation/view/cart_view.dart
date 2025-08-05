import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/cart/presentation/view/widgets/cart_view_body.dart';

import '../../manager/cart_cubit/cart_cubit.dart';
import '../../manager/cart_cubit/cart_states.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        if (state is CartLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is CartError) {
          return Center(child: Text(state.message));
        } else if (state is CartSuccess) {
          return CartViewBody();
        } else {
          return const SizedBox();
        }
      },
    );
  }
}