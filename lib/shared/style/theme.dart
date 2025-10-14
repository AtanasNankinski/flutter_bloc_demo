import 'package:flutter/material.dart';

import 'package:flutter_bloc_demo/shared/style/colors.dart';

/// Demo App Theme
/// 
/// Due to the lack of dedicated design that can provide various theme data values like different fonts, colors, etc. that are to be
/// use throughout the app, the only ThemeData that is declared is the one needed so far during the development process.
class DemoAppTheme {
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    appBarTheme: _appBarTheme,
    bottomNavigationBarTheme: _bottomNavigationBarTheme,
    textTheme: textTheme,
  );

  static final _appBarTheme = AppBarTheme(
    backgroundColor: DemoAppColors.primaryColor,
  );

  static final _bottomNavigationBarTheme = BottomNavigationBarThemeData(
    backgroundColor: DemoAppColors.bottomNavBarColor,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: DemoAppColors.navBarIconBg,
    unselectedItemColor: DemoAppColors.navBarIconBg,
  );

  static final textTheme = TextTheme(
    bodySmall: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 12,
    ),
    bodyMedium: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 16,
    ),
    bodyLarge: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 18,
    ),
    headlineSmall: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 18,
      fontWeight: FontWeight.bold
    ),
    headlineMedium: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 22,
      fontWeight: FontWeight.bold
    ),
    headlineLarge: TextStyle(
      color: DemoAppColors.defaultTextColor,
      fontSize: 26,
      fontWeight: FontWeight.bold
    )
  );
}