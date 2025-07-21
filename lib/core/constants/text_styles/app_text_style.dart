import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // لاستخدام .sp

import '../colors/app_colors.dart'; // لاستخدام الألوان

// الكلاس ده هيكون فيه كل الـ Text Styles اللي بنستخدمها في التطبيق
class AppTextStyles {
  // --- Global Font Families ---
  static const String interFont = 'Inter';
  static const String plusJakartaSansFont = 'Plus Jakarta Sans';

  // --- Display / Large Headings (مثلاً للشاشات الكبيرة أو العناوين الرئيسية جداً) ---
  // مثال: Marketi في الـ Splash Screen (48px ExtraBold)
  static TextStyle displayLarge = TextStyle(
    fontFamily: plusJakartaSansFont, // أو Inter حسب الفونت المستخدم في اللوجو
    fontSize: 48.sp,
    fontWeight: FontWeight.w800, // ExtraBold
    color: AppColors.primary,
  );

  // --- Headings / Titles (مثلاً عناوين الأقسام أو أسماء المنتجات الكبيرة) ---
  // مثلاً: "Hi, Andrea!" (24px SemiBold) من الـ Home Screen
  static TextStyle headlineBold = TextStyle(
    fontFamily: plusJakartaSansFont,
    fontSize: 24.sp,
    fontWeight: FontWeight.w700, // Bold
    color: AppColors.black,
  );

  static TextStyle headlineSemiBold = TextStyle(
    fontFamily: plusJakartaSansFont,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600, // SemiBold
    color: AppColors.black,
  );

  // --- Subtitles / Body Text Large (نصوص متوسطة الحجم، زي وصف المنتجات أو الخيارات) ---
  // مثلاً: "What are you looking for today?" (16px Regular)
  static TextStyle bodyLarge = TextStyle(
    fontFamily: interFont,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.grey,
  );

  // مثلاً: Product Names (14px SemiBold)
  static TextStyle bodySemiBold = TextStyle(
    fontFamily: interFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600, // SemiBold
    color: AppColors.black,
  );

  // مثلاً: Product Prices (16px Bold)
  static TextStyle priceBold = TextStyle(
    fontFamily: interFont,
    fontSize: 13.sp,
    fontWeight: FontWeight.w300, // Bold
    color: AppColors.black,
  );

  // --- Small Text / Captions (نصوص صغيرة، زي التواريخ، تفاصيل بسيطة) ---
  // مثلاً: "See all" في الـ Home Screen (14px Regular)
  static TextStyle caption = TextStyle(
    fontFamily: interFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400, // Regular
    color: AppColors.grey,
  );

  // مثلاً: Small Button Text (12px Medium)
  static TextStyle buttonTextSmall = TextStyle(
    fontFamily: interFont,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.white,
  );



  static TextStyle buttonTextMedium = TextStyle(
    fontFamily: interFont,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.white,
  );


  static TextStyle textSmall = TextStyle(
    fontFamily: interFont,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400, // Medium
    color: AppColors.grey,
  );


  static TextStyle textBtnStyle = TextStyle(

    fontFamily: interFont,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.primary,
  );

  // --- AppBar Titles ---
  static TextStyle appBarTitle = TextStyle(
    fontFamily: plusJakartaSansFont,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700, // Bold
    color: AppColors.black,
  );

  // --- Bottom Navigation Bar Labels ---
  static TextStyle bottomNavLabel = TextStyle(
    fontFamily: interFont,
    fontSize: 10.sp, // أحجام صغيرة لـ labels في الـ nav bar
    fontWeight: FontWeight.w500,
    color: AppColors.grey, // اللون الافتراضي
  );
  static TextStyle bottomNavLabelSelected = TextStyle(
    fontFamily: interFont,
    fontSize: 10.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primary, // اللون لما تكون التاب مختارة
  );

  // ممكن تضيف Text Styles تانية حسب احتياجك زي:
  // static TextStyle errorText = TextStyle(...);
  // static TextStyle successText = TextStyle(...);

  static const TextStyle regular12 = TextStyle(
    color: Color(0xFF51526B),
    fontSize: 12,
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w400,
    height: 1.34,
  );

  static const TextStyle regular16 = TextStyle(
    color: Color(0xFF999999),
    fontSize: 16,
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w400,
    height: 1.40,
  );


}
