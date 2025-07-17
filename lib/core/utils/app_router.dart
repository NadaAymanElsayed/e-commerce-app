import 'package:go_router/go_router.dart';
import 'package:markiti_store/features/auth/login/login.dart';

import '../../features/splash/presentation/view/splash_view.dart'; // عشان نستخدم MaterialPageRoute أو Widgets

abstract class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding'; // لو هتعمل Onboarding Screen
  static const String login = '/login';
  static const String homeLayout =
      '/homeLayout'; // الشاشة الرئيسية اللي فيها Bottom Nav
  static const String productDetails = '/productDetails';
  // ... أي مسارات تانية
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login, // هنبدأ من شاشة الـ Splash
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: AppRoutes.splash,
      builder: (context, state) => const SplashView(),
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
