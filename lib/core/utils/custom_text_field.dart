import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';

import '../constants/text_styles/app_text_style.dart';

typedef ValidationFunction=String? Function(String? value);
class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText,required this.prIcon,  this.suIcon,this.controller, this.validator,this.obscureText });
  final TextEditingController ? controller;
  final String hintText;
  final Widget prIcon;
  final Widget? suIcon;
  final ValidationFunction? validator;
  final bool? obscureText;

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
obscureText:obscureText??false ,

      controller: controller,
      validator:validator ,
      decoration: InputDecoration(
        contentPadding: REdgeInsets.symmetric(vertical: 25.h, horizontal: 30.w),
        hintStyle: AppTextStyles.textSmall,
        suffixIcon:suIcon ,
        prefixIcon:  prIcon,

        prefixIconConstraints: BoxConstraints(
          minWidth: 16.w,
          minHeight: 16.h,
          maxWidth: 40.w,
          maxHeight: 40.h
        ),
        hintText: hintText,
        enabled: true,
        fillColor: Colors.transparent,
        filled: true,
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.borderGray,width: 2.w),
          borderRadius: BorderRadius.circular(10.r),
        ),
        enabledBorder: OutlineInputBorder(

          borderSide:
          BorderSide(color: AppColors.borderGray,width: 2.w),
          borderRadius: BorderRadius.circular(10.r),
        ),
        border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.borderGray,width: 2.w),
            borderRadius: BorderRadius.circular(10.r)),
    focusedBorder:OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.borderGray,width: 2.w),
    borderRadius: BorderRadius.circular(10.r)),
    ));

  }
}