import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimensions.dart';

class AppDarkTheme {
  static const Color _darkBackground = AppColors.black;
  static const Color _darkOnSurface = AppColors.offWhite;

  static final ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    // Основной цвет остается желтым
    primaryColor: AppColors.yellow,
    // Цвета фона и поверхности
    cardColor: _darkBackground, // Используем самый темный цвет для поверхности
    scaffoldBackgroundColor:
        _darkBackground, // Используем самый темный цвет для фона
    disabledColor: AppColors.grey,
    hintColor: AppColors.grey,
    // Общая цветовая схема
    colorScheme: ColorScheme.dark(
      primary: AppColors.yellow,
      secondary: AppColors.yellow,
      surface: _darkBackground,
      onSurface: _darkOnSurface,
    ),
    // Стиль для TextButton
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.yellow),
    ),
    // Стиль для ElevatedButton (аналогично Light Theme)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // Размеры (padding, shape, fontSize) остаются динамическими и отзывчивыми
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.large,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorders.radiusLarge),
        ),

        // Цвет текста на кнопке (black на желтом фоне)
        foregroundColor: AppColors.black,
        // Цвет самой кнопки (акцентный желтый)
        backgroundColor: AppColors.yellow,

        // Текстовый стиль (используем прямое определение, как в Light Theme)
        textStyle: TextStyle(
          fontFamily: 'Gilroy',
          fontWeight: FontWeight.w600,
          fontSize: FontSizes.large,
        ),
      ),
    ),
  );
}
