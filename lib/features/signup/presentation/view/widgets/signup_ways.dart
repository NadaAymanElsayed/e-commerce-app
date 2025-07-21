import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:markiti_store/core/widgets/custom_icon_button.dart';

class SignupWays extends StatelessWidget {
  const SignupWays({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}