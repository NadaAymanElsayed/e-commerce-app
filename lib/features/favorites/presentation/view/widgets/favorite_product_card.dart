import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/favorites/data/models/favorites_product_model.dart';

import '../../../manager/favorites_cubit/favorites_cubit.dart';

class FavoriteProductCard extends StatelessWidget {
  final FavoritesProductModel product;

  const FavoriteProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final isFav = context.read<FavoritesCubit>().isFavorite(product.id.toString());

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    product.imageUrls,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      context.read<FavoritesCubit>().toggleFavorite(product);
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text('${product.price} \$', style: const TextStyle(fontWeight: FontWeight.bold)),
                Spacer(),
                const Icon(Icons.star, color: Colors.amber, size: 16),
                Text(product.rating.toString()),
              ],
            ),
            const SizedBox(height: 4),
            Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Add"),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}