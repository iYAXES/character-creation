import 'package:flutter/material.dart';

class AppColors {
  static Color primaryColor = Colors.pink;
  static Color primaryColorAccent = Colors.pink.shade800;
  static Color secondaryColor = Colors.grey.shade900;
  static Color secondaryColorAccent = Colors.black87;
  static Color textColor = Colors.grey.shade500;
  static Color titleColor = Colors.grey.shade300;

  static Color successColor = Colors.green.shade600;
  static Color highlightColor = Colors.yellow.shade600;
}

ThemeData primaryTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.secondaryColor,
    foregroundColor: AppColors.textColor,
    centerTitle: true,
  ),
  scaffoldBackgroundColor: AppColors.secondaryColorAccent,

  //Text theme here
  textTheme: TextTheme(
    bodyMedium: TextStyle(
      color: AppColors.textColor,
      fontSize: 16,
      letterSpacing: 1,
    ),
    headlineMedium: TextStyle(
        color: AppColors.titleColor,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 1),
    titleMedium: TextStyle(
        color: AppColors.titleColor,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        fontSize: 18),
  ),

  //Card Theme
  cardTheme: CardTheme(
      color: AppColors.secondaryColor.withOpacity(.5),
      shadowColor: Colors.transparent,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(),
      surfaceTintColor: Colors.transparent),

  inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.secondaryColor.withOpacity(0.5),
      prefixIconColor: AppColors.textColor,
      border: InputBorder.none),

// Dialog theme
  dialogTheme: DialogTheme(
      backgroundColor: AppColors.secondaryColorAccent,
      surfaceTintColor: Colors.transparent),
);
