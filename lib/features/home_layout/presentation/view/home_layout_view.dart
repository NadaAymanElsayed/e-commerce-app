import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/features/home/presentation/view/home_view.dart';
import 'package:markiti_store/features/home_layout/manager/bottom_nav_bar_cubit/bottom_nav_bar_cubit.dart';
import 'package:markiti_store/features/home_layout/manager/bottom_nav_bar_cubit/bottom_nav_bar_state.dart';
import 'package:markiti_store/features/home_layout/presentation/view/widgets/bottom_nav_item_model.dart';

class HomeLayoutView extends StatelessWidget {
  const HomeLayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeView(),
      //const CartView(),
      const Center(child: Text('Cart View')),
      //const ProfileView(),
      const Center(child: Text('Profile View')),
      const Center(
        child: Text('Favorites Screen Placeholder'),
      ), // placeholder لأي تاب رابعة
    ];

    // Bottom Navigation Bar Items
    final List<BottomNavItemModel> navItems = [
      const BottomNavItemModel(
        label: 'Home',
        icon: Icons.home_outlined,
        routeName: '',
      ),
      const BottomNavItemModel(
        label: 'Cart',
        icon: Icons.shopping_cart_outlined,
        routeName: '',
      ),
      const BottomNavItemModel(
        label: 'Profile',
        icon: Icons.person_outline,
        routeName: '',
      ),
      const BottomNavItemModel(
        label: 'Favorites',
        icon: Icons.favorite_border,
        routeName: '',
      ),
    ];

    return BlocProvider(
      create: (context) => BottomNavCubit(),
      child: BlocBuilder<BottomNavCubit, BottomNavState>(
        builder: (context, state) {
          final cubit = context.read<BottomNavCubit>();
          return Scaffold(
            body: IndexedStack(index: state.currentIndex, children: screens),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              onTap: (index) {
                cubit.changeTab(index);
              },
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.grey,
              selectedLabelStyle: AppTextStyles.bottomNavLabelSelected,
              unselectedLabelStyle: AppTextStyles.bottomNavLabel,
              items: navItems.map((item) {
                return BottomNavigationBarItem(
                  icon: Icon(item.icon, size: 24.w),
                  label: item.label,
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
