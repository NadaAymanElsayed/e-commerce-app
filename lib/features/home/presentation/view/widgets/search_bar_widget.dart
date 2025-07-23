import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'What are you looking for ? ',
        hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppColors.grey),
        prefixIcon: Icon(Icons.search, color: AppColors.grey, size: 24.w),
        suffixIcon: Icon(Icons.menu, color: AppColors.grey, size: 24.w),
        fillColor: AppColors.white,
        filled: true,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: BorderSide(color: AppColors.lightBlue700, width: 3.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: BorderSide(color: AppColors.lightBlue700, width: 3.0),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      ),

      onTap: () {
        if (kDebugMode) {
          print('Search bar tapped!');
        }
        log('Search bar tapped!');
      },
      readOnly: true,
    );
  }
}
