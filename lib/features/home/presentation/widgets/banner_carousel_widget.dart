import 'package:flutter/foundation.dart';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';

// موديل بسيط للبانر (Dummy)
class BannerModel {
  final String imageUrl;
  final String? title;
  final String? description;
  final String? targetRoute;

  BannerModel({
    required this.imageUrl,
    this.title,
    this.description,
    this.targetRoute,
  });
}

final List<BannerModel> dummyBanners = [
  BannerModel(
    imageUrl:
        'https://static.vecteezy.com/system/resources/thumbnails/006/532/742/small_2x/flash-sale-banner-illustration-template-design-of-special-offer-discount-for-media-promotion-and-social-media-post-free-vector.jpg',
    title: 'Huge Discounts!',
    description: 'Up to 50% off on selected items!',
    targetRoute: '/offers/special',
  ),
  BannerModel(
    imageUrl:
        'https://img.freepik.com/free-vector/mega-sale-offers-banner-template_1017-31299.jpg?semt=ais_items_boosted&w=740',
    title: 'Electronics Sale',
    description: 'Get your tech gadgets now!',
    targetRoute: '/categories/electronics',
  ),
  BannerModel(
    imageUrl:
        'https://img.freepik.com/premium-vector/discount-special-offer-poster-banner-graphic-design-icon-logo-sign-symbol-social-media-website_1001514-48.jpg',
    title: 'New Collections',
    description: 'Discover the latest trends!',
    targetRoute: '/new-arrivals',
  ),
];

class BannerCarouselWidget extends StatelessWidget {
  const BannerCarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: dummyBanners.length,
      itemBuilder: (context, index, realIndex) {
        final banner = dummyBanners[index];
        return GestureDetector(
          onTap: () {
            if (kDebugMode) {
              print('Banner ${banner.title ?? banner.imageUrl} tapped!');
            }
            log('Banner ${banner.title ?? banner.imageUrl} tapped!');
            // if (banner.targetRoute != null) {
            //   context.go(banner.targetRoute!);
            // }
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 5.w),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15.r),
              child: Image.network(
                banner.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 50.w,
                        color: Colors.grey[600],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
      options: CarouselOptions(
        height: 150.h,
        autoPlay: true,
        enlargeCenterPage: true,
        aspectRatio: 16 / 9,
        viewportFraction: 0.9,
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
      ),
    );
  }
}
