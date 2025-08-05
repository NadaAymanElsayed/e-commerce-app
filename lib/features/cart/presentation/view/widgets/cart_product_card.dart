import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/cart_product_model.dart';
import '../../../manager/cart_cubit/cart_cubit.dart';

class CartProductCard extends StatelessWidget {
  final CartProductModel product;
  final int quantity;

  const CartProductCard({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(product.imageUrls, height: 80, width: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Spacer(),
                      Icon(Icons.favorite_border),

                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('${product.price.toStringAsFixed(2)} \$'),
                      Spacer(),
                      Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(product.rating.toString()),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        icon: quantity == 1? const Icon(Icons.delete_outline): const Icon(Icons.remove),
                        onPressed: () {
                          quantity == 1? cartCubit.updateQuantity(product, quantity - 1):cartCubit.removeFromCart(product);
                        },
                      ),
                      Text(quantity.toString(), style: const TextStyle(fontSize: 16)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => cartCubit.updateQuantity(product, quantity + 1),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}