import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/features/home/domain/models/product.dart';
import 'package:markiti_store/features/home/manager/home_cubit/home_cubit.dart';
import 'sections/home_app_bar_section.dart';
import 'sections/home_banners_section.dart';
import 'sections/home_best_for_you_section.dart';
import 'sections/home_brands_section.dart';
import 'sections/home_buy_again_section.dart';
import 'sections/home_categories_section.dart';
import 'sections/home_popular_products_section.dart';
import 'sections/home_search_section.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is HomeError) {
          return Center(
            child: Text(
              'Failed to load home data: ${state.message}',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary),
            ),
          );
        } else if (state is HomeSuccess) {
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 40.h)),

              const HomeAppBarSection(),
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              const HomeSearchSection(),
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomeBannersSection(),
              ), // Banners section inside SliverToBoxAdapter
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomePopularProductsSection(),
              ), // Popular products section
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomeCategoriesSection(),
              ), // Categories section
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomeBestForYouSection(),
              ), // Best For You section
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomeBrandsSection(),
              ), // Brands section
              SliverToBoxAdapter(child: SizedBox(height: 14.h)),

              SliverToBoxAdapter(
                child: const HomeBuyAgainSection(),
              ), // Buy Again section

              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: ElevatedButton(
                    onPressed: () {
                      // هنا بننشئ منتج Dummy عشان نضيفه
                      final newProduct = Product(
                        id: DateTime.now().millisecondsSinceEpoch,
                        title: 'Test New One Again',
                        price: 99.45,
                        imageUrl: 'https://via.placeholder.com/150',
                        rating: 3.2,
                        reviewsCount: 109,
                      );
                      // Add the new product to Firebase using the Cubit
                      context.read<HomeCubit>().addNewProduct(newProduct);
                    },
                    child: const Text('Add Test Product to Firebase'),
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 20.h)), // مسافة أخيرة
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
