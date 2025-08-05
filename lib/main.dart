import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/features/home/domain/repositories/product_repository.dart';

import 'package:markiti_store/firebase_options.dart';

import 'core/constants/colors/app_colors.dart';
import 'core/constants/text_styles/app_text_style.dart';
import 'core/utils/app_router.dart';

import 'features/home/data/repositories/product_repository_impl.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MarketiApp());
}

class MarketiApp extends StatelessWidget {
   const MarketiApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    final fireStore =FirebaseFirestore.instance;
    final user = FirebaseAuth.instance.currentUser;
    final userId = user?.uid??'';

    return ScreenUtilInit(
      // تهيئة ScreenUtil هنا
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {

        return MultiRepositoryProvider(
          providers: [
           RepositoryProvider<ProductRepository>(
              create: (_) => ProductRepositoryImpl(firestore: fireStore),
            ),
            // RepositoryProvider<Product_Repository>(
            //   create: (_) => Product_RepositoryImpl(fireStore),
            // ),
            // RepositoryProvider<FavoritesRepository>(
            //   create: (_) => FavoritesRepositoryImpl(fireStore),
            // ),
            // RepositoryProvider<CartRepository>(
            //   create: (_) => CartRepositoryImpl(fireStore),
            // ),
          ],
          child: MultiBlocProvider(
            providers: [],
            child: MaterialApp.router(
              title: 'Marketi E-commerce App',
              debugShowCheckedModeBanner: false, // عشان تشيل الـ Debug Banner
              theme: ThemeData(
                primarySwatch: Colors.deepPurple,
                fontFamily: AppTextStyles.plusJakartaSansFont,
                scaffoldBackgroundColor: Colors.white,
                appBarTheme: AppBarTheme(
                  backgroundColor: AppColors.white,
                  elevation: 0,
                  iconTheme: const IconThemeData(color: AppColors.black),
                  titleTextStyle: AppTextStyles
                      .appBarTitle, // استخدام الـ style من الكلاس بتاعنا
                ),
                bottomNavigationBarTheme: BottomNavigationBarThemeData(
                  selectedLabelStyle: AppTextStyles.bottomNavLabelSelected,
                  unselectedLabelStyle: AppTextStyles.bottomNavLabel,
                ),
                // ... بقية الـ theme بتاعك
              ),
              routerConfig: appRouter, // هنا بنربط الـ GoRouter
            ),
          ),
        );
      },
    );
  }
}
