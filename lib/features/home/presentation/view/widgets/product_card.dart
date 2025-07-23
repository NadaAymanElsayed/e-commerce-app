import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/features/home/domain/models/product.dart';


class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (kDebugMode) {
          print('Product ${product.title} tapped!');
        }
        log('Product ${product.title} tapped!');
        // context.goNamed(AppRoutes.productDetails, extra: product);
      },
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Container(
                  color: AppColors.lightBlue900,
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.image_not_supported,
                        size: 50.w,
                        color: AppColors.grey,
                      );
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.h),

            Row(
              children: [
                Text(
                  '${product.price.toStringAsFixed(2)} LE',
                  style: AppTextStyles.priceBold,
                ),
                const Spacer(),
                Icon(Icons.star, color: Colors.amber, size: 16.w),
                Text(
                  '${product.rating}',
                  style: AppTextStyles.caption.copyWith(fontSize: 12.sp),
                ),
                SizedBox(width: 4.w),
                Text(
                  '(${product.reviewsCount})',
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 11.sp,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              product.title,
              style: AppTextStyles.bodySemiBold.copyWith(fontSize: 14.sp),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
