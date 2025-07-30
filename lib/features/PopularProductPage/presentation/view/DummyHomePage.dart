import 'package:flutter/material.dart';

import '../../dummy/dummyData.dart';
import '../widgets/DummyProductList.dart';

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
