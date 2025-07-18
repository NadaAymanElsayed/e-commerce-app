import 'package:flutter/material.dart';
import 'package:markiti_store/features/signup/presentation/view/widgets/signup_view_body.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },

          child: SignupViewBody(),
        ),
      ),
    );
  }
}
