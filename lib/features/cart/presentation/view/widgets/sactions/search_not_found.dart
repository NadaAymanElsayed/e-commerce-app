
import 'package:flutter/material.dart';

import '../../../../../home/presentation/view/widgets/search_bar_widget.dart';
import '../custom_screens_body.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScreenBody(
        searchBarWidget: SearchBarWidget(),
        titleAppBar: '',
        imageUrl: 'assets/images/emptyCard.png',
        title: 'Oops Not Found!',
        subtitle: 'Check our big offers, fresh products and fill your cart with items',
        buttonText: 'Continue Shopping',
        onButtonPressed: (){
          // Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
        }
    );
  }
}