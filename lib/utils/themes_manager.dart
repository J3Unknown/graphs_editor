import 'package:flutter/material.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

ThemeData lightTheme() => ThemeData(
  scaffoldBackgroundColor: ColorsManager.lightThemeBase,
  appBarTheme: AppBarTheme(
    backgroundColor: ColorsManager.white,
  )
);

ThemeData darkTheme() => ThemeData(
  scaffoldBackgroundColor: ColorsManager.darkThemeBase,
  appBarTheme: AppBarTheme(
    backgroundColor: ColorsManager.darkThemeSurface,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    shape: CircleBorder(),
    backgroundColor: ColorsManager.darkThemeAccent,
    foregroundColor: ColorsManager.white,
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: ColorsManager.white),
    bodyMedium: TextStyle(color: ColorsManager.white),
    bodySmall: TextStyle(color: ColorsManager.white),
    displayLarge: TextStyle(color: ColorsManager.white),
    displayMedium: TextStyle(color: ColorsManager.white),
    displaySmall: TextStyle(color: ColorsManager.white),
    headlineLarge: TextStyle(color: ColorsManager.white),
    headlineMedium: TextStyle(color: ColorsManager.white),
    headlineSmall: TextStyle(color: ColorsManager.white),
    labelLarge: TextStyle(color: ColorsManager.white),
    labelMedium: TextStyle(color: ColorsManager.white),
    labelSmall: TextStyle(color: ColorsManager.white),
    titleLarge: TextStyle(color: ColorsManager.white),
    titleMedium: TextStyle(color: ColorsManager.white),
    titleSmall: TextStyle(color: ColorsManager.white),
  )
);