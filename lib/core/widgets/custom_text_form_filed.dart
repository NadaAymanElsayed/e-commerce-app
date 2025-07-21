import 'package:flutter/material.dart';
import 'package:markiti_store/core/constants/text_styles/app_text_style.dart';

class CustomTextFormFiled extends StatelessWidget {
  const CustomTextFormFiled({
    super.key,
    required this.labelText,
    required this.controller,
    this.hintText,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.onPressed,
    this.obscureText, this.onSaved,
  });

  final String labelText;
  final String? hintText;
  final Widget? prefixIcon;
  final IconData? suffixIcon;
  final void Function()? onPressed;
  final bool? obscureText;
  final void Function(String?)? onSaved;

  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onSaved: onSaved,
      controller: controller,
      validator: validator,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        label: Text(labelText),
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: IconButton(onPressed: onPressed, icon: Icon(suffixIcon)),
        hintStyle: AppTextStyles.regular16,
      ),
    );
  }
}
