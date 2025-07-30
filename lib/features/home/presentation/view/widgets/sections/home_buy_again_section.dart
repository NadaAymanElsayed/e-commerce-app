import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/features/home/data/dummy_data.dart';
import '../../../../../PopularProductPage/presentation/view/BuyAgainPage.dart';
import '../horizontal_product_list.dart';
import '../section_header_widget.dart';

class HomeBuyAgainSection extends StatelessWidget {
  const HomeBuyAgainSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SectionHeaderWidget(
            title: 'Buy Again',
            onSeeAllPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BuyAgainPage()),
              );
            },
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: HorizontalProductList(
            title: 'Buy Again',
            products: dummyProducts.sublist(
              0,
              dummyProducts.length > 4 ? 4 : dummyProducts.length,
            ),
          ),
        ),
      ],
    );
  }
}
