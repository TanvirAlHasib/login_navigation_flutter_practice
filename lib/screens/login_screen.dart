import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_navigation_practice/utils/toast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _logInScreen();
  }
}

class _logInScreen extends State<LoginScreen>{

  bool showPassword = true;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFF8FAFC),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(8),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  SizedBox(
                    height: 170,
                  ),
                  Text(
                    "Welcome Back 👋",
                    style: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Colors.black,
                      fontSize: 25
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    "Sign in to continue your Flutter journey.",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 17
                    ),
                  ),
                  const SizedBox(
                    height: 35,
                  ),
                  Card(
                    color: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25)),
                    child: TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black
                      ),
                      decoration: InputDecoration(
                        //for increasing the size of textFormField
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        hint: Text("Email Address", style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight(400),
                          fontSize: 16
                        ),
                        ),
                        prefixIcon: Icon(Icons.email),
                        prefixIconColor: Colors.grey.shade600,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide(
                                color: Colors.blue,
                                width: 1,
                                strokeAlign: BorderSide.strokeAlignOutside
                            )
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }
                        RegExp emailReg = RegExp(
                            r"[^@ \t\r\n]+@[^@ \t\r\n]+\.[^@ \t\r\n]+");

                        if (!emailReg.hasMatch(value)) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Card(
                    color: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25)),
                    child: TextFormField(
                      controller: passController,
                      obscureText: showPassword,
                      keyboardType: TextInputType.text,
                      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.black
                      ),
                      decoration: InputDecoration(
                        //for increasing the size of textFormField
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        hint: Text("Password", style: TextStyle(
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight(400),
                            fontSize: 16
                        ),
                        ),
                        prefixIcon: Icon(Icons.lock),
                        prefixIconColor: Colors.grey.shade600,
                        suffixIcon: IconButton(onPressed: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                        icon: showPassword ? Icon(CupertinoIcons.eye_slash_fill) : Icon(CupertinoIcons.eye_fill),
                        ),
                        suffixIconColor: Colors.grey.shade500,
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(
                            color: Colors.blue,
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignOutside
                          )
                        ),
                      ),
                      validator: (value) {
                        if(value == null || value.isEmpty){
                          return "Password is required";
                        }
                        RegExp passReg = RegExp(
                            r"^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$");

                        if(!passReg.hasMatch(value)){
                          return "Strong password like 'gr3at@3wdsG' and 8 character long";
                        }
                        return null;
                      },
                    ),
                  ),

                  Row(
                    children: [
                      Spacer(
                        flex: 1,
                      ),
                      TextButton(
                        onPressed: () {},
                        style: ButtonStyle(
                          textStyle: WidgetStateTextStyle.resolveWith((states) {
                            return TextStyle(
                              decorationThickness: 2,
                              fontWeight: FontWeight(600),
                              decoration: states.contains(WidgetState.hovered)
                                ? TextDecoration.underline : TextDecoration.none,
                            );
                          },),
                          foregroundColor: WidgetStatePropertyAll(CupertinoColors.systemBlue),
                        ),
                        child: const Text("Forgot Password?"),
                      )
                    ],
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  ElevatedButton(onPressed: (){
                    if(_formKey.currentState!.validate()){
                      context.goNamed("home");
                      Toast(text: "login successful!!").show(context);
                    }
                  },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size.fromHeight(53),
                        backgroundColor: WidgetStateColor.resolveWith((states) {
                          return Color(
                            states.contains(WidgetState.pressed) ?
                                0XFF0717BA : 0XFF1E8CE6
                          );
                        },),
                        foregroundColor: Colors.white,
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight(600)
                        ),
                      ),
                      child: Text("Sign In")
                  ),

                  const SizedBox(
                    height: 37,
                  ),

                  Row(
                    children: [
                      Expanded(child: Divider(
                        thickness: 0.8,
                        color: Colors.grey.shade300,
                      )
                      ),
                      SizedBox(
                        width: 7,
                      ),
                      Text("OR CONTINUE WITH", style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 12,
                        fontWeight: FontWeight(500)
                      ),
                      ),
                      SizedBox(
                        width: 7,
                      ),
                      Expanded(child: Divider(
                        thickness: 0.8,
                        color: Colors.grey.shade300,
                      )
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 37,
                  ),

                  Row(
                    mainAxisAlignment: .center,
                    spacing: 15,
                    children: [
                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25)),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 10,
                            backgroundImage: AssetImage("lib/assets/images/google_logo.png"),
                          ),
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(25)),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 10,
                            backgroundImage: AssetImage("lib/assets/images/apple_logo.png"),
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(
                    height: 37,
                  ),

                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text("Don't have an account?", style: TextStyle(
                        color: Colors.black54,
                      ),
                      ),
                      TextButton(
                        onPressed: (){},
                        style: ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(CupertinoColors.activeBlue),
                          textStyle: WidgetStateTextStyle.resolveWith((states) {
                            return TextStyle(
                              fontWeight: FontWeight(600),
                              decorationThickness: 2,
                              decoration: states.contains(WidgetState.pressed) ?
                                  TextDecoration.underline : TextDecoration.none,
                            );
                          },)
                        ),
                        child: Text("Sign Up"),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
