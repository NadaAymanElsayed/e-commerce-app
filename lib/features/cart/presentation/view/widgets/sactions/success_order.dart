import 'package:flutter/material.dart';

import '../custom_screens_body.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScreenBody(
      titleAppBar: 'Checkout',
      imageUrl: 'assets/images/successOrder.png',
      title: 'Thank You!',
      subtitle: 'Woah, You Have sucessfully orderd',
      buttonText: 'Go Home',
      onButtonPressed: (){
        // Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
      },
    );
  }
}