import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignupWays extends StatelessWidget {
  const SignupWays({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            FontAwesomeIcons.google,
            color: Color(0xFF001640),
            size: 32,
          ),
        ),
        const SizedBox(width: 16),
        IconButton(
          onPressed: () {},
          icon: Icon(
            FontAwesomeIcons.apple,
            color: Color(0xFF001640),
            size: 34,
          ),
        ),
        const SizedBox(width: 16),
        IconButton(
          onPressed: () {},
          icon: Icon(
            FontAwesomeIcons.facebook,
            color: Color(0xFF001640),
            size: 32,
          ),
        ),
      ],
    );
  }
}