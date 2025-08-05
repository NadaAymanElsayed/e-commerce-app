import 'package:flutter/material.dart';

class Utils{
  static showStateDialog(BuildContext context,String dialogText){
    showDialog(context: context, builder: (context) {
      return AlertDialog(content: Text(dialogText),);
    },);
  }
  static showSnackBar(BuildContext context, String text){

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  }
}