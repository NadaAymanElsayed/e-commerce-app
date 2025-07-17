import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors/app_colors.dart';
import '../../../../core/constants/text_styles/app_text_style.dart';

class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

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

class CategoryListWidget extends StatelessWidget {
  const CategoryListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyCategories.length,
        itemBuilder: (context, index) {
          final category = dummyCategories[index];
          return Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: GestureDetector(
              onTap: () {
                print('Category ${category.name} tapped!');
                // TODO: Navigate to category products screen
              },
              child: Column(
                children: [
                  Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      category.icon,
                      size: 30.w,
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
