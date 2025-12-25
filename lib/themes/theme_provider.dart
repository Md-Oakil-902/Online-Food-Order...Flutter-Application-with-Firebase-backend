import 'package:flutter/material.dart';

import 'dark_theme.dart';
import 'light_theme.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get themData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  set themData(ThemeData themData) {
    _themeData = themData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themData = darkMode;
      notifyListeners();
    }else{
      themData = lightMode;
      notifyListeners();
    }
  }
}
