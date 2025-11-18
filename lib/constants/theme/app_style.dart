import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppStyle {
  AppStyle._();

  static const String _fontFamily = 'Gilroy';

  static final gTEestiProDisplayRegular = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w400, // Regular
    fontSize: FontSizes.regular, // SCALABLE
  );

  static final gTEestiProDisplayMedium = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w600, // Semi-Bold
    fontSize: FontSizes.regular, // SCALABLE
  );

  static final gTEestiProDisplayMediumBlue = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.offWhite,
    fontSize: FontSizes.regular, // SCALABLE
  );

  static final gTEestiProDisplayBold = TextStyle(
    fontFamily: _fontFamily,
    // Now requests the max boldness (w900, ExtraBold asset)
    fontWeight: FontWeight.w900,
    // UPDATED: Setting the default size to large since this style is used for titles/logos.
    fontSize: FontSizes.large,
  );

  static final gTEestiProDisplayHeading = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.w900,
    fontSize: FontSizes.large, // SCALABLE
  );
}
