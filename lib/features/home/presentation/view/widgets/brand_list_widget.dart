import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/features/home/data/dummy_data.dart';


class BrandListWidget extends StatelessWidget {
  const BrandListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h, // ارتفاع ثابت لقائمة البراندات
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyBrands.length,
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final brand = dummyBrands[index];
          return Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: GestureDetector(
              onTap: () {
                if (kDebugMode) {
                  print('Brand ${brand.name} tapped!');
                }
                log('Brand ${brand.name} tapped!');
              },
              child: Column(
                children: [
                  Container(
                    width: 80.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.grey.withValues(alpha: 0.1),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.network(
                        brand.logoUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.broken_image,
                            size: 30.w,
                            color: AppColors.grey,
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    brand.name,
                    style: AppTextStyles.caption.copyWith(fontSize: 12.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
