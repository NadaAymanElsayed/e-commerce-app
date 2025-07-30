import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/PopularProductPage/presentation/widgets/BestForYouProductListView.dart';
import '../cubit/BestForYouProductCubit.dart';
import '../cubit/product_state.dart';

class BestForYouPage extends StatelessWidget {
  const BestForYouPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Best for You"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(child: Icon(Icons.person)),
          ),
        ],
      ),
      body: BlocBuilder<BestForYouProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is Success) {
            return BestForYouProductListView(
              products: state.products,
              onFavoriteToggle: (id) => context.read<BestForYouProductCubit>().toggleFavorite(id),
            );
          } else if (state is ProductError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
