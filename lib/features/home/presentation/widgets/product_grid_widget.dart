import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'product_card.dart';

class Product {
  final int id;
  final String title;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewsCount;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.rating,
    this.reviewsCount = 0,
  });
}

final List<Product> dummyProducts = [
  Product(
    id: 1,
    title: 'Wireless Bluetooth Headphones with Noise Cancellation',
    price: 99.99,
    imageUrl: 'https://via.placeholder.com/150/FF5733/FFFFFF?text=Headphones',
    rating: 4.5,
    reviewsCount: 120,
  ),
  Product(
    id: 2,
    title: 'Advanced Smart Watch with Heart Rate Monitor',
    price: 199.99,
    imageUrl: 'https://via.placeholder.com/150/33FF57/FFFFFF?text=Smart+Watch',
    rating: 4.2,
    reviewsCount: 85,
  ),
  Product(
    id: 3,
    title: 'Portable Bluetooth Speaker with Bass Boost',
    price: 59.99,
    imageUrl: 'https://via.placeholder.com/150/3357FF/FFFFFF?text=Speaker',
    rating: 4.8,
    reviewsCount: 210,
  ),
  Product(
    id: 4,
    title: 'Ergonomic Office Chair with Lumbar Support',
    price: 249.99,
    imageUrl: 'https://via.placeholder.com/150/FFFF33/000000?text=Office+Chair',
    rating: 4.0,
    reviewsCount: 60,
  ),
  Product(
    id: 5,
    title: 'Professional Gaming Mouse with RGB Lighting',
    price: 49.99,
    imageUrl: 'https://via.placeholder.com/150/FF33FF/FFFFFF?text=Gaming+Mouse',
    rating: 4.6,
    reviewsCount: 155,
  ),
  Product(
    id: 6,
    title: '4K Ultra HD Monitor for Gaming and Design',
    price: 349.99,
    imageUrl: 'https://via.placeholder.com/150/33FFFF/000000?text=Monitor',
    rating: 4.7,
    reviewsCount: 95,
  ),
];

class ProductGridWidget extends StatelessWidget {
  const ProductGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15.w,
        mainAxisSpacing: 15.h,
        childAspectRatio: 0.75,
      ),
      itemCount: dummyProducts.length,
      itemBuilder: (context, index) {
        final product = dummyProducts[index];
        return ProductCard(
          product: product,
        ); // استخدام الـ Widget المخصص للمنتج الواحد
      },
    );
  }
}
