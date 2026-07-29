import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_navigation_practice/utils/custom_theme.dart';
import 'package:provider/provider.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(context),
      body: Consumer<CustomTheme>(
          builder: (ctx, provider, _) {
            return SwitchListTile.adaptive(
              value: provider.theme,
              onChanged: (value) {
                provider.changeTheme(value: value);
              },
              activeThumbColor: Colors.blue,
              title: Text("Dark Mode"),
              subtitle: Text("Change theme mode here"),
            );
          },
      )
    );
  }

  AppBar MyAppBar(BuildContext context){
    return AppBar(
      elevation: 3,
      leading: IconButton(onPressed: () => context.pop(context),
          style: ButtonStyle(
              iconColor: WidgetStatePropertyAll<Color>(Colors.blue)
          ),
          icon: Icon(CupertinoIcons.left_chevron)
      ),
      centerTitle: true,
      title: const Text("Settings", style: TextStyle(
          fontSize: 20
      )
      ),
    );
  }

}
