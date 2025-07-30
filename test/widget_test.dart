// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markiti_store/features/PopularProductPage/domain/usecases/GetBestForYouProductsUseCase.dart';
import 'package:markiti_store/features/PopularProductPage/domain/usecases/GetBuyAgainProductsUseCase.dart';
import 'package:markiti_store/features/PopularProductPage/domain/usecases/getPopulaRProductsUsecase.dart';
import 'package:markiti_store/features/PopularProductPage/repositories/productRepository.dart';
import 'package:markiti_store/features/home/domain/models/product.dart';
import 'package:markiti_store/features/home/presentation/view/home_view.dart';
import 'package:markiti_store/main.dart';

import 'package:flutter_test/flutter_test.dart';


// Fake Repositories
class FakePopularRepository implements PopularProductRepository {
  @override
  Future<List<Product>> getPopularProducts() async => [];

  @override
  Future<void> addProduct(Product product) {
    // TODO: implement addProduct
    throw UnimplementedError();
  }
}

class FakeBuyAgainRepository implements BuyAgainProductRepository {
  @override
  Future<List<Product>> getBuyAgainProducts() async => [];

  @override
  Future<void> addProduct(Product product) {
    // TODO: implement addProduct
    throw UnimplementedError();
  }
}

class FakeBestForYouRepository implements BestForYouProductRepository {
  @override
  Future<List<Product>> getBestForYouProducts() async => [];

  @override
  Future<void> addProduct(Product product) {
    // TODO: implement addProduct
    throw UnimplementedError();
  }
}

void main() {
  testWidgets('HomeView loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      buildApp(
        GetPopularProductsUseCase(FakePopularRepository()),
        GetBuyAgainProductsUseCase(FakeBuyAgainRepository()),
        GetBestForYouProductsUseCase(FakeBestForYouRepository()),
        FakePopularRepository(),
        FakeBuyAgainRepository(),
        FakeBestForYouRepository(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(HomeView), findsOneWidget);

    expect(find.text('Popular Products'), findsWidgets);
  });

}


