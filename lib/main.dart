import 'package:flutter/material.dart';
import 'package:news/ui/categories_screen/categories_screen.dart';
import 'package:news/ui/home_screens/home_screen.dart';
import 'package:news/ui/home_screens/search_screen/search_screen.dart';
import 'package:provider/provider.dart';
import 'core/AppRoutes.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/settings_provider.dart';


void main() {

  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var settingsProvider = context.watch<SettingsProvider>();
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsProvider.currentTheme,
      debugShowCheckedModeBanner: false,

      routes: {
        AppRoutes.homeScreen: (context) => HomeScreen(),
        AppRoutes.categoriesScreen: (context) => CategoriesScreen(),
        AppRoutes.searchScreen: (context) => SearchScreen(),
      },

      home: CategoriesScreen(),
    );
  }
}


