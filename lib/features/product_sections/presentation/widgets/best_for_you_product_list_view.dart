import 'package:flutter/material.dart';

import '../../../home/domain/models/product.dart';

class BestForYouProductListView extends StatelessWidget {
  final List<Product> products;
  final Function(String productId)? onFavoriteToggle;

  const BestForYouProductListView({
    Key? key,
    required this.products,
    this.onFavoriteToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(child: Text('No best for you products found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            leading: Image.network(
              product.imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
            title: Text(product.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('£${product.price.toStringAsFixed(2)}'),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.orange),
                    Text('${product.rating} (${product.reviewsCount})'),
                  ],
                ),
              ],
            ),
            trailing: IconButton(
              icon: Icon(
                product.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: product.isFavorite ? Colors.red : Colors.grey,
              ),
              onPressed: () => onFavoriteToggle?.call(product.id.toString()),
            ),
          ),
        );
      },
    );
  }
}
