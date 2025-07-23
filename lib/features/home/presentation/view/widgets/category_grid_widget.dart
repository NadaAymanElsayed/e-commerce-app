import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';


// موديل بسيط للفئة (Dummy)
class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

// بيانات dummy للفئات
final List<Category> dummyCategories = [
  Category(name: 'Electronics', icon: Icons.devices),
  Category(name: 'Fashion', icon: Icons.accessibility_new),
  Category(name: 'Home', icon: Icons.home_outlined),
  Category(name: 'Sports', icon: Icons.sports_tennis),
  Category(name: 'Books', icon: Icons.book_outlined),
  Category(name: 'Health', icon: Icons.medical_services_outlined),
  Category(name: 'Beauty', icon: Icons.brush),
  Category(name: 'Toys', icon: Icons.toys),
];

class CategoryGridWidget extends StatelessWidget {
  const CategoryGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 15.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 0.9,
      ),
      itemCount: dummyCategories.length > 6 ? 6 : dummyCategories.length,
      itemBuilder: (context, index) {
        final category = dummyCategories[index];
        return GestureDetector(
          onTap: () {
            if (kDebugMode) {
              print('Category ${category.name} tapped!');
            }
            log('Category ${category.name} tapped!');
          },
          child: Column(
            children: [
              Container(
                width: 70.w,
                height: 70.h,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15.r), // شكل مربع مستدير
                ),
                child: Icon(
                  category.icon,
                  size: 35.w,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                category.name,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.black,
                  fontSize: 12.sp,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }
}
