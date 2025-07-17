import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/dummy_data.dart';
import '../horizontal_product_list.dart';
import '../section_header_widget.dart';

class HomeBestForYouSection extends StatelessWidget {
  const HomeBestForYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SectionHeaderWidget(
            title: 'Best For You',
            onSeeAllPressed: () {
              print('See all Bests pressed!');
            },
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: HorizontalProductList(
            title: 'Best For You',
            products: dummyProducts.sublist(dummyProducts.length > 5 ? 5 : 0),
          ),
        ),
      ],
    );
  }
}
