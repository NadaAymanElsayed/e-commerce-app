import 'package:flutter/material.dart';

class CustomTextFormFiled extends StatelessWidget {
  const CustomTextFormFiled({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controller,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.onPressed,
  });

  final String labelText;
  final String hintText;
  final Widget? prefixIcon;
  final IconData? suffixIcon;
  final void Function()? onPressed;

  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        label: Text(labelText),
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: IconButton(onPressed: onPressed, icon: Icon(suffixIcon)),
        hintStyle: TextStyle(
          color: const Color(0xFF999999),
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.40,
        ),
      ),
    );
  }
}
