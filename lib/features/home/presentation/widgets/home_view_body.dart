import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors/app_colors.dart';
import '../../../../core/constants/text_styles/app_text_style.dart';
import '../../manager/home_cubit/home_cubit.dart';
import 'banner_carousel_widget.dart';
import 'category_list_widget.dart';
import 'custom_home_app_bar.dart';
import 'product_grid_widget.dart';
import 'search_bar_widget.dart';
import 'section_header_widget.dart';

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
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  const CustomHomeAppBar(),
                  SizedBox(height: 15.h),
                  const SearchBarWidget(),
                  SizedBox(height: 14.h),

                  const BannerCarouselWidget(),
                  SizedBox(height: 14.h),

                  SectionHeaderWidget(
                    title: 'Popular Products',
                    onSeeAllPressed: () {
                      print('See all popular products pressed!');
                    },
                  ),
                  SizedBox(height: 8.h),
                  const ProductGridWidget(),
                  SizedBox(height: 14.h),
                  SectionHeaderWidget(
                    title: 'Categories',
                    onSeeAllPressed: () {
                      print('See all categories pressed!');
                    },
                  ),
                  SizedBox(height: 8.h),
                  const CategoryListWidget(),
                  SizedBox(height: 25.h),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink(); // Fallback
      },
    );
  }
}
