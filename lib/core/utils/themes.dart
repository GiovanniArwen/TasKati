import 'package:flutter/material.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';

class AppThemes {
  static get darkTheme => ThemeData(
        scaffoldBackgroundColor: AppColors.darkColor,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.darkColor,
          foregroundColor: AppColors.primaryColor,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyles.getTitle(color: AppColors.primaryColor),
        ),
        datePickerTheme: DatePickerThemeData(
          backgroundColor: AppColors.darkColor,
          headerForegroundColor: AppColors.primaryColor,
        ),
        timePickerTheme: TimePickerThemeData(
          backgroundColor: AppColors.darkColor,
          dialBackgroundColor: AppColors.darkColor,
          hourMinuteColor: AppColors.primaryColor,
          dayPeriodColor: AppColors.primaryColor,
        ),
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryColor, onSurface: Colors.white),
        inputDecorationTheme: InputDecorationTheme(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );

  static get lightTheme => ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.primaryColor,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyles.getTitle(color: AppColors.primaryColor),
        ),
                datePickerTheme: DatePickerThemeData(
          backgroundColor:Colors.white,
          headerForegroundColor: AppColors.primaryColor,
        ),
                timePickerTheme: TimePickerThemeData(
          dayPeriodColor: AppColors.primaryColor,
        ),
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryColor, onSurface: Colors.black),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: AppColors.darkColor),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
}
