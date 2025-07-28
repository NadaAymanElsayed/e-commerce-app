import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Google Maps',
      home: Scaffold(
        body: MapSample(), // Your map widget
      ),
    );
  }
}

class MapSample extends StatefulWidget {
  const MapSample({super.key});

  @override
  State<MapSample> createState() => MapSampleState();
}

class MapSampleState extends State<MapSample> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(37.42796133580664, -122.085749655962);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Add Scaffold if not present
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 11.0,
        ),
      ),
    );
  }
}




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
