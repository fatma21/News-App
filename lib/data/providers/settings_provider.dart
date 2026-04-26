import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode currentTheme = ThemeMode.system;
  String currentLanguage = 'en';
  String get themeName => currentTheme == ThemeMode.dark ? "Dark" : "Light";

  void changeTheme(ThemeMode newTheme) {
    if (currentTheme == newTheme) return;
    currentTheme = newTheme;
    themeName=="Dark"?"Light":"Dark";
    notifyListeners();
  }

  void changeLanguage(String newLang) {
    if (currentLanguage == newLang) return;
    currentLanguage = newLang;
    notifyListeners();
  }

}