import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:markiti_store/features/auth/login/presentation/view/login.dart';

import '../../features/home_layout/presentation/view/home_layout_view.dart';
//import '../../features/splash/presentation/view/splash_view.dart';

abstract class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String homeLayout = '/homeLayout';
  static const String productDetails = '/productDetails';
  static const String popularProducts = '/popularProducts';
  static const String categories = '/categories';
  static const String bestForYou = '/bestForYou';
  static const String buyAgain = '/buyAgain';
  static const String brands = '/brands';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: AppRoutes.splash,
      builder: (context, state) => const HomeLayoutView(),
    ),
    GoRoute(
      path: AppRoutes.homeLayout,
      name: AppRoutes.homeLayout,
      builder: (context, state) => const HomeLayoutView(),
      routes: [
        GoRoute(
          path: 'productDetails',
          name: AppRoutes.productDetails,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('Product Details Page Placeholder');
          },
        ),
        GoRoute(
          path: 'popularProducts',
          name: AppRoutes.popularProducts,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('Popular Product Page Placeholder');
          },
        ),
        GoRoute(
          path: 'categories',
          name: AppRoutes.categories,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('Categories Page Placeholder');
          },
        ),
        GoRoute(
          path: 'bestForYou',
          name: AppRoutes.bestForYou,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('Best For You Page Placeholder');
          },
        ),
        GoRoute(
          path: 'brands',
          name: AppRoutes.brands,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('Brands Page Placeholder');
          },
        ),
        GoRoute(
          path: 'buyAgain',
          name: AppRoutes.buyAgain,
          builder: (context, state) {
            // final product = state.extra;
            return const Text('buyAgain Page Placeholder');
          },
        ),
      ],
    ),
     GoRoute(
       path: AppRoutes.login,
       name: AppRoutes.login,
       builder: (context, state) => const LoginScreen(),
     ),
    // GoRoute(
    //   path: AppRoutes.login,
    //   name: AppRoutes.login,
    //   builder: (context, state) => const SignUpView(),
    // ),
    // GoRoute(
    //   path: AppRoutes.homeLayout,
    //   name: AppRoutes.homeLayout,
    //   builder: (context, state) => const HomeLayoutView(),
    //   routes: [
    //     // هنا ممكن تضيف الـ sub-routes زي productDetails
    //     GoRoute(
    //       path: 'productDetails', // المسار هيكون /homeLayout/productDetails
    //       name: AppRoutes.productDetails,
    //       builder: (context, state) {
    //         // هنا ممكن تستقبل الـ product object لو هتبعت بيانات
    //         final product = state.extra; // تأكد من الـ casting الصحيح
    //         // return ProductDetailsView(product: product); // مثال
    //         return const Text('Product Details Page'); // placeholder
    //       },
    //     ),
    //   ],
    // ),
    // ... ممكن تضيف مسارات Onboarding أو أي مسارات تانية هنا
  ],
);
