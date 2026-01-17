import 'package:flutter/material.dart';

class MyThemeData {
  static const Color primaryColor = Color(0xFFE2BE7F);
  static const Color blackColor = Color(0xFF212121);
  static const Color whiteColor = Color(0xFFFFFFFF);

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: blackColor,
    primaryColor: primaryColor,
    // أي نصوص هتكون باللون الذهبي تلقائياً
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: primaryColor),
      bodyMedium: TextStyle(color: primaryColor),
    ),
  );
}