import 'package:flutter/foundation.dart';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/features/home/manager/home_cubit/home_cubit.dart';
import '../../../../../product_sections/presentation/view/best_for_you_page.dart';
import '../horizontal_product_list.dart';
import '../section_header_widget.dart';

class HomeBestForYouSection extends StatelessWidget {
  const HomeBestForYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
      current is HomeSuccess ||
          current is HomeLoading ||
          current is HomeError,
      builder: (context, state) {
        if (state is HomeLoading) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SectionHeaderWidget(
                  title: 'Best for you',
                  onSeeAllPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BestForYouPage()),
                    );
                  },
                ),
              ),
              SizedBox(height: 15.h),
              const LinearProgressIndicator(),
            ],
          );
        } else if (state is HomeSuccess) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SectionHeaderWidget(
                  title: 'Popular Products',
                  onSeeAllPressed: () {
                    if (kDebugMode) {
                      print('See all popular products pressed!');
                    }
                    log('See all popular products pressed!');
                  },
                ),
              ),
              SizedBox(height: 15.h),
              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: HorizontalProductList(
                  title: 'Best for you',
                  products: state.bestForYouProducts,
                ),
              ),
            ],
          );
        } else if (state is HomeError) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SectionHeaderWidget(
                  title: 'Best for you',
                  onSeeAllPressed: () {},
                ),
              ),
              SizedBox(height: 15.h),
              Center(child: Text('Error: ${state.message}')),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
