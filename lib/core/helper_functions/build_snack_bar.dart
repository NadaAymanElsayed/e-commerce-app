import 'package:flutter/material.dart';

void buildSnackBar(BuildContext context, String errMessage) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(errMessage)));
}