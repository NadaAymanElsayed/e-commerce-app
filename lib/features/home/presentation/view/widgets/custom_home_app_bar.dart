import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 20.r,
        backgroundColor: AppColors.grey,
        backgroundImage: NetworkImage(
          'https://cdn-icons-png.flaticon.com/512/554/554835.png',
        ),
      ),
      title: Text(
        'Hi, Team!',
        style: AppTextStyles.headlineSemiBold.copyWith(color: AppColors.black),
      ),

      trailing: Stack(
        children: [
          IconButton(
            icon: Icon(
              Icons.notifications_none,
              size: 28.w,
              color: AppColors.black,
            ),
            onPressed: () {
              if (kDebugMode) {
                print('Cart icon pressed!');
              }
              log('Cart icon pressed!');
            },
          ),
          Positioned(
            right: 5.w,
            top: 5.h,
            child: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10.r),
              ),
              constraints: BoxConstraints(minWidth: 16.w, minHeight: 16.h),
              child: Text(
                '3',
                style: AppTextStyles.buttonTextSmall.copyWith(fontSize: 10.sp),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
