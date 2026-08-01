import 'package:flutter/material.dart';
import 'package:notes_app/shared/styles/app_colors.dart';

abstract class AppTheme
{
  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.bgColor,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: false,

    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.focusTextFieldColor,
      foregroundColor: AppColors.bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.bgColor,
    ),
  );
}