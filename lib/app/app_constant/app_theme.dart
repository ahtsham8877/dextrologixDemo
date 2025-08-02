import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

class AppThemes {
  static const String englishFontFamily = 'Kanit';

  static ThemeData getTheme(Brightness brightness) {
    bool isUrdu = Get.locale?.languageCode == 'ur';
    final backgroundColor =
        brightness == Brightness.light ? Colors.white : Colors.black;
    final surfaceColor =
        brightness == Brightness.light ? Colors.grey[100] : Colors.grey[800];
    final errorColor = Colors.red;
    // Define common colors

    // Define text themes
    final textTheme = TextTheme(
      bodyLarge: TextStyle(
          fontFamily: englishFontFamily,
          fontSize: 16,
          color: brightness == Brightness.light ? Colors.black : Colors.white,
          fontWeight: FontWeight.w500),
      bodyMedium: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 14,
        color: brightness == Brightness.light ? Colors.black87 : Colors.white70,
      ),
      bodySmall: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 12,
        color: brightness == Brightness.light ? Colors.black87 : Colors.white70,
      ),
      displayLarge: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: brightness == Brightness.light ? Colors.black : Colors.white,
      ),
      displayMedium: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: brightness == Brightness.light ? Colors.black : Colors.white,
      ),
      displaySmall: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: brightness == Brightness.light ? Colors.black : Colors.white,
      ),
      titleSmall: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
        color: brightness == Brightness.light ? Colors.black87 : Colors.white70,
      ),
      titleMedium: TextStyle(
        fontFamily: englishFontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: brightness == Brightness.light ? Colors.black87 : Colors.white70,
      ),
    );

    // Define input decoration theme
    final inputDecorationTheme = InputDecorationTheme(
      filled: true,
      fillColor: surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
          color: brightness == Brightness.light ? Colors.grey : Colors.white70,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.kPrimary, width: 2),
      ),
      labelStyle: TextStyle(
        fontFamily: englishFontFamily,
        color: brightness == Brightness.light ? Colors.black : Colors.white70,
      ),
      hintStyle: TextStyle(
        fontFamily: englishFontFamily,
        color: Colors.grey,
      ),
    );

    // Define button theme
    final buttonTheme = ButtonThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      buttonColor: AppColors.kPrimary,
      textTheme: ButtonTextTheme.primary,
    );

    // Define elevated button theme
    final elevatedButtonTheme = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: AppColors.kPrimary,
        textStyle: TextStyle(
          fontFamily: englishFontFamily,
          fontSize: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );

    return ThemeData(
      brightness: brightness,
      primaryColor: AppColors.kPrimary,
      // accentColor: accentColor,
      // backgroundColor: backgroundColor,
      scaffoldBackgroundColor: backgroundColor,
      // surfaceColor: surfaceColor,
      // errorColor: errorColor,
      textTheme: textTheme,
      inputDecorationTheme: inputDecorationTheme,
      buttonTheme: buttonTheme,
      elevatedButtonTheme: elevatedButtonTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.kWhite,
        foregroundColor: Colors.white,
        iconTheme: IconThemeData(color: Color(0xFF0067C3)),
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: englishFontFamily,
          fontSize: 20,
          color: AppColors.kPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 4,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.kPrimary,
        foregroundColor: Colors.white,
      ),
    );
  }
}
