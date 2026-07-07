import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: logInAppBar(),
      body: logInBody(),
    );
  }

  // here start app bar functionality
  AppBar logInAppBar(){
    return AppBar(
      backgroundColor: Color(0xffFAF8FE),
      title: Center(
        child: Text("Flutter", style: TextStyle(fontSize: 20, color: Color(0xff191B24), fontWeight: FontWeight(600)),),
      ),
    );
  }

  Widget logInBody(){
    return Center(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0xffF8FAFC),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              children: [
                Text(
                  "Welcome Back 👋",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight(600),
                    color: Color(0xff191B24)
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  "Sign in to continue your Flutter journey.",
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                )
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
