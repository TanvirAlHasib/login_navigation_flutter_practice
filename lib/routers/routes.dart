import 'package:go_router/go_router.dart';
import 'package:login_navigation_practice/screens/home_screen.dart';
import 'package:login_navigation_practice/screens/login_screen.dart';
import 'package:login_navigation_practice/screens/settings.dart';

final GoRouter appRoute = GoRouter(
  initialLocation: "/",
    routes: [
      GoRoute(
        path: "/",
        name: "login",
        builder: (context, state) {
          return const LoginScreen();
        },
      ),
      GoRoute(
        path: "/home",
        name: "home",
        builder: (context, state) => MyHomePage(),
      ),
      GoRoute(
        path: "/settings",
        name: "setting",
        builder: (context, state) => Settings(),
      ),
    ],
);