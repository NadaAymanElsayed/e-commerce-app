import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/core/utils/app_validators.dart';
import 'package:markiti_store/core/widgets/custom_button.dart';
import 'package:markiti_store/core/widgets/custom_icon_button.dart';
import 'package:markiti_store/core/widgets/custom_text_form_filed.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState?.validate() ?? false) {}
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Image.asset("assets/images/logo.png"),
                const SizedBox(height: 20),

                CustomTextFormFiled(
                  controller: nameController,
                  validator: AppValidators.validateFullName,
                  labelText: "Your Name",
                  hintText: "Full Name",
                  prefixIcon: const Icon(Icons.person),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  controller: usernameController,
                  validator: AppValidators.validateUsername,
                  labelText: "Username",
                  hintText: "Username",
                  prefixIcon: const Icon(Icons.person_2_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  controller: phoneController,
                  validator: AppValidators.validatePhoneNumber,
                  labelText: "Phone Number",
                  hintText: "+20 1501142409",
                  prefixIcon: const Icon(Icons.phone_iphone_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  controller: emailController,
                  validator: AppValidators.validateEmail,
                  labelText: "Email",
                  hintText: "you@gmail.com",
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  controller: passwordController,
                  validator: AppValidators.validatePassword,
                  labelText: "Password",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  obscureText: _obscurePassword,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                const SizedBox(height: 16),

                CustomTextFormFiled(
                  controller: confirmPasswordController,
                  validator: (value) => AppValidators.validateConfirmPassword(
                    value,
                    passwordController.text,
                  ),
                  labelText: "Confirm Password",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: _obscureConfirmPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconButton(
                      onPressed: () {},
                      icon: FontAwesomeIcons.google,
                      color: Color(0xFF001640),
                    ),
                    const SizedBox(width: 16),

                    CustomIconButton(
                      onPressed: () {},
                      icon: FontAwesomeIcons.apple,
                      color: Color(0xFF001640),
                    ),
                    const SizedBox(width: 16),

                    CustomIconButton(
                      onPressed: () {},
                      icon: FontAwesomeIcons.facebook,
                      color: Color(0xFF001640),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}