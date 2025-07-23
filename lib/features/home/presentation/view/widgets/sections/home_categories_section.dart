import 'package:flutter/foundation.dart';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../category_grid_widget.dart';
import '../section_header_widget.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SectionHeaderWidget(
            title: 'Categories',
            onSeeAllPressed: () {
              if (kDebugMode) {
                print('See all categories pressed!');
              }
              log('See all categories pressed!');
            },
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: const CategoryGridWidget(),
        ),
      ],
    );
  }
}
