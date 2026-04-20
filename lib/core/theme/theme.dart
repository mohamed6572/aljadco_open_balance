import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';

abstract class ThemeManager {
  static ThemeData lightTheme = ThemeData(
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.mainColor,
    ),
    appBarTheme: AppBarTheme(
      surfaceTintColor: AppColors.mainColor,
      color: AppColors.mainColor,
      iconTheme: IconThemeData(color: AppColors.white),
    ),
elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.mainColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      filled: true,
      contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.mainColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.mainColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.grey),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.error),
      ),
    ),
  );
  static ThemeData darkTheme = ThemeData(

    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.mainColor,
    ),
    appBarTheme: AppBarTheme(
      surfaceTintColor: AppColors.mainColor,
      color: AppColors.mainColor,
      iconTheme: IconThemeData(color: AppColors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.mainColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      filled: true,
      contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.mainColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.mainColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.grey),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.error),
      ),
    ),
  );
}
