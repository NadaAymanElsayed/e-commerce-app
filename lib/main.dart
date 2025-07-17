import 'package:flutter/material.dart';

import 'features/signup/presentation/view/signup_view.dart';

void main() {
  runApp(const MarketiApp());
}

class MarketiApp extends StatelessWidget {
  const MarketiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupView(),
    );
  }
}







// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'core/constants/colors/app_colors.dart';
// import 'core/constants/text_styles/app_text_style.dart';
// import 'core/utils/app_router.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: const [
//         // BlocProvider(create: (context) => AuthCubit()), // مثال لـ Cubit على مستوى التطبيق
//         // BlocProvider(create: (context) => ThemeCubit()),
//       ],
//       child: ScreenUtilInit(
//         // تهيئة ScreenUtil هنا
//         designSize: const Size(
//           375,
//           812,
//         ), // الأبعاد اللي مصمم بيها Figma (عرض وطول iPhone X مثلاً)
//         minTextAdapt: true,
//         splitScreenMode: true,
//         builder: (context, child) {
//           return MaterialApp.router(
//             title: 'Marketi E-commerce App',
//             debugShowCheckedModeBanner: false, // عشان تشيل الـ Debug Banner
//             theme: ThemeData(
//               primarySwatch: Colors.deepPurple,
//               fontFamily: AppTextStyles.plusJakartaSansFont,
//               scaffoldBackgroundColor: Colors.white,
//               appBarTheme: AppBarTheme(
//                 backgroundColor: AppColors.white,
//                 elevation: 0,
//                 iconTheme: const IconThemeData(color: AppColors.black),
//                 titleTextStyle: AppTextStyles
//                     .appBarTitle, // استخدام الـ style من الكلاس بتاعنا
//               ),
//               bottomNavigationBarTheme: BottomNavigationBarThemeData(
//                 selectedLabelStyle: AppTextStyles.bottomNavLabelSelected,
//                 unselectedLabelStyle: AppTextStyles.bottomNavLabel,
//               ),
//               // ... بقية الـ theme بتاعك
//             ),
//             routerConfig: appRouter, // هنا بنربط الـ GoRouter
//           );
//         },
//       ),
//     );
//   }
// }
