import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/core/utils/app_validators.dart';
import 'package:markiti_store/core/widgets/custom_button.dart';
import 'package:markiti_store/core/widgets/custom_text_form_filed.dart';
import 'package:markiti_store/features/signup/presentation/manager/cubits/signup_cubit/signup_cubit.dart';
import 'package:markiti_store/features/signup/presentation/view/widgets/signup_ways.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;

  final fullNameController = TextEditingController();
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    fullNameController.dispose();
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      context.read<SignupCubit>().createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
        fullName: fullNameController.text,
        userName: usernameController.text,
        phone: phoneController.text,
      );
    } else {
      setState(() {
        _autoValidateMode = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            autovalidateMode: _autoValidateMode,
            child: Column(
              children: [
                Image.asset("assets/images/logo.png"),
                const SizedBox(height: 20),

                CustomTextFormFiled(
                  onSaved: (value) {
                    fullNameController.text = value!;
                  },
                  controller: fullNameController,
                  validator: AppValidators.validateFullName,
                  labelText: "Your Name",
                  hintText: "Full Name",
                  prefixIcon: const Icon(Icons.person),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  onSaved: (value) {
                    usernameController.text = value!;
                  },
                  controller: usernameController,
                  validator: AppValidators.validateUsername,
                  labelText: "Username",
                  hintText: "Username",
                  prefixIcon: const Icon(Icons.person_2_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  onSaved: (value) {
                    phoneController.text = value!;
                  },
                  controller: phoneController,
                  validator: AppValidators.validatePhoneNumber,
                  labelText: "Phone Number",
                  hintText: "+20 1501142409",
                  prefixIcon: const Icon(Icons.phone_iphone_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  onSaved: (value) {
                    emailController.text = value!;
                  },
                  controller: emailController,
                  validator: AppValidators.validateEmail,
                  labelText: "Email",
                  hintText: "you@gmail.com",
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  onSaved: (value) {
                    passwordController.text = value!;
                  },
                  controller: passwordController,
                  validator: AppValidators.validatePassword,
                  labelText: "Password",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  obscureText: _obscurePassword,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  onSaved: (value) {
                    confirmPasswordController.text = value!;
                  },
                  controller: confirmPasswordController,
                  validator: (value) => AppValidators.validateConfirmPassword(
                    value,
                    passwordController.text,
                  ),
                  labelText: "Confirm Password",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: _obscureConfirmPassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  onPressed: () {
                    setState(() {
                      _obscureConfirmPassword = !_obscureConfirmPassword;
                    });
                  },
                ),
                const SizedBox(height: 16),

                CustomButton(
                  onPressed: _onSubmit,
                  text: "Sign Up",
                  color: const Color(0xFF3F80FF),
                  textColor: Colors.white,
                ),
                const SizedBox(height: 16),

                Text('Or Continue With', style: AppTextStyles.regular12),
                const SizedBox(height: 20),

                const SignupWays(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}