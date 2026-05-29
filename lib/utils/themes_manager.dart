import 'package:flutter/material.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

ThemeData lightTheme() => ThemeData(
  scaffoldBackgroundColor: ColorsManager.lightThemeBase,
  appBarTheme: AppBarTheme(
    backgroundColor: ColorsManager.white,
    elevation: 0.5,
    scrolledUnderElevation: 0,
    surfaceTintColor: ColorsManager.transparent,
    shadowColor: ColorsManager.navy,
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
    },
  ),
);

ThemeData darkTheme() => ThemeData(
  primaryColor: ColorsManager.darkThemeAccent,
  scaffoldBackgroundColor: ColorsManager.darkThemeBase,
  appBarTheme: AppBarTheme(
    backgroundColor: ColorsManager.darkThemeSurface,
    elevation: 0.5,
    scrolledUnderElevation: 0,
    foregroundColor: ColorsManager.white,
    surfaceTintColor: ColorsManager.transparent,
    shadowColor: ColorsManager.grey,
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: ColorsManager.darkThemeSurface,
    alignment: .center,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    shape: CircleBorder(),
    backgroundColor: ColorsManager.darkThemeAccent,
    foregroundColor: ColorsManager.white,
  ),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: ColorsManager.darkThemeSurface,
    dragHandleColor: ColorsManager.white,
    showDragHandle: true,
  ),
  iconTheme: IconThemeData(
    color: ColorsManager.white
  ),
  cardTheme: CardThemeData(
    color: ColorsManager.darkThemeSurface,
    shape: RoundedRectangleBorder(
      borderRadius: .circular(16),
      side: BorderSide(
        color: ColorsManager.grey.withAlpha(70)
      )
    )
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: .circular(16)),
      backgroundColor: ColorsManager.darkThemeAccent,
      foregroundColor: ColorsManager.white,
      textStyle: TextStyle(fontSize: 24)
    )
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
    },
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