//
//
// import 'package:flutter/material.dart';
//
// import '../../../../main.dart';
// import '../../domain/use_cases/get_best_for_you_products_use_case.dart';
// import '../../domain/use_cases/get_buy_again_products_use_case.dart';
// import '../../domain/use_cases/get_popular_products_use_case.dart';
// import '../repositories_impl/dummy_repositories.dart';
//
// Widget buildDummyApp() {
//   final popularRepository = DummyPopularRepository();
//   final buyAgainRepository = DummyBuyAgainRepository();
//   final bestForYouRepository = DummyBestForYouRepository();
//
//   final getPopularProductsUseCase = GetPopularProductsUseCase(popularRepository);
//   final getBuyAgainProductsUseCase = GetBuyAgainProductsUseCase(buyAgainRepository);
//   final getBestForYouProductsUseCase = GetBestForYouProductsUseCase(bestForYouRepository);
//
//   return buildApp(
//     getPopularProductsUseCase,
//     getBuyAgainProductsUseCase,
//     getBestForYouProductsUseCase,
//     popularRepository,
//     buyAgainRepository,
//     bestForYouRepository,
//   );
// }
