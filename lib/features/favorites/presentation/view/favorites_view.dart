import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/favorites/manager/product_cubit/product_cubit.dart';
import 'package:markiti_store/features/favorites/manager/product_cubit/product_states.dart';
import 'package:markiti_store/features/favorites/presentation/view/widgets/favorite_product_card.dart';

import '../../../home/presentation/view/widgets/search_bar_widget.dart';
import '../../manager/favorites_cubit/favorites_cubit.dart';
import '../../manager/favorites_cubit/favorites_states.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, productState) {
        if (productState is ProductSuccess) {
          final allProducts = productState.Products;

          return BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              if (favState is FavoritesSuccess) {
                final favoriteProducts = allProducts
                    .where((product) => favState.favProductsIds.contains(product.id))
                    .toList();

                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SearchBarWidget(),
                      SizedBox(height:12,),
                      Text('All Products',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                      SizedBox(height: 12,),

                      if (favoriteProducts.isEmpty)
                        const Expanded(
                          child: Center(child: Text('No favorite Items have been added')),
                        )
                      else
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.7,
                            ),
                            itemCount: favoriteProducts.length,
                            itemBuilder: (context, index) {
                              final product = favoriteProducts[index];
                              return FavoriteProductCard(product: product);
                            },
                          ),
                        ),
                    ],
                  ),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          );
        }

        if (productState is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (productState is ProductError) {
          return Center(child: Text(productState.message));
        }

        return const SizedBox();
      },
    );
  }
}
