import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/mangers/assets_manger.dart';
import 'package:markiti_store/core/utils/app_strings.dart';

import '../../../core/constants/text_styles/app_text_style.dart';
import '../../../core/utils/app_validators.dart';
import '../../../core/utils/custom_button.dart';
import '../../../core/utils/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  bool isChecked = false;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 22.w,vertical: 80.h),
          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(ImageManger.logo, width: 272.w, height: 232.h),
              SizedBox(height: 32.h),
              SizedBox(
                height: 48.h,
                width: 331.w,
                child: CustomTextField(
                  hintText: StringManger.loginEmailFieldHint,
                  validator: (value) => AppValidators.validateEmail(value),
                  controller: emailController,
                  prIcon: Padding(
                    padding: REdgeInsets.all(12),
                    child: SvgPicture.asset(IconManger.emailIcon),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              SizedBox(
                height: 48.h,
                width: 331.w,
                child: CustomTextField(
                  obscureText: true,
                  hintText: StringManger.loginPasswordFieldHint,
                  validator: (value) => AppValidators.validateEmail(value),
                  controller: passwordController,
                  suIcon: Padding(
                    padding: REdgeInsets.all(12),
                    child: Icon(Icons.visibility_off, color: Colors.grey.shade600, size: 20.sp),
                  ),
                  prIcon: Padding(
                    padding: REdgeInsets.all(12),
                    child: SvgPicture.asset(IconManger.passwordIcon),
                  ),
                ),
              ),
                Row(children: [
                  Checkbox(activeColor: AppColors.primary,value: isChecked, onChanged: (value) => setState(() {
                    isChecked=value!;
                  }),)
               ,Text(StringManger.rememberMe, style:AppTextStyles.textSmall),
                  Spacer(),
                  TextButton(onPressed: (){}, child: Text(StringManger.forgotPassword, style: AppTextStyles.textBtnStyle))
        
                ],),
              SizedBox(height: 10.h),
              CustomElevatedButton(onTap: (){},label: StringManger.loginText,),
              SizedBox(height: 14.h),
              Text(StringManger.orContinueWith, style: AppTextStyles.textSmall),
              SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
        
        
                children: [
                SvgPicture.asset(IconManger.googleIcon, width: 40.w, height: 40.h),
                SizedBox(width: 16.w),
                SvgPicture.asset(IconManger.appleIcon, width: 40.w, height: 40.h),
                  SizedBox(width: 16.w),
                SvgPicture.asset(IconManger.faceBookIcon, width: 40.w, height: 40.h),
              ],),
              SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(StringManger.dontHaveAccount, style: AppTextStyles.textSmall),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    ),
                    onPressed: () {},
                    child: Text(
                      StringManger.register,
                      style: AppTextStyles.textBtnStyle,
                    ),
                  ),
            ],
          )
            ],
        ),
            ),
      ));
  }
}
