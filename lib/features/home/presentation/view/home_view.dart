import 'package:flutter/material.dart';

import '../../../../core/constants/colors/app_colors.dart';
import '../widgets/home_view_body.dart';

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
