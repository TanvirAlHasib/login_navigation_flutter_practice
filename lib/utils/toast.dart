import 'package:flutter/material.dart';

class Toast {
  Toast({required this.text});
  String text;

  void show(BuildContext context){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Center(
      child: Text(text, style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight(600),
        color: Colors.white,
      ),),
    ),
      elevation: 3,
      backgroundColor: Colors.blueAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
      behavior: SnackBarBehavior.floating,
      // It will work only when the behaviour is floating
      // margin: EdgeInsets.only(bottom: 10),
      showCloseIcon: true,
    )
    );
  }

}