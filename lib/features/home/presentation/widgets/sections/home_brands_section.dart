import 'package:flutter/foundation.dart';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../brand_list_widget.dart';
import '../section_header_widget.dart';

class HomeBrandsSection extends StatelessWidget {
  const HomeBrandsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SectionHeaderWidget(
            title: 'Brands',
            onSeeAllPressed: () {
              if (kDebugMode) {
                print('See all brands pressed!');
              }
              log('See all brands pressed!');
            },
          ),
        ),
        SizedBox(height: 8.h),

        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: const BrandListWidget(),
        ),
      ],
    );
  }
}
