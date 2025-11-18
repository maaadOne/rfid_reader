import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppLightTheme {
  static final ThemeData theme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.yellow,
    disabledColor: AppColors.grey,
    hintColor: AppColors.grey,
    cardColor: AppColors.offWhite,
    scaffoldBackgroundColor: AppColors.offWhite,
    colorScheme: const ColorScheme.light(
      primary: AppColors.yellow,
      secondary: AppColors.yellow,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.yellow),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.large,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorders.radiusLarge),
        ),
        foregroundColor: AppColors.black,
        backgroundColor: AppColors.yellow,
        textStyle: TextStyle(
          fontFamily: 'Gilroy', // From AppStyle
          fontWeight: FontWeight.w600, // From AppStyle.gTEestiProDisplayMedium
          fontSize: FontSizes.large, // The desired size for the button
        ),
        // textStyle: AppStyle.gTEestiProDisplayMedium.copyWith(
        //   fontSize: FontSizes.large,
        // ),
      ),
    ),
  );
}
