import 'package:flutter/material.dart';

import '../custom_screens_body.dart';

class EmbtyCartScreen extends StatefulWidget {
  EmbtyCartScreen({super.key});

  @override
  State<EmbtyCartScreen> createState() => _EmbtyCartScreenState();
}

class _EmbtyCartScreenState extends State<EmbtyCartScreen> {

  @override
  Widget build(BuildContext context) {
    return CustomScreenBody(
      titleAppBar: 'Cart',
      imageUrl: 'assets/images/emptyCard.png',
      title: 'Your Cart is Empty',
      subtitle:
      'Check our big offers, fresh productsand fill your cart with items',
      buttonText: 'Start Shopping',
      onButtonPressed: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
      },
    );
  }
}