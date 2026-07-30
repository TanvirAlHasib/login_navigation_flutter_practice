import 'package:flutter/material.dart';
import 'package:login_navigation_practice/routers/routes.dart';
import 'package:login_navigation_practice/themes/light_theme.dart';
import 'package:login_navigation_practice/utils/custom_theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CustomTheme(),),
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Log in screen',
      themeMode: context.watch<CustomTheme>().theme ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData.dark(),
      theme: LightTheme().lightTheme,
      routerConfig: appRoute,
    );
  }
}
