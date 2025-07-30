import 'package:flutter/material.dart';
import 'package:markiti_store/features/PopularProductPage/dummy/repositories/DummyRepositories.dart';
import '../../../main.dart';
import '../domain/usecases/GetBestForYouProductsUseCase.dart';
import '../domain/usecases/GetBuyAgainProductsUseCase.dart';
import '../domain/usecases/getPopulaRProductsUsecase.dart';

Widget buildDummyApp() {
  final popularRepository = DummyPopularRepository();
  final buyAgainRepository = DummyBuyAgainRepository();
  final bestForYouRepository = DummyBestForYouRepository();

  final getPopularProductsUseCase = GetPopularProductsUseCase(popularRepository);
  final getBuyAgainProductsUseCase = GetBuyAgainProductsUseCase(buyAgainRepository);
  final getBestForYouProductsUseCase = GetBestForYouProductsUseCase(bestForYouRepository);

  return buildApp(
    getPopularProductsUseCase,
    getBuyAgainProductsUseCase,
    getBestForYouProductsUseCase,
    popularRepository,
    buyAgainRepository,
    bestForYouRepository,
  );
}
