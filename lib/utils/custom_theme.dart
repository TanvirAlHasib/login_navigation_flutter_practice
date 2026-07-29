import 'package:flutter/widgets.dart';

class CustomTheme extends ChangeNotifier {
  bool _theme = false;

  // get the value of theme
  bool get theme => _theme;

  void changeTheme({required bool value}){
    _theme = value;
    notifyListeners();
  }
}