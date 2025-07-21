// import 'package:flutter/material.dart';
// import 'package:second_task/models/custom_screen.dart';
//
// class NotFoundScreen extends StatelessWidget {
//   const NotFoundScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScreen(
//       topContainer: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10),
//         child: Container(
//           height: 40,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(color: Colors.lightBlue),
//             color: Colors.white10,
//           ),
//           padding: EdgeInsets.all(10),
//           child:Row(
//             children: [
//               Icon(Icons.search),
//               SizedBox(width: 20,),
//               Text('What are you looking for?'),
//               Spacer(),
//               Icon(Icons.filter_list)
//             ],
//           ),
//         ),
//       ),
//         titleAppBar: '',
//         imageUrl: 'assets/images/notfound.jpeg',
//         title: 'Oops Not Found!',
//         subtitle: 'Check our big offers, fresh products and fill your cart with items',
//         buttonText: 'Continue Shopping',
//         onButtonPressed: (){}
//     );
//   }
// }