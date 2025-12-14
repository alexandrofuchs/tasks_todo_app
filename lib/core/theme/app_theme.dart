import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';

abstract class AppTheme {
  static ThemeData light() {
    return ThemeData(fontFamily: 'Quicksand').copyWith(
      appBarTheme: AppBarTheme(
        titleTextStyle: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: AppColors.secundaryColor,
        ),
        backgroundColor: AppColors.primaryDarkColor,
      ),
      iconTheme: IconThemeData(color: AppColors.primaryLightColor),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.primaryLightColor,
          foregroundColor: Colors.black38,
          selectedForegroundColor: Colors.white,
          selectedBackgroundColor: AppColors.primaryBaseColor,
          textStyle: TextStyle(fontWeight: FontWeight.w600),
          overlayColor: AppColors.secundaryColor,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            side: BorderSide.none,
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(5),
              bottomLeft: Radius.circular(5),
              bottomRight: Radius.circular(25),
            ),
          ),
        ),
      ),
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBaseColor,
        onPrimary: AppColors.backgroundColor,
        secondary: AppColors.backgroundColor,
        surface: AppColors.backgroundColor,
        error: const Color(0xFFD9534F), // Seu vermelho de erro
      ),
      scaffoldBackgroundColor: AppColors.secundaryColor,
    );
  }
}
