import 'dart:math';
import 'package:flutter/material.dart';

// Your helper functions tintValue and shadeValue remain the same
int tintValue(int value, double factor) =>
    max(0, min((value + ((255 - value) * factor)).round(), 255));

int shadeValue(int value, double factor) =>
    max(0, min(value - (value * factor).round(), 255));

// --- UPDATED FUNCTIONS ---

// Update 1: Use .r, .g, .b component accessors and convert to 0-255 integer
Color tintColor(Color color, double factor) {
  // Convert 0.0-1.0 to 0-255 int for use in tintValue
  int red = (color.r * 255.0).round() & 0xff;
  int green = (color.g * 255.0).round() & 0xff;
  int blue = (color.b * 255.0).round() & 0xff;

  return Color.fromRGBO(
    tintValue(red, factor),
    tintValue(green, factor),
    tintValue(blue, factor),
    1,
  );
}

// Update 2: Use .r, .g, .b component accessors and convert to 0-255 integer
Color shadeColor(Color color, double factor) {
  // Convert 0.0-1.0 to 0-255 int for use in shadeValue
  int red = (color.r * 255.0).round() & 0xff;
  int green = (color.g * 255.0).round() & 0xff;
  int blue = (color.b * 255.0).round() & 0xff;

  return Color.fromRGBO(
    shadeValue(red, factor),
    shadeValue(green, factor),
    shadeValue(blue, factor),
    1,
  );
}

// Keep this as is; the .value deprecation here is often unavoidable/intentional
MaterialColor generateMaterialColor(Color color) {
  return MaterialColor(color.value, {
    50: tintColor(color, 0.9),
    100: tintColor(color, 0.8),
    200: tintColor(color, 0.6),
    300: tintColor(color, 0.4),
    400: tintColor(color, 0.2),
    500: color,
    600: shadeColor(color, 0.1),
    700: shadeColor(color, 0.2),
    800: shadeColor(color, 0.3),
    900: shadeColor(color, 0.4),
  });
}
