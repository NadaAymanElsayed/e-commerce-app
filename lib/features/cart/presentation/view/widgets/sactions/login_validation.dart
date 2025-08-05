import 'package:flutter/material.dart';

import '../custom_screens_body.dart';

class NotSignScreen extends StatelessWidget {
  const NotSignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
      CustomScreenBody(
          titleAppBar: 'Checkout',
          imageUrl: 'assets/images/loginValidation.png',
          title: 'You\'re Not Signed In',
          subtitle: 'Please sign in and enjoy our services and big offers',
          buttonText: 'Sign In',
          onButtonPressed: (){
            // Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
          }
      );
  }
}