import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:markiti_store/core/constants/colors/app_colors.dart';
import 'package:markiti_store/core/mangers/assets_manger.dart';
import 'package:markiti_store/core/utils/app_router.dart';
import 'package:markiti_store/core/utils/app_strings.dart';
import 'package:markiti_store/features/auth/login/presentation/view_model/login_cubit.dart';

import '../../../../../core/constants/text_styles/app_text_style.dart';
import '../../../../../core/utils/app_validators.dart';
import '../../../../../core/utils/custom_button.dart';
import '../../../../../core/utils/custom_text_field.dart';
import '../../../../../core/utils/stateUtils.dart';
import '../widgets/auth_methods_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 22.w, vertical: 80.h),
            child: Form(
              key: formKey,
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
                      validator: (value) =>
                          AppValidators.validatePassword(value),
                      controller: passwordController,
                      suIcon: Padding(
                        padding: REdgeInsets.all(12),
                        child: Icon(
                          Icons.visibility_off,
                          color: Colors.grey.shade600,
                          size: 20.sp,
                        ),
                      ),
                      prIcon: Padding(
                        padding: REdgeInsets.all(12),
                        child: SvgPicture.asset(IconManger.passwordIcon),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        activeColor: AppColors.primary,
                        value: isChecked,
                        onChanged: (value) => setState(() {
                          isChecked = value!;
                        }),
                      ),
                      Text(
                        StringManger.rememberMe,
                        style: AppTextStyles.textSmall,
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          StringManger.forgotPassword,
                          style: AppTextStyles.textBtnStyle,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is LoginSuccess) {
                        Utils.showSnackBar(context, state.message);
                        GoRouter.of(context).goNamed(AppRoutes.homeLayout);
                      } else if (state is LoginFailure) {
                        Utils.showStateDialog(context, state.error);
                      }
                    },
                    builder: (context, state) {
                      return CustomElevatedButton(
                        onTap: () {
                          if (formKey.currentState!.validate())
                            LoginCubit.get(context).loginWithEmailAndPassword(
                              emailController.text,
                              passwordController.text,
                            );
                        },
                        label: StringManger.loginText,
                        isLoading: (state is LoginLoading) ? true : false,
                      );
                    },
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    StringManger.orContinueWith,
                    style: AppTextStyles.textSmall,
                  ),
                  SizedBox(height: 14.h),
                  AuthMethodsWidget(),
                  SizedBox(height: 14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        StringManger.dontHaveAccount,
                        style: AppTextStyles.textSmall,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 0,
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          StringManger.register,
                          style: AppTextStyles.textBtnStyle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
