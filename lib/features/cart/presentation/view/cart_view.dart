import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/cart/presentation/view/widgets/cart_product_item.dart';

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
          final items = state.cartItems.entries.toList();

          final int totalQuantity = items.fold(0, (sum, e) => sum + e.value);
          final double totalPrice = items.fold(0, (sum, e) => sum + (e.key.price * e.value));

          return Column(
            children: [
              const SizedBox(height: 16),
              const Text('Products in your Cart', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final product = items[index].key;
                    final quantity = items[index].value;
                    return CartProductItem(product: product, quantity: quantity);
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  border: const Border(top: BorderSide(color: Colors.grey)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Subtotal: ($totalQuantity items)"),
                        Text("\$${totalPrice.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        // تابع هنا Checkout
                      },
                      child: const Text("Checkout", style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), backgroundColor: const Color(0xff3F80FF)),
                    ),
                  ],
                ),
              ),
            ],
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}