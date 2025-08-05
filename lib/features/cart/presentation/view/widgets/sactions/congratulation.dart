import 'package:flutter/material.dart';

import '../custom_screens_body.dart';

class Congratsscreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return CustomScreenBody(
      titleAppBar: '',
      imageUrl: 'assets/images/conguratulation.png',
      title: 'Congratulations',
      subtitle: 'You have updated the password. please login again with your latest password',
      buttonText: 'Log In',
      onButtonPressed: (){
        // Navigator.push(context, MaterialPageRoute(builder: (context) => (),));
      },
    );
  }
}