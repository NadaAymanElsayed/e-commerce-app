
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/features/PopularProductPage/presentation/cubit/PopularProductCubit.dart';
import 'package:markiti_store/features/home/manager/home_cubit/home_cubit.dart';
import '../../../../../PopularProductPage/presentation/view/popularProduct.dart';
import '../horizontal_product_list.dart';
import '../section_header_widget.dart';

class HomePopularProductsSection extends StatelessWidget {
  const HomePopularProductsSection({super.key});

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
                  title: 'Popular Products',
                  onSeeAllPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<PopularProductCubit>(),
                          child: const PopularProductPage(),
                        ),
                      ),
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
                    final productCubit = context.read<PopularProductCubit>();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: productCubit,
                          child: const PopularProductPage(),
                        ),
                      ),
                    );
                  },

                ),
              ),
              SizedBox(height: 15.h),
              Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: HorizontalProductList(
                  title: 'Popular Products',
                  products: state.popularProducts,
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
                  title: 'Popular Products',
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
