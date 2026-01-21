import 'package:flutter/material.dart';

class AppColors {
  static Color primaryColor = Colors.white;
  static Color primaryColorAccent = Colors.white54;
  static Color secondaryColor = Colors.green.shade400;
  static Color secondaryColorAccent = Colors.green.shade200;
  static Color text = Colors.grey.shade800;
  static Color title = Colors.black;

  static Color highlight = Colors.yellowAccent;
}

ThemeData primaryTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),

  //
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.secondaryColor.withValues(alpha: 1),
    foregroundColor: AppColors.title,
    surfaceTintColor: Colors.transparent,
  ),

  scaffoldBackgroundColor: AppColors.secondaryColorAccent,

  textTheme: TextTheme(
    bodyMedium: TextStyle(
      fontSize: 16,
      color: AppColors.text,
      letterSpacing: 1,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      letterSpacing: 2,
      fontWeight: FontWeight.bold,
      color: AppColors.title,
    ),
    headlineMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: AppColors.title,
      letterSpacing: 1,
    ),
  ),

  cardTheme: CardThemeData(
    color: AppColors.secondaryColor,
    shadowColor: Colors.transparent,
    margin: EdgeInsets.only(bottom: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    surfaceTintColor: Colors.transparent,
  ),

  inputDecorationTheme: InputDecorationTheme(
    fillColor: AppColors.secondaryColor.withValues(alpha: 1),
    filled: true,

    prefixIconColor: AppColors.text,
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 2, color: AppColors.primaryColor),
      borderRadius: BorderRadius.circular(20.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: AppColors.primaryColor),
    ),
    //border: OutlineInputBorder( borderRadius: BorderRadius.circular(10)),
  ),

  dialogTheme: DialogThemeData(
    backgroundColor: AppColors.secondaryColor,
    surfaceTintColor: Colors.transparent,
  ),
);
