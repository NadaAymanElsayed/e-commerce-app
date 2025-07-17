import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';

class CustomElevatedButton extends StatelessWidget {
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String label;
  final Color? backgroundColor;
  final double? radius;
  final void Function() onTap;
  final TextStyle? textStyle;
  final bool isStadiumBorder;
  final bool isLoading;

  const CustomElevatedButton(
      {super.key,
        this.prefixIcon,
        this.textStyle,
        this.isStadiumBorder = true,
        this.backgroundColor,
        this.radius,
        this.suffixIcon,
        required this.label,
        required this.onTap,
        this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(fixedSize: Size(347.w, 48.h),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r)),
          backgroundColor: backgroundColor ?? AppColors.primary,

        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            prefixIcon ?? const SizedBox(),
            SizedBox(
              width: 24.w,
            ),
            isLoading
                ? Center(
              child: CircularProgressIndicator(
                color: AppColors.white,
              ),
            )
                : Text(
              label,
              style: AppTextStyles.buttonTextMedium

            ),
            SizedBox(
              width: 27.w,
            ),
            suffixIcon ?? const SizedBox()
          ],
        ));
  }
}

