// import 'package:flutter/material.dart';
// import 'package:second_task/models/custom_screen.dart';
//
// class EmbtyCartScreen extends StatefulWidget {
//   EmbtyCartScreen({super.key});
//
//   @override
//   State<EmbtyCartScreen> createState() => _EmbtyCartScreenState();
// }
//
// class _EmbtyCartScreenState extends State<EmbtyCartScreen> {
//   int currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScreen(
//       titleAppBar: 'Cart',
//       imageUrl: 'assets/images/embtycart.jpeg',
//       title: 'Your Cart is Empty',
//       subtitle:
//           'Check our big offers, fresh productsand fill your cart with items',
//       buttonText: 'Start Shopping',
//       onButtonPressed: () {},
//
//       bottomNavigationBar: BottomNavigationBar(
//         elevation: 40,
//         type: BottomNavigationBarType.fixed,
//         currentIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//
//         items: [
//           BottomNavigationBarItem(
//               icon:Icon(Icons.home_outlined),label: 'home'),
//           BottomNavigationBarItem(
//               icon:Icon(Icons.shopping_cart_outlined),label: 'cart'),
//           BottomNavigationBarItem(
//               icon:Icon(Icons.favorite),label: 'favorite'),
//           BottomNavigationBarItem(
//               icon:Icon(Icons.menu),label: 'menu'),
//         ],
//       ),
//     );
//   }
// }
