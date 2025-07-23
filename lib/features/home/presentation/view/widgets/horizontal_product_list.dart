import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/features/home/domain/models/product.dart';
import 'package:markiti_store/features/home/presentation/view/widgets/product_card.dart';

class HorizontalProductList extends StatelessWidget {
  final String title;
  final List<Product> products;

  const HorizontalProductList({
    super.key,
    required this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 250.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              final product = products[index];
              return Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: SizedBox(
                  width: 160.w,
                  child: ProductCard(product: product),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}