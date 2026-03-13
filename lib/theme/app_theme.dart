import 'package:flutter/material.dart';
import 'package:flutter_work_test/theme/shared/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryDarkBlue,
      titleTextStyle: TextStyle(
        color: AppColors.primaryWhite,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(),
      headlineMedium: TextStyle(),
      headlineSmall: TextStyle(),
      titleLarge: TextStyle(),
      titleMedium: TextStyle(
        color: AppColors.primaryDarkBlue,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: TextStyle(),
      bodyLarge: TextStyle(
        color: AppColors.primaryDarkBlue,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: AppColors.primaryDarkBlue,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        color: AppColors.primaryDarkBlue,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      labelLarge: TextStyle(
        color: AppColors.primaryWhite,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(color: AppColors.primaryWhite),
      labelSmall: TextStyle(color: AppColors.primaryWhite),
    ),
  );
}
