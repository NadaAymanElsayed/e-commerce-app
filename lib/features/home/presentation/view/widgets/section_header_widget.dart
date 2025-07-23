import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';

class SectionHeaderWidget extends StatelessWidget {
  final String title;
  final VoidCallback
  onSeeAllPressed; // دالة هيتم استدعائها لما نضغط على "See all"

  const SectionHeaderWidget({
    super.key,
    required this.title,
    required this.onSeeAllPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.headlineSemiBold.copyWith(fontSize: 18.sp),
        ),
        TextButton(
          onPressed: onSeeAllPressed,
          child: Text(
            'View all',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.lightBlue100,
            ),
          ),
        ),
      ],
    );
  }
}