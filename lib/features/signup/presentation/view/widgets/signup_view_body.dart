import 'package:flutter/material.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';
import 'package:markiti_store/core/widgets/custom_button.dart';
import 'package:markiti_store/core/widgets/custom_text_form_filed.dart';
import 'package:markiti_store/features/signup/presentation/view/widgets/signup_ways.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            child: Column(
              children: [
                Image.asset("assets/images/logo.png"),
                SizedBox(height: 20),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                  labelText: "Your Name",
                  hintText: "Full Name",
                  prefixIcon: const Icon(Icons.person),
                ),
                const SizedBox(height: 16),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your username";
                    }
                    return null;
                  },
                  labelText: "Username",
                  hintText: "Username",
                  prefixIcon: const Icon(Icons.person_2_outlined),
                ),
                const SizedBox(height: 16),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your Phone number";
                    }
                    return null;
                  },
                  labelText: "Phone Number",
                  hintText: "+20 1501142409 ",
                  prefixIcon: const Icon(Icons.phone_iphone_outlined),
                ),
                const SizedBox(height: 16),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                  labelText: "Email",
                  hintText: "You@gmail.com",
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                const SizedBox(height: 16),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                  labelText: "Password",
                  hintText: "**************",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  onPressed: () {},
                  suffixIcon: Icons.visibility_off_outlined,
                ),
                const SizedBox(height: 16),
                CustomTextFormFiled(
                  controller: TextEditingController(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm your password";
                    }
                    return null;
                  },
                  labelText: "Confirm Password",
                  hintText: "**************",
                  prefixIcon: const Icon(Icons.lock_outlined),
                  onPressed: () {},
                  suffixIcon: Icons.visibility_off_outlined,
                ),
                const SizedBox(height: 16),
                CustomButton(
                  onPressed: () {},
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