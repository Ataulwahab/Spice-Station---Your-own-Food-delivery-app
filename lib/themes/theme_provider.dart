import 'package:flutter/material.dart';
import 'package:myapp/themes/dark_mode.dart';
import 'package:myapp/themes/light_mode.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themedata = lightMode;
  ThemeData get themedata => _themedata;
  bool get isDarkMode => _themedata == darkMode;
  set themedata(ThemeData themedata) {
    _themedata = themedata;
    notifyListeners();
  }

  void toggletheme() {
    if (_themedata == lightMode) {
      _themedata = darkMode;
    } else {
      _themedata = lightMode;
    }
    notifyListeners();
  }
}
