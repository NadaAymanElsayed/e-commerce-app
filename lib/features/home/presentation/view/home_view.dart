import 'package:flutter/material.dart';
import 'package:markiti_store/features/home/presentation/view/widgets/home_view_body.dart';

import '../../../../core/constants/colors/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: const HomeViewBody(),
    );
  }
}