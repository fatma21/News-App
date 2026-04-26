import 'package:flutter/material.dart';
import 'package:news/core/theme/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.darkPrimary,
    iconTheme: IconThemeData(color: AppColors.darkPrimary, size: 24),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: AppColors.darkPrimary),
      titleTextStyle: const TextStyle(color: AppColors.darkPrimary, fontSize: 20,fontFamily: "Inter",fontWeight: .w500),
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: AppColors.darkPrimary,
        fontSize: 16,
        fontFamily: "Inter",
        fontWeight: FontWeight.w700
      ),
      titleMedium: TextStyle(
        color: AppColors.darkPrimary,
        fontSize: 14,
        fontFamily: "Inter",
        fontWeight: FontWeight.w500
      ),
      titleSmall: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontFamily: "Inter",
        fontWeight: FontWeight.w500
      ),
      bodySmall: TextStyle(
          color: AppColors.darkPrimary,
          fontSize: 24,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      ),
      bodyMedium: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      ),
      bodyLarge: TextStyle(
          color: AppColors.darkPrimary,
          fontSize: 20,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      )
      ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.darkPrimary,
    primaryColor: Colors.white,
    iconTheme: const IconThemeData(color: Colors.white, size: 24),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20,fontFamily: "Inter",fontWeight: .w500),
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontFamily: "Inter",
          fontWeight: FontWeight.w700
      ),
      titleMedium: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      ),
      titleSmall: TextStyle(
          color: AppColors.darkPrimary,
          fontSize: 25,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      ),
        bodySmall: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontFamily: "Inter",
            fontWeight: FontWeight.w500
        ),
      bodyMedium: TextStyle(
          color: AppColors.darkPrimary,
          fontSize: 14,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      ),
      bodyLarge: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: "Inter",
          fontWeight: FontWeight.w500
      )
    ),
  );
}