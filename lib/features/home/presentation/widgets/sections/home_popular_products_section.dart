import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/dummy_data.dart';
import '../horizontal_product_list.dart';
import '../section_header_widget.dart';

class HomePopularProductsSection extends StatelessWidget {
  const HomePopularProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SectionHeaderWidget(
            title: 'Popular Products',
            onSeeAllPressed: () {
              print('See all popular products pressed!');
            },
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: HorizontalProductList(
            title: 'Popular Products',
            products: dummyProducts.sublist(
              0,
              dummyProducts.length > 5 ? 5 : dummyProducts.length,
            ),
          ),
        ),
      ],
    );
  }
}
