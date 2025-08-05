import 'package:flutter/material.dart';
import '../../data/dummy/dummy_data.dart';
import '../widgets/dummy_product_list.dart';

class DummyHomePage extends StatelessWidget {
  const DummyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dummy Products')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DummyProductList(
              title: 'Popular Products',
              products: dummyPopularProducts,
            ),
            DummyProductList(
              title: 'Buy Again',
              products: dummyBuyAgainProducts,
            ),
            DummyProductList(
              title: 'Best For You',
              products: dummyBestForYouProducts,
            ),
          ],
        ),
      ),
    );
  }
}
