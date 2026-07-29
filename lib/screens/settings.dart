import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(context),
      body: SwitchListTile.adaptive(
          value: true,
          onChanged: (value) {
            
          },
        activeThumbColor: Colors.blue,
        title: Text("Dark Mode"),
        subtitle: Text("Change theme mode here"),
      ),
    );
  }

  AppBar MyAppBar(BuildContext context){
    return AppBar(
      backgroundColor: Colors.grey.shade200,
      elevation: 3,
      leading: IconButton(onPressed: () => context.pop(context),
          style: ButtonStyle(
              iconColor: WidgetStatePropertyAll<Color>(Colors.blue)
          ),
          icon: Icon(CupertinoIcons.left_chevron)
      ),
      centerTitle: true,
      title: Text("Settings"),
      titleTextStyle: TextStyle(
          fontWeight: FontWeight(600),
          color: Colors.black,
          fontSize: 22
      ),
    );
  }

}
