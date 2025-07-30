import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/core/constants/api/api_constants.dart';
import 'package:markiti_store/features/checkout/data/repos_impl/location_repo_impl.dart';
import 'features/checkout/data/data_sources/location_remote_datasource.dart';
import 'features/checkout/data/data_sources/places_remote_datasource.dart';
import 'features/checkout/domain/use_cases/get_address_from_coordinates.dart';
import 'features/checkout/domain/use_cases/get_current_location.dart';
import 'features/checkout/domain/use_cases/get_place_details.dart';
import 'features/checkout/presentation/manager/cubits/address_cubit/address_cubit.dart';
import 'features/checkout/presentation/manager/cubits/location_cubit/location_cubit.dart';
import 'features/checkout/presentation/views/checkout_view/checkout_view.dart';

void main() {
  runApp(const MarketiApp());
}

class MarketiApp extends StatelessWidget {
  const MarketiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize data sources
    final locationDataSource = LocationRemoteDataSource();
    final placesDataSource = PlacesRemoteDataSource(
      apiKey: ApiConstants.googleMapsApiKey,
    );

    // Initialize repo
    final locationRepo = LocationRepoImpl(
      locationDataSource: locationDataSource,
      placesDataSource: placesDataSource,
    );

    // Initialize use cases
    final getCurrentLocationUseCase = GetCurrentLocation(locationRepo);

    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AddressCubit(
              getCurrentLocationUseCase: getCurrentLocationUseCase,
            )..getCurrentLocation(),
          ),
          BlocProvider(
            create: (_) => LocationCubit(
              getPlaceDetailsUseCase: GetPlaceDetails(locationRepo),
              getAddressFromCoordinatesUseCase: GetAddressFromCoordinates(
                locationRepo,
              ),
            ),
          ),
        ],
        child: const CheckoutView(),
      ),
    );
  }
}


// 30.31645663821125, 31.744724454041894


// =============================================================================



// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:markiti_store/core/services/get_it_service.dart';
// import 'package:markiti_store/firebase_options.dart';
// import 'core/constants/colors/app_colors.dart';
// import 'core/constants/text_styles/app_text_style.dart';
// import 'core/utils/app_router.dart';
// import 'features/home/data/repositories/product_repository_impl.dart';
// import 'features/home/domain/repositories/product_repository.dart';
// import 'features/home/manager/home_cubit/home_cubit.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//
//   setupGetIt();
//
//   runApp(const MarketiApp());
// }
//
// class MarketiApp extends StatelessWidget {
//   const MarketiApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       // تهيئة ScreenUtil هنا
//       designSize: const Size(375, 812),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (context, child) {
//         return MultiRepositoryProvider(
//           providers: [
//             RepositoryProvider<ProductRepository>(
//               create: (context) =>
//                   ProductRepositoryImpl(firestore: FirebaseFirestore.instance),
//             ),
//           ],
//           child: MultiBlocProvider(
//             providers: [
//               BlocProvider(
//                 create: (context) =>
//                     HomeCubit(RepositoryProvider.of<ProductRepository>(context))
//                       ..fetchHomeData(),
//               ),
//             ],
//             child: MaterialApp.router(
//               title: 'Marketi E-commerce App',
//               debugShowCheckedModeBanner: false, // عشان تشيل الـ Debug Banner
//               theme: ThemeData(
//                 primarySwatch: Colors.deepPurple,
//                 fontFamily: AppTextStyles.plusJakartaSansFont,
//                 scaffoldBackgroundColor: Colors.white,
//                 appBarTheme: AppBarTheme(
//                   backgroundColor: AppColors.white,
//                   elevation: 0,
//                   iconTheme: const IconThemeData(color: AppColors.black),
//                   titleTextStyle: AppTextStyles
//                       .appBarTitle, // استخدام الـ style من الكلاس بتاعنا
//                 ),
//                 bottomNavigationBarTheme: BottomNavigationBarThemeData(
//                   selectedLabelStyle: AppTextStyles.bottomNavLabelSelected,
//                   unselectedLabelStyle: AppTextStyles.bottomNavLabel,
//                 ),
//                 // ... بقية الـ theme بتاعك
//               ),
//               routerConfig: appRouter, // هنا بنربط الـ GoRouter
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
