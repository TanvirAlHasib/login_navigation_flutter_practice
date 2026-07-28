import 'package:flutter/material.dart';

class Toast {
  Toast({required this.text});
  String text;

  void show(BuildContext context){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

}